from django.db import models
from django.conf import settings

from .validation.color import default_color, validate_color


class Folder(models.Model):
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="folders"
    )

    name = models.CharField(max_length=255)

    color = models.JSONField(
        default=default_color,
        validators=[validate_color]
    )

    class Meta:
        constraints = [
            models.UniqueConstraint(fields=["user", "name"], name="unique_folder_per_user")
        ]

    def __str__(self):
        return self.name
