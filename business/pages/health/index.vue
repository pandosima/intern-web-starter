<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <h1 class="text-2xl font-bold text-gray-900">Health Check Dashboard</h1>
      <div class="flex space-x-2">
        <el-button @click="refreshStatus" :loading="loading">
          <el-icon><Refresh /></el-icon>
          Refresh
        </el-button>
        <el-button type="primary" @click="checkAllServices" :loading="checkingAll">
          <el-icon><Check /></el-icon>
          Check All Services
        </el-button>
      </div>
    </div>

    <!-- Overall Status -->
    <div class="mb-6">
      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center justify-between">
          <div>
            <h2 class="text-lg font-semibold text-gray-900">Overall System Status</h2>
            <p class="text-sm text-gray-600">Last updated: {{ lastUpdated }}</p>
          </div>
          <div class="flex items-center space-x-4">
            <el-tag 
              :type="getOverallStatusType(overallStatus)" 
              size="large"
              class="text-lg px-4 py-2"
            >
              {{ getOverallStatusText(overallStatus) }}
            </el-tag>
          </div>
        </div>
      </div>
    </div>

    <!-- Summary Cards -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-6">
      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="flex-shrink-0">
            <el-icon class="text-2xl text-green-500"><Check /></el-icon>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-500">Healthy</p>
            <p class="text-2xl font-semibold text-gray-900">{{ summary.healthy || 0 }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="flex-shrink-0">
            <el-icon class="text-2xl text-red-500"><Close /></el-icon>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-500">Unhealthy</p>
            <p class="text-2xl font-semibold text-gray-900">{{ summary.unhealthy || 0 }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="flex-shrink-0">
            <el-icon class="text-2xl text-yellow-500"><Warning /></el-icon>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-500">Degraded</p>
            <p class="text-2xl font-semibold text-gray-900">{{ summary.degraded || 0 }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="flex-shrink-0">
            <el-icon class="text-2xl text-gray-500"><QuestionFilled /></el-icon>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-500">Unknown</p>
            <p class="text-2xl font-semibold text-gray-900">{{ summary.unknown || 0 }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Services Table -->
    <div class="bg-white rounded-lg shadow">
      <div class="px-6 py-4 border-b border-gray-200">
        <h3 class="text-lg font-medium text-gray-900">Services Status</h3>
      </div>
      
      <el-table :data="services" v-loading="loading" stripe>
        <el-table-column prop="name" label="Service Name" min-width="200">
          <template #default="{ row }">
            <div class="flex items-center">
              <el-icon class="mr-2" :class="getServiceIconClass(row.service_type)">
                <component :is="getServiceIcon(row.service_type)" />
              </el-icon>
              <span class="font-medium">{{ row.name }}</span>
            </div>
          </template>
        </el-table-column>

        <el-table-column prop="service_type" label="Type" width="150">
          <template #default="{ row }">
            <el-tag size="small">{{ getServiceTypeText(row.service_type) }}</el-tag>
          </template>
        </el-table-column>

        <el-table-column prop="status" label="Status" width="120">
          <template #default="{ row }">
            <el-tag :type="getStatusType(row.status)">
              {{ row.status_display }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column prop="response_time" label="Response Time" width="150">
          <template #default="{ row }">
            <span v-if="row.response_time">
              {{ row.response_time.toFixed(2) }}ms
            </span>
            <span v-else class="text-gray-400">-</span>
          </template>
        </el-table-column>

        <el-table-column prop="last_check" label="Last Check" width="180">
          <template #default="{ row }">
            {{ formatDateTime(row.last_check) }}
          </template>
        </el-table-column>

        <el-table-column prop="error_message" label="Error Message" min-width="200">
          <template #default="{ row }">
            <span v-if="row.error_message" class="text-red-600 text-sm">
              {{ row.error_message }}
            </span>
            <span v-else class="text-gray-400">-</span>
          </template>
        </el-table-column>

        <el-table-column label="Actions" width="120" fixed="right">
          <template #default="{ row }">
            <el-button 
              size="small" 
              @click="checkService(row.id)"
              :loading="checkingServices[row.id]"
            >
              <el-icon><Refresh /></el-icon>
            </el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <!-- Recent Logs -->
    <div class="mt-6 bg-white rounded-lg shadow">
      <div class="px-6 py-4 border-b border-gray-200">
        <h3 class="text-lg font-medium text-gray-900">Recent Health Check Logs</h3>
      </div>
      
      <div class="p-6">
        <div v-if="recentLogs.length === 0" class="text-center text-gray-500 py-8">
          No recent logs available
        </div>
        <div v-else class="space-y-3">
          <div 
            v-for="log in recentLogs" 
            :key="log.id"
            class="flex items-center justify-between p-3 border rounded-lg"
          >
            <div class="flex items-center space-x-3">
              <el-tag :type="getStatusType(log.status)" size="small">
                {{ log.status_display }}
              </el-tag>
              <span class="font-medium">{{ log.service_name }}</span>
              <span v-if="log.response_time" class="text-sm text-gray-500">
                {{ log.response_time.toFixed(2) }}ms
              </span>
            </div>
            <div class="text-sm text-gray-500">
              {{ formatDateTime(log.checked_at) }}
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { 
  Refresh, Check, Close, Warning, QuestionFilled,
  Database, Connection, Document, CloudUpload, Setting
} from '@element-plus/icons-vue'

definePageMeta({
  layout: 'default'
})

// Reactive data
const loading = ref(false)
const checkingAll = ref(false)
const checkingServices = reactive({})
const overallStatus = ref('unknown')
const summary = reactive({
  total: 0,
  healthy: 0,
  unhealthy: 0,
  degraded: 0,
  unknown: 0
})
const services = ref([])
const recentLogs = ref([])
const lastUpdated = ref('')

// Methods
const loadHealthStatus = async () => {
  loading.value = true
  try {
    const response = await $fetch('/healthcheck/')
    
    overallStatus.value = response.overall_status
    Object.assign(summary, response.summary)
    services.value = response.services || []
    recentLogs.value = response.recent_logs || []
    lastUpdated.value = formatDateTime(response.timestamp)
  } catch (error) {
    ElMessage.error('Failed to load health status')
    console.error(error)
  } finally {
    loading.value = false
  }
}

const refreshStatus = () => {
  loadHealthStatus()
}

const checkAllServices = async () => {
  checkingAll.value = true
  try {
    await $fetch('/healthcheck/check-all/', {
      method: 'POST'
    })
    ElMessage.success('Health checks completed')
    loadHealthStatus()
  } catch (error) {
    ElMessage.error('Failed to check all services')
    console.error(error)
  } finally {
    checkingAll.value = false
  }
}

const checkService = async (serviceId) => {
  checkingServices[serviceId] = true
  try {
    await $fetch(`/healthcheck/services/${serviceId}/check/`, {
      method: 'POST'
    })
    ElMessage.success('Service check completed')
    loadHealthStatus()
  } catch (error) {
    ElMessage.error('Failed to check service')
    console.error(error)
  } finally {
    checkingServices[serviceId] = false
  }
}

const getOverallStatusType = (status) => {
  const types = {
    'healthy': 'success',
    'unhealthy': 'danger',
    'degraded': 'warning',
    'unknown': 'info'
  }
  return types[status] || 'info'
}

const getOverallStatusText = (status) => {
  const texts = {
    'healthy': 'All Systems Healthy',
    'unhealthy': 'System Unhealthy',
    'degraded': 'System Degraded',
    'unknown': 'Status Unknown'
  }
  return texts[status] || 'Unknown'
}

const getStatusType = (status) => {
  const types = {
    'healthy': 'success',
    'unhealthy': 'danger',
    'degraded': 'warning',
    'unknown': 'info'
  }
  return types[status] || 'info'
}

const getServiceIcon = (serviceType) => {
  const icons = {
    'database': Database,
    'redis': Connection,
    'elasticsearch': Document,
    'storage': CloudUpload,
    'external_api': Connection,
    'custom': Setting
  }
  return icons[serviceType] || Setting
}

const getServiceIconClass = (serviceType) => {
  const classes = {
    'database': 'text-blue-500',
    'redis': 'text-red-500',
    'elasticsearch': 'text-yellow-500',
    'storage': 'text-green-500',
    'external_api': 'text-purple-500',
    'custom': 'text-gray-500'
  }
  return classes[serviceType] || 'text-gray-500'
}

const getServiceTypeText = (serviceType) => {
  const texts = {
    'database': 'Database',
    'redis': 'Redis',
    'elasticsearch': 'Elasticsearch',
    'storage': 'Storage',
    'external_api': 'External API',
    'custom': 'Custom'
  }
  return texts[serviceType] || 'Custom'
}

const formatDateTime = (dateString) => {
  if (!dateString) return '-'
  return new Date(dateString).toLocaleString('vi-VN')
}

// Lifecycle
onMounted(() => {
  loadHealthStatus()
})
</script>
