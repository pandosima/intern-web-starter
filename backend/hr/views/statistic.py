from rest_framework import viewsets
from rest_framework.decorators import action
from rest_framework.response import Response
from django.db.models import Count, Q
from businesses.models import Employee
from oauth.models import User
from hr.models import Title, Unit


class HRStatisticViewSet(viewsets.ViewSet):
    """
    ViewSet for HR statistics
    """

    @action(detail=False, methods=['get'])
    def overview(self, request):
        """
        Get HR overview statistics
        """
        # Count employees by status
        employee_stats = Employee.objects.aggregate(
            total=Count('id'),
            active=Count('id', filter=Q(status=1))
        )
        
        # Count users
        user_count = User.objects.count()
        
        # Count titles and units
        title_count = Title.objects.count()
        unit_count = Unit.objects.count()
        
        return Response({
            'employees': employee_stats,
            'users': user_count,
            'titles': title_count,
            'units': unit_count
        })

    @action(detail=False, methods=['get'])
    def employee_distribution(self, request):
        """
        Get employee distribution by office/department
        """
        # This is a placeholder - you can customize based on your needs
        return Response({
            'by_office': [],
            'by_department': [],
            'by_title': []
        })