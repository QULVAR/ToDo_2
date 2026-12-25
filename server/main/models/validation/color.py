from django.core.exceptions import ValidationError


def default_color():
    return {
        "red": 0,
        "green": 0,
        "blue": 0,
        "alpha": 0
    }


def validate_color(value):
    required_keys = {"red", "green", "blue", "alpha"}

    if not isinstance(value, dict):
        raise ValidationError("Color must be a dictionary.")

    if set(value.keys()) != required_keys:
        raise ValidationError(
            "Color must contain red, green, blue and alpha."
        )

    for key in ("red", "green", "blue"):
        if type(value[key]) is not int or not 0 <= value[key] <= 255:
            raise ValidationError(
                f"{key} must be an integer between 0 and 255."
            )

    if type(value["alpha"]) not in (int, float) or not 0 <= value["alpha"] <= 1:
        raise ValidationError(
            "Alpha must be a number between 0 and 1."
        )