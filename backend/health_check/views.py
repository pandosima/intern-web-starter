from django.http import JsonResponse, HttpResponse
from django.views.decorators.http import require_http_methods
from django.views.decorators.csrf import csrf_exempt
from django.utils.decorators import method_decorator
from django.utils import timezone
from django.views import View
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import AllowAny
from rest_framework.response import Response
from rest_framework import status
import json
import time
from django.db import connection
from django.core.cache import cache
from django.conf import settings


def check_database():
    """Check database connection"""
    try:
        start_time = time.time()
        with connection.cursor() as cursor:
            cursor.execute("SELECT 1")
            cursor.fetchone()
        response_time = (time.time() - start_time) * 1000
        return {
            'status': 'healthy',
            'response_time': response_time,
            'error_message': None
        }
    except Exception as e:
        return {
            'status': 'unhealthy',
            'response_time': None,
            'error_message': str(e)
        }

def check_redis():
    """Check Redis connection"""
    try:
        start_time = time.time()
        cache.set('health_check', 'test', 10)
        cache.get('health_check')
        response_time = (time.time() - start_time) * 1000
        return {
            'status': 'healthy',
            'response_time': response_time,
            'error_message': None
        }
    except Exception as e:
        return {
            'status': 'unhealthy',
            'response_time': None,
            'error_message': str(e)
        }

def check_storage():
    """Check file storage"""
    try:
        start_time = time.time()
        from django.core.files.storage import default_storage
        from django.core.files.base import ContentFile
        test_file = 'health_check_test.txt'
        default_storage.save(test_file, ContentFile(b'test'))
        default_storage.delete(test_file)
        response_time = (time.time() - start_time) * 1000
        return {
            'status': 'healthy',
            'response_time': response_time,
            'error_message': None
        }
    except Exception as e:
        return {
            'status': 'unhealthy',
            'response_time': None,
            'error_message': str(e)
        }

@api_view(['GET'])
@permission_classes([AllowAny])
def index(request):
    """
    Index view để hiển thị trạng thái của tất cả services
    """
    try:
        # Định nghĩa các services cần check
        services_to_check = [
            {
                'name': 'Database',
                'service_type': 'database',
                'check_function': check_database
            },
            {
                'name': 'Redis Cache',
                'service_type': 'redis',
                'check_function': check_redis
            },
            {
                'name': 'File Storage',
                'service_type': 'storage',
                'check_function': check_storage
            }
        ]
        
        # Chạy health checks
        services_data = []
        healthy_count = 0
        unhealthy_count = 0
        
        for service_config in services_to_check:
            result = service_config['check_function']()
            
            service_data = {
                'name': service_config['name'],
                'service_type': service_config['service_type'],
                'status': result['status'],
                'status_display': result['status'].title(),
                'response_time': result['response_time'],
                'error_message': result['error_message'],
                'last_check': timezone.now().isoformat(),
                'is_healthy': result['status'] == 'healthy'
            }
            
            services_data.append(service_data)
            
            if result['status'] == 'healthy':
                healthy_count += 1
            else:
                unhealthy_count += 1
        
        # Xác định overall status
        if unhealthy_count == 0:
            overall_status = 'healthy'
        else:
            overall_status = 'unhealthy'
        
        summary = {
            'total': len(services_data),
            'healthy': healthy_count,
            'unhealthy': unhealthy_count,
            'degraded': 0,
            'unknown': 0,
            'overall_status': overall_status
        }
        
        response_data = {
            'overall_status': overall_status,
            'summary': summary,
            'services': services_data,
            'recent_logs': [],  # Không có logs trong version đơn giản
            'timestamp': timezone.now().isoformat()
        }
        
        return Response(response_data, status=status.HTTP_200_OK)
        
    except Exception as e:
        return Response({
            'error': 'Failed to get health status',
            'message': str(e),
            'overall_status': 'unhealthy'
        }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)




# Simple text response for basic health check
def simple_health(request):
    """
    Simple health check endpoint trả về text
    """
    try:
        # Quick database check
        from django.db import connection
        with connection.cursor() as cursor:
            cursor.execute("SELECT 1")
        
        return HttpResponse("The service is up and healthy.", status=200)
    except Exception as e:
        return HttpResponse(f"The service is unhealthy: {str(e)}", status=500)
