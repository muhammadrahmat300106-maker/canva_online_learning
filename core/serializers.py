from core.models import Kursus, Pelajar 
{
    Kursus, 
    Pelajar
}

from rest_framework import serializers

class KursusSerializer(serializers.ModelSerializer):
    class Meta:
        model = Kursus
        fields = "__all__"

class PelajarSerializer(serializers.ModelSerializer):
    class Meta:
        model = Pelajar
        fields = "__all__"