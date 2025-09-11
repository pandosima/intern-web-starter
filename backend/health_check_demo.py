#!/usr/bin/env python
"""
Demo script để test health check functionality
"""
import os
import sys
import django
from django.conf import settings

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings.base')
django.setup()

import time
from django.db import connection
from django.core.cache import cache
from django.utils import timezone

def check_database():
    """Check database connection"""
    try:
        start_time = time.time()
        with connection.cursor() as cursor:
            cursor.execute("SELECT 1")
            cursor.fetchone()
        response_time = (time.time() - start_time) * 1000
        return {
            'name': 'Database',
            'service_type': 'database',
            'status': 'healthy',
            'response_time': response_time,
            'error_message': None
        }
    except Exception as e:
        return {
            'name': 'Database',
            'service_type': 'database',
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
            'name': 'Redis Cache',
            'service_type': 'redis',
            'status': 'healthy',
            'response_time': response_time,
            'error_message': None
        }
    except Exception as e:
        return {
            'name': 'Redis Cache',
            'service_type': 'redis',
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
            'name': 'File Storage',
            'service_type': 'storage',
            'status': 'healthy',
            'response_time': response_time,
            'error_message': None
        }
    except Exception as e:
        return {
            'name': 'File Storage',
            'service_type': 'storage',
            'status': 'unhealthy',
            'response_time': None,
            'error_message': str(e)
        }

def main():
    """Main function to run health checks"""
    print("🔍 Health Check Demo - Checking all services...")
    print("=" * 50)
    
    # Run all health checks
    services = [check_database(), check_redis(), check_storage()]
    
    # Display results
    healthy_count = 0
    unhealthy_count = 0
    
    for service in services:
        status_icon = "✅" if service['status'] == 'healthy' else "❌"
        print(f"{status_icon} {service['name']} ({service['service_type']})")
        print(f"   Status: {service['status'].upper()}")
        
        if service['response_time']:
            print(f"   Response Time: {service['response_time']:.2f}ms")
        
        if service['error_message']:
            print(f"   Error: {service['error_message']}")
        
        print()
        
        if service['status'] == 'healthy':
            healthy_count += 1
        else:
            unhealthy_count += 1
    
    # Overall status
    print("=" * 50)
    if unhealthy_count == 0:
        overall_status = "🟢 ALL SYSTEMS HEALTHY"
    else:
        overall_status = "🔴 SYSTEM UNHEALTHY"
    
    print(f"Overall Status: {overall_status}")
    print(f"Summary: {healthy_count} healthy, {unhealthy_count} unhealthy")
    print(f"Timestamp: {timezone.now().isoformat()}")

if __name__ == "__main__":
    main()
