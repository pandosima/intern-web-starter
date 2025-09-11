from rest_framework import viewsets, status
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from hr.models.contract import Contract
from hr.serializers.contract import ContractSerializer
from businesses.models.employee import Employee

class ContractViewSet(viewsets.ModelViewSet):
    queryset = Contract.objects.all().select_related("employee", "unit")
    serializer_class = ContractSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        # Nếu nested route /employees/<employee_pk>/contracts
        employee_pk = self.kwargs.get('employee_pk')
        if employee_pk:
            return self.queryset.filter(employee_id=employee_pk)
        return self.queryset

    def perform_create(self, serializer):
        employee_pk = self.kwargs.get('employee_pk')
        if employee_pk:
            employee = Employee.objects.get(pk=employee_pk)
            serializer.save(employee=employee)
        else:
            serializer.save()
