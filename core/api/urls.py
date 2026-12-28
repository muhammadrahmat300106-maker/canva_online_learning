from django.urls import path
from . import views

urlpatterns = [
    path("pelajar/", views.PelajarList.as_view(), name="kelas_index_api"),
    path("pelajar/<int:pk>/", views.PelajarDetail.as_view(), name="pelajar-detail"),
]