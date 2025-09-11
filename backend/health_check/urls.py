from django.urls import re_path, path

from . import views

urlpatterns = [
    re_path(r"^$", views.index, name="index"),
    path("simple/", views.simple_health, name="simple_health"),
]
