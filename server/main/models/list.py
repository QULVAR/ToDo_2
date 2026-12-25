from django.db import models

from .validation.color import default_color, validate_color

class List(models.Model):
    folder = models.ForeignKey(
        "main.Folder",
        on_delete=models.CASCADE,
        related_name="lists"
    )

    name = models.CharField(max_length=255)

    color = models.JSONField(
        default=default_color,
        validators=[validate_color]
    )

    def __str__(self):
        return self.name