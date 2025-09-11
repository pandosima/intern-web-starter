<template>
    <div class="flex flex-col justify-center pt-20 px-5 gap-2">
        <!-- Statistics Cards -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">Total Roles</h3>
                <p class="text-2xl font-bold text-blue-600">{{ roles.length }}</p>
            </div>
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">Active Roles</h3>
                <p class="text-2xl font-bold text-green-600">{{ activeRoles }}</p>
            </div>
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">Management</h3>
                <p class="text-2xl font-bold text-purple-600">{{ managementRoles }}</p>
            </div>
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">Departments</h3>
                <p class="text-2xl font-bold text-orange-600">{{ uniqueDepartments.length }}</p>
            </div>
        </div>

        <!-- Role Table -->
        <div class="bg-white rounded-lg shadow overflow-hidden">
            <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Roles</h3>
            </div>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Role Name</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Department</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Level</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Permissions</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Assigned To</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Created</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <tr v-for="role in roles" :key="role.id" class="hover:bg-gray-50">
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ role.name }}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ role.department }}</td>
                            <td class="px-6 py-4 whitespace-nowrap">
                                <span 
                                    :class="getLevelClass(role.level)"
                                    class="inline-flex px-2 py-1 text-xs font-semibold rounded-full"
                                >
                                    {{ formatLevel(role.level) }}
                                </span>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                <div class="flex flex-wrap gap-1">
                                    <span 
                                        v-for="permission in role.permissions" 
                                        :key="permission"
                                        class="inline-flex px-2 py-1 text-xs bg-blue-100 text-blue-800 rounded"
                                    >
                                        {{ permission }}
                                    </span>
                                </div>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                                {{ getAssignedEmployees(role.id) }}
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap">
                                <span 
                                    :class="getStatusClass(role.is_active)"
                                    class="inline-flex px-2 py-1 text-xs font-semibold rounded-full"
                                >
                                    {{ role.is_active ? 'Active' : 'Inactive' }}
                                </span>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatDate(role.created_at) }}</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
definePageMeta({
  layout: 'hrm'
})

// Fake data tương tự như trong database
const roles = ref([
    {
        id: 1,
        name: 'Developer',
        description: 'Software Developer Role',
        department: 'Engineering',
        level: 'junior',
        permissions: ['code_read', 'code_write'],
        is_active: true,
        created_at: '2024-01-15'
    },
    {
        id: 2,
        name: 'Manager',
        description: 'Management Role',
        department: 'HR',
        level: 'senior',
        permissions: ['employee_read', 'employee_write', 'reports_read'],
        is_active: true,
        created_at: '2024-01-15'
    },
    {
        id: 3,
        name: 'Analyst',
        description: 'Data Analysis Role',
        department: 'Finance',
        level: 'mid',
        permissions: ['data_read', 'reports_read'],
        is_active: true,
        created_at: '2024-01-15'
    },
    {
        id: 4,
        name: 'Specialist',
        description: 'Technical Specialist Role',
        department: 'Sales',
        level: 'mid',
        permissions: ['sales_read', 'customer_write'],
        is_active: true,
        created_at: '2024-01-15'
    },
    {
        id: 5,
        name: 'Officer',
        description: 'Administrative Officer Role',
        department: 'IT',
        level: 'junior',
        permissions: ['admin_read'],
        is_active: true,
        created_at: '2024-01-15'
    },
    {
        id: 6,
        name: 'Senior Developer',
        description: 'Senior Software Developer Role',
        department: 'Engineering',
        level: 'senior',
        permissions: ['code_read', 'code_write', 'code_admin', 'team_lead'],
        is_active: true,
        created_at: '2024-01-15'
    },
    {
        id: 7,
        name: 'HR Manager',
        description: 'Human Resources Manager Role',
        department: 'HR',
        level: 'senior',
        permissions: ['employee_read', 'employee_write', 'employee_admin', 'reports_read'],
        is_active: true,
        created_at: '2024-01-15'
    },
    {
        id: 8,
        name: 'IT Support',
        description: 'IT Support Role',
        department: 'IT',
        level: 'junior',
        permissions: ['system_read', 'ticket_write'],
        is_active: true,
        created_at: '2024-01-15'
    }
]);

// Employee-Role assignments fake data
const employeeRoles = ref([
    { employee_id: 1, role_id: 1, employee_name: 'Employee1 Lastname' },
    { employee_id: 2, role_id: 2, employee_name: 'Employee2 Lastname' },
    { employee_id: 3, role_id: 3, employee_name: 'Employee3 Lastname' },
    { employee_id: 4, role_id: 4, employee_name: 'Employee4 Lastname' },
    { employee_id: 5, role_id: 5, employee_name: 'Employee5 Lastname' },
    { employee_id: 6, role_id: 6, employee_name: 'Employee6 Lastname' },
    { employee_id: 7, role_id: 7, employee_name: 'Employee7 Lastname' },
    { employee_id: 8, role_id: 3, employee_name: 'Employee8 Lastname' },
    { employee_id: 9, role_id: 4, employee_name: 'Employee9 Lastname' },
    { employee_id: 10, role_id: 8, employee_name: 'Employee10 Lastname' }
]);

// Computed properties
const activeRoles = computed(() => 
    roles.value.filter(role => role.is_active).length
);

const managementRoles = computed(() => 
    roles.value.filter(role => 
        role.name.toLowerCase().includes('manager') || 
        role.level === 'senior'
    ).length
);

const uniqueDepartments = computed(() => 
    [...new Set(roles.value.map(role => role.department))]
);

// Helper functions
const getAssignedEmployees = (roleId: number) => {
    const assignments = employeeRoles.value.filter(er => er.role_id === roleId);
    if (assignments.length === 0) return 'None';
    if (assignments.length === 1) return assignments[0].employee_name;
    return `${assignments.length} employees`;
};

const getLevelClass = (level: string) => {
    switch (level) {
        case 'junior': return 'bg-green-100 text-green-800';
        case 'mid': return 'bg-yellow-100 text-yellow-800';
        case 'senior': return 'bg-red-100 text-red-800';
        default: return 'bg-gray-100 text-gray-800';
    }
};

const formatLevel = (level: string) => {
    return level.charAt(0).toUpperCase() + level.slice(1);
};

const getStatusClass = (isActive: boolean) => {
    return isActive ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800';
};

const formatDate = (dateString: string) => {
    return new Date(dateString).toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric'
    });
};
</script>
