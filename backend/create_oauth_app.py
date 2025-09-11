#!/usr/bin/env python
import os
import sys
import django

# Add the current directory to Python path
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings.base')
django.setup()

from oauth.models import Application
from core.settings.base import BUSINESS_CLIENT_ID, BUSINESS_CLIENT_SECRET

try:
    # Tạo hoặc cập nhật OAuth2 Application
    application, created = Application.objects.get_or_create(
        client_id=BUSINESS_CLIENT_ID,
        defaults={
            'name': 'Business Application',
            'client_secret': BUSINESS_CLIENT_SECRET,
            'client_type': Application.CLIENT_CONFIDENTIAL,
            'authorization_grant_type': Application.GRANT_PASSWORD,
        }
    )
    
    if created:
        print(f'OAuth2 Application created: {application.name}')
    else:
        print(f'OAuth2 Application already exists: {application.name}')
        
    print(f'Client ID: {application.client_id}')
    print(f'Client Type: {application.get_client_type_display()}')
    print(f'Grant Type: {application.get_authorization_grant_type_display()}')
    
except Exception as e:
    print(f'Error: {e}')
