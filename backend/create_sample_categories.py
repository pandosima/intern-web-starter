#!/usr/bin/env python
import os
import sys
import django

# Add the project directory to Python path
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

# Set up Django environment
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings.base')
os.environ.setdefault('DISABLE_OPENSEARCH', 'true')
django.setup()

from websites.models import ArticleCategory
from contents.models import ShortContent

def create_sample_categories():
    try:
        # Tạo ShortContent cho name
        name1, created = ShortContent.objects.get_or_create(origin='Technology')
        name2, created = ShortContent.objects.get_or_create(origin='Business')
        name3, created = ShortContent.objects.get_or_create(origin='Lifestyle')
        
        # Tạo ArticleCategory
        cat1, created = ArticleCategory.objects.get_or_create(
            name=name1,
            defaults={
                'slug': 'technology',
                'description': 'Articles about technology and innovation'
            }
        )
        
        cat2, created = ArticleCategory.objects.get_or_create(
            name=name2,
            defaults={
                'slug': 'business',
                'description': 'Business and entrepreneurship articles'
            }
        )
        
        cat3, created = ArticleCategory.objects.get_or_create(
            name=name3,
            defaults={
                'slug': 'lifestyle',
                'description': 'Lifestyle and personal development articles'
            }
        )
        
        print(f'Created categories: {cat1.id}, {cat2.id}, {cat3.id}')
        print('Sample categories created successfully!')
        
    except Exception as e:
        print(f'Error creating categories: {e}')

if __name__ == '__main__':
    create_sample_categories()
