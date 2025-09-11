from django.urls import re_path, include, path
from rest_framework_nested import routers
from base import routers

from .views import (
    GroupViewSet,
    OfficeViewSet,
    HolidayViewSet,
    WorkSessionViewSet,
    UnitViewSet,
    UnitTypeViewSet,
    EmployeeListCreateView,
    EmployeeDetailView,
    employee_stats,
    employee_departments,
    RoleListCreateView,
    RoleDetailView,
    EmployeeRoleListCreateView,
    EmployeeRoleDetailView,
    role_stats,
    role_types
)
from .test_views import test_employees, test_roles
from .views.statistic import HRStatisticViewSet

app_name = "hr"
router = routers.MutipleUpdateRouter(trailing_slash=False)

router.register(r'groups', GroupViewSet, basename="groups")
router.register(r'offices', OfficeViewSet, basename="offices")
router.register(r'units', UnitViewSet, basename="units")
router.register(r'unit-types', UnitTypeViewSet, basename="unit-types")
router.register(r'statistics', HRStatisticViewSet, basename="hr-statistics")

group_router = routers.NestedMutipleUpdateRouter(router, r'groups', lookup='group')
group_router.register(r'offices', OfficeViewSet, basename="offices")

office_router = routers.NestedMutipleUpdateRouter(group_router, r'offices', lookup='office')
office_router.register(r'holidays', HolidayViewSet, basename="holidays")
office_router.register(r'work-sessions', WorkSessionViewSet, basename="work-sessions")

office_router_non_group = routers.NestedMutipleUpdateRouter(router, r'offices', lookup='office')
office_router_non_group.register(r'holidays', HolidayViewSet, basename="holidays")
office_router_non_group.register(r'work-sessions', WorkSessionViewSet, basename="work-sessions")

urlpatterns = [
    re_path(r'^api/v1/', include(router.urls)),
    re_path(r'^api/v1/', include(group_router.urls)),
    re_path(r'^api/v1/', include(office_router.urls)),
    re_path(r'^api/v1/', include(office_router_non_group.urls)),
    
    # Test endpoints for simple data access
    path('test/employees/', test_employees, name='test-employees'),
    path('test/roles/', test_roles, name='test-roles'),
    
    # Employee URLs
    path('api/v1/employees/', EmployeeListCreateView.as_view(), name='employee-list-create'),
    path('api/v1/employees/<int:pk>/', EmployeeDetailView.as_view(), name='employee-detail'),
    path('api/v1/employees/stats/', employee_stats, name='employee-stats'),
    path('api/v1/employees/departments/', employee_departments, name='employee-departments'),
    
    # Role URLs
    path('api/v1/roles/', RoleListCreateView.as_view(), name='role-list-create'),
    path('api/v1/roles/<int:pk>/', RoleDetailView.as_view(), name='role-detail'),
    path('api/v1/roles/stats/', role_stats, name='role-stats'),
    path('api/v1/roles/types/', role_types, name='role-types'),
    
    # Employee Role URLs
    path('api/v1/employee-roles/', EmployeeRoleListCreateView.as_view(), name='employee-role-list-create'),
    path('api/v1/employee-roles/<int:pk>/', EmployeeRoleDetailView.as_view(), name='employee-role-detail'),
]
