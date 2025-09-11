from rest_framework import viewsets, status, filters
from rest_framework.decorators import action
from rest_framework.response import Response
from django_filters.rest_framework import DjangoFilterBackend
from django.db.models import Q
from django.utils import timezone

from ..models import Contract
from ..serializers.contract import (
    ContractSerializer, 
    ContractListSerializer, 
    ContractCreateSerializer
)
from base.views import BaseViewSet
from base.pagination import CustomPagination


class ContractViewSet(BaseViewSet):
    """ViewSet for managing contracts"""
    
    queryset = Contract.objects.select_related('employee', 'approved_by').all()
    pagination_class = CustomPagination
    filter_backends = [DjangoFilterBackend, filters.SearchFilter, filters.OrderingFilter]
    filterset_fields = ['status', 'contract_type', 'employee', 'department']
    search_fields = ['contract_number', 'position', 'employee__first_name', 'employee__last_name']
    ordering_fields = ['created_at', 'start_date', 'end_date', 'basic_salary']
    ordering = ['-created_at']
    
    def get_serializer_class(self):
        """Return appropriate serializer based on action"""
        if self.action == 'list':
            return ContractListSerializer
        elif self.action == 'create':
            return ContractCreateSerializer
        return ContractSerializer
    
    def get_queryset(self):
        """Filter queryset based on user permissions and filters"""
        queryset = super().get_queryset()
        
        # Filter by status if provided
        status_filter = self.request.query_params.get('status')
        if status_filter:
            queryset = queryset.filter(status=status_filter)
        
        # Filter by contract type if provided
        contract_type = self.request.query_params.get('contract_type')
        if contract_type:
            queryset = queryset.filter(contract_type=contract_type)
        
        # Filter by employee if provided
        employee_id = self.request.query_params.get('employee')
        if employee_id:
            queryset = queryset.filter(employee_id=employee_id)
        
        # Filter by department if provided
        department = self.request.query_params.get('department')
        if department:
            queryset = queryset.filter(department__icontains=department)
        
        # Filter by date range
        start_date = self.request.query_params.get('start_date')
        end_date = self.request.query_params.get('end_date')
        
        if start_date:
            queryset = queryset.filter(start_date__gte=start_date)
        if end_date:
            queryset = queryset.filter(start_date__lte=end_date)
        
        return queryset
    
    def create(self, request, *args, **kwargs):
        """Create contract and return full contract payload"""
        create_serializer = ContractCreateSerializer(data=request.data)
        create_serializer.is_valid(raise_exception=True)
        contract = create_serializer.save()
        # Return full contract info using read serializer
        read_serializer = ContractSerializer(contract, context=self.get_serializer_context())
        return Response(read_serializer.data, status=status.HTTP_201_CREATED)
    
    @action(detail=False, methods=['get'])
    def active(self, request):
        """Get all active contracts"""
        active_contracts = self.get_queryset().filter(
            status='active',
            start_date__lte=timezone.now().date()
        ).filter(
            Q(end_date__isnull=True) | Q(end_date__gte=timezone.now().date())
        )
        
        page = self.paginate_queryset(active_contracts)
        if page is not None:
            serializer = self.get_serializer(page, many=True)
            return self.get_paginated_response(serializer.data)
        
        serializer = self.get_serializer(active_contracts, many=True)
        return Response(serializer.data)
    
    @action(detail=False, methods=['get'])
    def expiring(self, request):
        """Get contracts expiring within specified days"""
        days = int(request.query_params.get('days', 30))
        expiring_date = timezone.now().date() + timezone.timedelta(days=days)
        
        expiring_contracts = self.get_queryset().filter(
            status='active',
            end_date__isnull=False,
            end_date__lte=expiring_date,
            end_date__gte=timezone.now().date()
        )
        
        page = self.paginate_queryset(expiring_contracts)
        if page is not None:
            serializer = self.get_serializer(page, many=True)
            return self.get_paginated_response(serializer.data)
        
        serializer = self.get_serializer(expiring_contracts, many=True)
        return Response(serializer.data)
    
    @action(detail=True, methods=['post'])
    def approve(self, request, pk=None):
        """Approve a contract"""
        contract = self.get_object()
        
        if contract.status != 'pending':
            return Response(
                {'error': 'Only pending contracts can be approved.'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        contract.status = 'active'
        contract.approved_by = request.user.employee if hasattr(request.user, 'employee') else None
        contract.approved_at = timezone.now()
        contract.save()
        
        serializer = self.get_serializer(contract)
        return Response(serializer.data)
    
    @action(detail=True, methods=['post'])
    def terminate(self, request, pk=None):
        """Terminate a contract"""
        contract = self.get_object()
        
        if contract.status not in ['active', 'pending']:
            return Response(
                {'error': 'Only active or pending contracts can be terminated.'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        contract.status = 'terminated'
        contract.save()
        
        serializer = self.get_serializer(contract)
        return Response(serializer.data)
    
    @action(detail=False, methods=['get'])
    def statistics(self, request):
        """Get contract statistics"""
        queryset = self.get_queryset()
        
        stats = {
            'total_contracts': queryset.count(),
            'active_contracts': queryset.filter(status='active').count(),
            'pending_contracts': queryset.filter(status='pending').count(),
            'expired_contracts': queryset.filter(status='expired').count(),
            'terminated_contracts': queryset.filter(status='terminated').count(),
            'by_type': {},
            'by_department': {}
        }
        
        # Statistics by contract type
        for contract_type, _ in Contract.CONTRACT_TYPE_CHOICES:
            stats['by_type'][contract_type] = queryset.filter(contract_type=contract_type).count()
        
        # Statistics by department
        departments = queryset.values_list('department', flat=True).distinct()
        for dept in departments:
            if dept:
                stats['by_department'][dept] = queryset.filter(department=dept).count()
        
        return Response(stats)


