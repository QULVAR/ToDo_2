from django.urls import path

from . import views

urlpatterns = [
    path("auth/register/", views.RegisterView.as_view(), name="register"),
    path("auth/login/", views.LoginView.as_view(), name="login"),
    path("auth/refresh/", views.RefreshView.as_view(), name="refresh"),
    path("auth/me/", views.MeView.as_view(), name="me"),
    path("folders/", views.FolderCollectionView.as_view(), name="folders"),
    path("folders/<int:pk>/", views.FolderDetailView.as_view(), name="folder-detail"),
]
