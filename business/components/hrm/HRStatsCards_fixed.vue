<template>
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <!-- Total Employees -->
        <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-sm font-medium text-gray-600">Total Employees</p>
                    <p class="text-2xl font-bold text-gray-900 mt-1">{{ stats.totalEmployees }}</p>
                    <p class="text-xs text-green-600 mt-1">+{{ stats.newThisMonth }} this month</p>
                </div>
                <div class="p-3 bg-blue-100 rounded-full">
                    <IconUsers class="h-6 w-6 text-blue-600" />
                </div>
            </div>
        </div>

        <!-- Active Employees -->
        <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-sm font-medium text-gray-600">Active Employees</p>
                    <p class="text-2xl font-bold text-gray-900 mt-1">{{ stats.activeEmployees }}</p>
                    <p class="text-xs text-gray-500 mt-1">{{ ((stats.activeEmployees / stats.totalEmployees) * 100).toFixed(1) }}% of total</p>
                </div>
                <div class="p-3 bg-green-100 rounded-full">
                    <IconUsers class="h-6 w-6 text-green-600" />
                </div>
            </div>
        </div>

        <!-- Total Roles -->
        <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-sm font-medium text-gray-600">Total Roles</p>
                    <p class="text-2xl font-bold text-gray-900 mt-1">{{ stats.totalRoles }}</p>
                    <p class="text-xs text-blue-600 mt-1">{{ stats.assignedRoles }} assigned</p>
                </div>
                <div class="p-3 bg-purple-100 rounded-full">
                    <IconRoles class="h-6 w-6 text-purple-600" />
                </div>
            </div>
        </div>

        <!-- Departments -->
        <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-sm font-medium text-gray-600">Departments</p>
                    <p class="text-2xl font-bold text-gray-900 mt-1">{{ stats.totalDepartments }}</p>
                    <p class="text-xs text-yellow-600 mt-1">{{ stats.activeDepartments }} active</p>
                </div>
                <div class="p-3 bg-yellow-100 rounded-full">
                    <IconRoles class="h-6 w-6 text-yellow-600" />
                </div>
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
import IconUsers from '~/assets/icons/users.svg'
import IconRoles from '~/assets/icons/roles.svg'

// Props
interface Props {
    refreshTrigger?: number
}
const props = defineProps<Props>()

// Fake statistics data
const stats = ref({
    totalEmployees: 10,
    activeEmployees: 9,
    newThisMonth: 2,
    totalRoles: 8,
    assignedRoles: 7,
    totalDepartments: 5,
    activeDepartments: 5
})

// Watch for refresh trigger
watch(() => props.refreshTrigger, () => {
    // Simulate data refresh with slight variations
    stats.value = {
        ...stats.value,
        newThisMonth: Math.floor(Math.random() * 5) + 1
    }
})
</script>
