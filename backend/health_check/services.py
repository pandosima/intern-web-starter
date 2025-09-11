import time
import requests
from django.db import connection
from django.core.cache import cache
from django.conf import settings
from django.utils import timezone
from .models import ServiceStatus, HealthCheckLog


class HealthCheckService:
    """
    Service để thực hiện health check cho các services
    """
    
    @staticmethod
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
    
    @staticmethod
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
    
    @staticmethod
    def check_elasticsearch():
        """Check Elasticsearch connection"""
        try:
            # Check if OpenSearch/Elasticsearch is configured
            if hasattr(settings, 'OPENSEARCH_DSL') and settings.OPENSEARCH_DSL:
                from django_opensearch_dsl.connections import connections
                start_time = time.time()
                connections.get_connection().cluster.health()
                response_time = (time.time() - start_time) * 1000
                return {
                    'status': 'healthy',
                    'response_time': response_time,
                    'error_message': None
                }
            else:
                return {
                    'status': 'unknown',
                    'response_time': None,
                    'error_message': 'Elasticsearch not configured'
                }
        except Exception as e:
            return {
                'status': 'unhealthy',
                'response_time': None,
                'error_message': str(e)
            }
    
    @staticmethod
    def check_external_api(url, timeout=5):
        """Check external API endpoint"""
        try:
            start_time = time.time()
            response = requests.get(url, timeout=timeout)
            response_time = (time.time() - start_time) * 1000
            
            if response.status_code == 200:
                return {
                    'status': 'healthy',
                    'response_time': response_time,
                    'error_message': None
                }
            else:
                return {
                    'status': 'degraded',
                    'response_time': response_time,
                    'error_message': f'HTTP {response.status_code}'
                }
        except Exception as e:
            return {
                'status': 'unhealthy',
                'response_time': None,
                'error_message': str(e)
            }
    
    @staticmethod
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
    
    @classmethod
    def check_service(cls, service):
        """Check a specific service"""
        check_methods = {
            'database': cls.check_database,
            'redis': cls.check_redis,
            'elasticsearch': cls.check_elasticsearch,
            'storage': cls.check_storage,
        }
        
        if service.service_type in check_methods:
            return check_methods[service.service_type]()
        elif service.service_type == 'external_api' and service.endpoint:
            return cls.check_external_api(service.endpoint)
        else:
            return {
                'status': 'unknown',
                'response_time': None,
                'error_message': 'No check method available'
            }
    
    @classmethod
    def run_all_checks(cls):
        """Run health checks for all active services"""
        services = ServiceStatus.objects.filter(is_active=True)
        results = []
        
        for service in services:
            result = cls.check_service(service)
            
            # Update service status
            service.status = result['status']
            service.response_time = result['response_time']
            service.error_message = result['error_message']
            service.last_check = timezone.now()
            service.save()
            
            # Log the check
            HealthCheckLog.objects.create(
                service=service,
                status=result['status'],
                response_time=result['response_time'],
                error_message=result['error_message']
            )
            
            results.append({
                'service': service,
                'result': result
            })
        
        return results


class HealthCheckManager:
    """
    Manager để quản lý health checks
    """
    
    @staticmethod
    def get_overall_status():
        """Get overall system status"""
        services = ServiceStatus.objects.filter(is_active=True)
        
        if not services.exists():
            return 'unknown'
        
        statuses = [service.status for service in services]
        
        if all(status == 'healthy' for status in statuses):
            return 'healthy'
        elif any(status == 'unhealthy' for status in statuses):
            return 'unhealthy'
        elif any(status == 'degraded' for status in statuses):
            return 'degraded'
        else:
            return 'unknown'
    
    @staticmethod
    def get_services_summary():
        """Get summary of all services"""
        services = ServiceStatus.objects.filter(is_active=True)
        
        summary = {
            'total': services.count(),
            'healthy': services.filter(status='healthy').count(),
            'unhealthy': services.filter(status='unhealthy').count(),
            'degraded': services.filter(status='degraded').count(),
            'unknown': services.filter(status='unknown').count(),
            'overall_status': HealthCheckManager.get_overall_status()
        }
        
        return summary
    
    @staticmethod
    def initialize_default_services():
        """Initialize default services if they don't exist"""
        default_services = [
            {
                'name': 'Database',
                'service_type': 'database',
                'endpoint': None
            },
            {
                'name': 'Redis Cache',
                'service_type': 'redis',
                'endpoint': None
            },
            {
                'name': 'Elasticsearch',
                'service_type': 'elasticsearch',
                'endpoint': None
            },
            {
                'name': 'File Storage',
                'service_type': 'storage',
                'endpoint': None
            }
        ]
        
        for service_data in default_services:
            service, created = ServiceStatus.objects.get_or_create(
                name=service_data['name'],
                defaults={
                    'service_type': service_data['service_type'],
                    'endpoint': service_data['endpoint'],
                    'status': 'unknown'
                }
            )
            if created:
                print(f"Created default service: {service.name}")
