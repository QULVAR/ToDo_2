from django.contrib.auth import get_user_model
from django.contrib.auth.password_validation import validate_password
from django.core.exceptions import ValidationError
from django.db import IntegrityError, transaction
from rest_framework import serializers
from rest_framework_simplejwt.exceptions import InvalidToken
from rest_framework_simplejwt.serializers import TokenObtainPairSerializer, TokenRefreshSerializer

from .models import Folder
from .models.validation.color import validate_color

User = get_user_model()


class StringField(serializers.CharField):
    def to_internal_value(self, data):
        if not isinstance(data, str):
            self.fail("invalid")
        return super().to_internal_value(data)


class UsernameField(StringField):
    def to_internal_value(self, data):
        return User.normalize_username(super().to_internal_value(data))


class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ("id", "username", "email")


class RegistrationSerializer(UserSerializer):
    username = UsernameField(validators=User._meta.get_field("username").validators)
    password = StringField(write_only=True, trim_whitespace=False)

    class Meta(UserSerializer.Meta):
        fields = (*UserSerializer.Meta.fields, "password")

    def validate_username(self, value):
        if User.objects.filter(username=value).exists():
            raise serializers.ValidationError("Username taken.", code="unique")
        return value

    def validate(self, attrs):
        user = User(username=attrs["username"], email=attrs.get("email", ""))
        try:
            validate_password(attrs["password"], user)
        except ValidationError as exc:
            raise ValidationError({"password": exc}) from exc
        return attrs

    def create(self, validated_data):
        try:
            with transaction.atomic():
                return User.objects.create_user(**validated_data)
        except IntegrityError:
            if User.objects.filter(username=validated_data["username"]).exists():
                raise serializers.ValidationError({"username": "Username taken."}, code="unique")
            raise


class LoginSerializer(TokenObtainPairSerializer):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields["username"] = UsernameField(write_only=True)
        self.fields["password"] = StringField(write_only=True, trim_whitespace=False)


class RefreshSerializer(TokenRefreshSerializer):
    def validate(self, attrs):
        try:
            return super().validate(attrs)
        except User.DoesNotExist:
            raise InvalidToken() from None


class FolderSerializer(serializers.ModelSerializer):
    userId = serializers.IntegerField(source="user_id", read_only=True)
    name = StringField(max_length=Folder._meta.get_field("name").max_length)
    color = serializers.JSONField(validators=[validate_color])

    class Meta:
        model = Folder
        fields = ("id", "name", "userId", "color")
        validators = []  # The owner comes from the request, not the payload.

    def validate(self, attrs):
        forbidden = {"id", "user", "user_id", "userId"}.intersection(self.initial_data)
        if forbidden:
            raise serializers.ValidationError(
                {field: "Read-only field." for field in forbidden}, code="read_only"
            )
        return attrs

    def save(self, **kwargs):
        user = self.context["request"].user
        try:
            with transaction.atomic():
                return super().save(user=user)
        except IntegrityError:
            if Folder.objects.filter(user=user, name=self.validated_data.get("name")).exists():
                raise serializers.ValidationError({"name": "Duplicate name."}, code="unique")
            raise
