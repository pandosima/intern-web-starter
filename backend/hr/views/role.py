from rest_framework import generics, status
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import IsAuthenticated, AllowAny
from rest_framework.response import Response
from django.db.models import Q
from hr.models import Role, EmployeeRole
from hr.serializers import RoleSerializer, EmployeeRoleSerializer, RoleListSerializer


class RoleListCreateView(generics.ListCreateAPIView):
    queryset = Role.objects.all()
    permission_classes = [AllowAny]  # Temporary disable auth for testing
    
    def get_serializer_class(self):
        if self.request.method == 'POST':
            return RoleSerializer
        return RoleListSerializer
    
    def get_queryset(self):
        queryset = Role.objects.all()
        search = self.request.query_params.get('search', None)
        role_type = self.request.query_params.get('role_type', None)
        is_active = self.request.query_params.get('is_active', None)
        
        if search:
            queryset = queryset.filter(
                Q(name__icontains=search) |
                Q(description__icontains=search)
            )
        
        if role_type:
            queryset = queryset.filter(role_type=role_type)
            
        if is_active is not None:
            queryset = queryset.filter(is_active=is_active.lower() == 'true')
        
        return queryset.order_by('name')


class RoleDetailView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Role.objects.all()
    serializer_class = RoleSerializer
    permission_classes = [AllowAny]  # Temporary disable auth for testing


class EmployeeRoleListCreateView(generics.ListCreateAPIView):
    queryset = EmployeeRole.objects.all()
    serializer_class = EmployeeRoleSerializer
    permission_classes = [AllowAny]  # Temporary disable auth for testing
    
    def get_queryset(self):
        queryset = EmployeeRole.objects.all()
        employee_id = self.request.query_params.get('employee_id', None)
        role_id = self.request.query_params.get('role_id', None)
        
        if employee_id:
            queryset = queryset.filter(employee_id=employee_id)
            
        if role_id:
            queryset = queryset.filter(role_id=role_id)
        
        return queryset.order_by('-assigned_date')


class EmployeeRoleDetailView(generics.RetrieveUpdateDestroyAPIView):
    queryset = EmployeeRole.objects.all()
    serializer_class = EmployeeRoleSerializer
    permission_classes = [AllowAny]  # Temporary disable auth for testing


@api_view(['GET'])
@permission_classes([AllowAny])  # Temporary disable auth for testing
def role_stats(request):
    """Get role statistics"""
    total_roles = Role.objects.count()
    active_roles = Role.objects.filter(is_active=True).count()
    inactive_roles = Role.objects.filter(is_active=False).count()
    
    role_types = Role.objects.values('role_type').distinct().count()
    
    return Response({
        'total_roles': total_roles,
        'active_roles': active_roles,
        'inactive_roles': inactive_roles,
        'total_role_types': role_types,
    })


@api_view(['GET'])
@permission_classes([AllowAny])  # Temporary disable auth for testing
def role_types(request):
    """Get list of all role types"""
    from hr.models import Role
    role_types = [choice[0] for choice in Role.ROLE_TYPES]
    return Response({'role_types': role_types})
