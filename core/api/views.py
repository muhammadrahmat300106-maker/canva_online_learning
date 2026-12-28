from rest_framework.views import APIView, Http404
from rest_framework.response import Response
from rest_framework import status

from core.serializers import KursusSerializer,PelajarSerializer
from core.models import Kursus,Pelajar

class PelajarList(APIView):
    def get(self, request, format=None):
        pelajar = Pelajar.objects.all()
        serializer = PelajarSerializer(pelajar, many=True)
        return Response(serializer.data)

class PelajarDetail(APIView):
    def get_object(self, pk):
        try:
            return Pelajar.objects.get(pk=pk)
        except Pelajar.DoesNotExist:
            raise Http404

    def get(self, request, pk):
        pelajar = self.get_object(pk)
        serializer = PelajarSerializer(pelajar)
        return Response(serializer.data)

    def put(self, request, pk):
        pelajar = self.get_object(pk)
        serializer = PelajarSerializer(pelajar, data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    def delete(self, request, pk):
        pelajar = self.get_object(pk)
        pelajar.delete()
        return Response(status=status.HTTP_204_NO_CONTENT)