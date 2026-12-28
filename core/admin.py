from django.contrib import admin
from .models import Kursus, Pelajar # Import model yang sudah dibuat

# Daftarkan model ke Django Admin
admin.site.register(Kursus)
admin.site.register(Pelajar)