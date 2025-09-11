from rest_framework import generics, status
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import IsAuthenticated, AllowAny
from rest_framework.response import Response
from django.db.models import Q
from hr.models import Employee
from hr.serializers import EmployeeSerializer, EmployeeCreateSerializer, EmployeeListSerializer


class EmployeeListCreateView(generics.ListCreateAPIView):
    queryset = Employee.objects.all()
    permission_classes = [AllowAny]  # Temporary disable auth for testing
    
    def get_serializer_class(self):
        if self.request.method == 'POST':
            return EmployeeCreateSerializer
        return EmployeeListSerializer
    
    def get_queryset(self):
        queryset = Employee.objects.all()
        search = self.request.query_params.get('search', None)
        status_filter = self.request.query_params.get('status', None)
        department = self.request.query_params.get('department', None)
        
        if search:
            queryset = queryset.filter(
                Q(first_name__icontains=search) |
                Q(last_name__icontains=search) |
                Q(employee_id__icontains=search) |
                Q(email__icontains=search)
            )
        
        if status_filter:
            queryset = queryset.filter(status=status_filter)
            
        if department:
            queryset = queryset.filter(department__icontains=department)
        
        return queryset.order_by('employee_id')


class EmployeeDetailView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Employee.objects.all()
    serializer_class = EmployeeSerializer
    permission_classes = [AllowAny]  # Temporary disable auth for testing


@api_view(['GET'])
@permission_classes([AllowAny])  # Temporary disable auth for testing
def employee_stats(request):
    """Get employee statistics"""
    total_employees = Employee.objects.count()
    active_employees = Employee.objects.filter(status='active').count()
    inactive_employees = Employee.objects.filter(status='inactive').count()
    on_leave_employees = Employee.objects.filter(status='on_leave').count()
    
    departments = Employee.objects.values('department').distinct().count()
    
    return Response({
        'total_employees': total_employees,
        'active_employees': active_employees,
        'inactive_employees': inactive_employees,
        'on_leave_employees': on_leave_employees,
        'total_departments': departments,
    })


@api_view(['GET'])
@permission_classes([AllowAny])  # Temporary disable auth for testing
def employee_departments(request):
    """Get list of all departments"""
    departments = Employee.objects.values_list('department', flat=True).distinct()
    return Response({'departments': list(departments)})
