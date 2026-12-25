from django.db import models
from django.db.models.signals import post_save
from django.dispatch import receiver

from .task import Task

class TaskProperties(models.Model):
    task = models.OneToOneField(
        "main.Task",
        on_delete=models.CASCADE,
        related_name="properties"
    )

    description = models.TextField(default="", blank=True)

    notification_time = models.BigIntegerField(null=True, blank=True)

@receiver(post_save, sender=Task)
def create_task_properties(sender, instance, created, **kwargs):
    if created:
        TaskProperties.objects.create(task=instance)