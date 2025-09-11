<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-3xl font-bold text-gray-900">Contract Management</h1>
            <p class="mt-2 text-sm text-gray-600">Manage employee contracts and agreements</p>
          </div>
          <div class="flex space-x-3">
            <button
              @click="showCreateModal = true"
              class="inline-flex items-center px-4 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <PlusIcon class="h-4 w-4 mr-2" />
              New Contract
            </button>
            <button
              @click="refreshData"
              class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <ArrowPathIcon class="h-4 w-4 mr-2" />
              Refresh
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Statistics Cards -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        <div class="bg-white overflow-hidden shadow rounded-lg">
          <div class="p-5">
            <div class="flex items-center">
              <div class="flex-shrink-0">
                <DocumentTextIcon class="h-6 w-6 text-blue-600" />
              </div>
              <div class="ml-5 w-0 flex-1">
                <dl>
                  <dt class="text-sm font-medium text-gray-500 truncate">Total Contracts</dt>
                  <dd class="text-lg font-medium text-gray-900">{{ statistics.total_contracts || 0 }}</dd>
                </dl>
              </div>
            </div>
          </div>
        </div>

        <div class="bg-white overflow-hidden shadow rounded-lg">
          <div class="p-5">
            <div class="flex items-center">
              <div class="flex-shrink-0">
                <CheckCircleIcon class="h-6 w-6 text-green-600" />
              </div>
              <div class="ml-5 w-0 flex-1">
                <dl>
                  <dt class="text-sm font-medium text-gray-500 truncate">Active Contracts</dt>
                  <dd class="text-lg font-medium text-gray-900">{{ statistics.active_contracts || 0 }}</dd>
                </dl>
              </div>
            </div>
          </div>
        </div>

        <div class="bg-white overflow-hidden shadow rounded-lg">
          <div class="p-5">
            <div class="flex items-center">
              <div class="flex-shrink-0">
                <ClockIcon class="h-6 w-6 text-yellow-600" />
              </div>
              <div class="ml-5 w-0 flex-1">
                <dl>
                  <dt class="text-sm font-medium text-gray-500 truncate">Pending</dt>
                  <dd class="text-lg font-medium text-gray-900">{{ statistics.pending_contracts || 0 }}</dd>
                </dl>
              </div>
            </div>
          </div>
        </div>

        <div class="bg-white overflow-hidden shadow rounded-lg">
          <div class="p-5">
            <div class="flex items-center">
              <div class="flex-shrink-0">
                <ExclamationTriangleIcon class="h-6 w-6 text-red-600" />
              </div>
              <div class="ml-5 w-0 flex-1">
                <dl>
                  <dt class="text-sm font-medium text-gray-500 truncate">Expiring Soon</dt>
                  <dd class="text-lg font-medium text-gray-900">{{ expiringContracts.length }}</dd>
                </dl>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Filters and Search -->
      <div class="bg-white shadow rounded-lg mb-6">
        <div class="px-6 py-4 border-b border-gray-200">
          <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between space-y-4 sm:space-y-0">
            <div class="flex flex-col sm:flex-row space-y-2 sm:space-y-0 sm:space-x-4">
              <!-- Search -->
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <MagnifyingGlassIcon class="h-5 w-5 text-gray-400" />
                </div>
                <input
                  v-model="searchQuery"
                  type="text"
                  placeholder="Search contracts..."
                  class="block w-full pl-10 pr-3 py-2 border border-gray-300 rounded-md leading-5 bg-white placeholder-gray-500 focus:outline-none focus:placeholder-gray-400 focus:ring-1 focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                />
              </div>

              <!-- Status Filter -->
              <select
                v-model="statusFilter"
                class="block w-full pl-3 pr-10 py-2 text-base border border-gray-300 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm rounded-md"
              >
                <option value="">All Status</option>
                <option value="draft">Draft</option>
                <option value="pending">Pending</option>
                <option value="active">Active</option>
                <option value="expired">Expired</option>
                <option value="terminated">Terminated</option>
                <option value="cancelled">Cancelled</option>
              </select>

              <!-- Contract Type Filter -->
              <select
                v-model="typeFilter"
                class="block w-full pl-3 pr-10 py-2 text-base border border-gray-300 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm rounded-md"
              >
                <option value="">All Types</option>
                <option value="full_time">Full Time</option>
                <option value="part_time">Part Time</option>
                <option value="contractor">Contractor</option>
                <option value="intern">Intern</option>
                <option value="temporary">Temporary</option>
                <option value="freelance">Freelance</option>
              </select>
            </div>

            <div class="flex space-x-2">
              <button
                @click="loadExpiringContracts"
                class="inline-flex items-center px-3 py-2 border border-gray-300 shadow-sm text-sm leading-4 font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
              >
                <ExclamationTriangleIcon class="h-4 w-4 mr-2" />
                Expiring
              </button>
              <button
                @click="loadActiveContracts"
                class="inline-flex items-center px-3 py-2 border border-gray-300 shadow-sm text-sm leading-4 font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
              >
                <CheckCircleIcon class="h-4 w-4 mr-2" />
                Active
              </button>
            </div>
          </div>
        </div>

        <!-- Contracts Table -->
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Contract
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Employee
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Position
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Type
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Duration
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Salary
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Status
                </th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Actions
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-if="loading" class="animate-pulse">
                <td colspan="8" class="px-6 py-4 text-center">
                  <div class="flex justify-center">
                    <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600"></div>
                    <span class="ml-2">Loading contracts...</span>
                  </div>
                </td>
              </tr>
              <tr v-else-if="contracts.length === 0">
                <td colspan="8" class="px-6 py-4 text-center text-gray-500">
                  No contracts found
                </td>
              </tr>
              <tr v-else v-for="contract in contracts" :key="contract.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm font-medium text-gray-900">{{ contract.contract_number }}</div>
                  <div class="text-sm text-gray-500">{{ formatDate(contract.created_at) }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="flex items-center">
                    <div class="flex-shrink-0 h-10 w-10">
                      <div class="h-10 w-10 rounded-full bg-gray-300 flex items-center justify-center">
                        <span class="text-sm font-medium text-gray-700">
                          {{ getInitials(contract.employee_name) }}
                        </span>
                      </div>
                    </div>
                    <div class="ml-4">
                      <div class="text-sm font-medium text-gray-900">{{ contract.employee_name }}</div>
                      <div class="text-sm text-gray-500">{{ contract.employee_email }}</div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm text-gray-900">{{ contract.position }}</div>
                  <div class="text-sm text-gray-500">{{ contract.department || 'N/A' }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                    {{ formatContractType(contract.contract_type) }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  <div>{{ formatDate(contract.start_date) }}</div>
                  <div class="text-gray-500">{{ contract.end_date ? formatDate(contract.end_date) : 'Indefinite' }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatCurrency(contract.basic_salary) }} {{ contract.currency }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span :class="getStatusClass(contract.status)" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium">
                    {{ formatStatus(contract.status) }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                  <div class="flex justify-end space-x-2">
                    <button
                      @click="viewContract(contract)"
                      class="text-blue-600 hover:text-blue-900"
                    >
                      View
                    </button>
                    <button
                      @click="editContract(contract)"
                      class="text-indigo-600 hover:text-indigo-900"
                    >
                      Edit
                    </button>
                    <button
                      v-if="contract.status === 'pending'"
                      @click="approveContract(contract)"
                      class="text-green-600 hover:text-green-900"
                    >
                      Approve
                    </button>
                    <button
                      v-if="['active', 'pending'].includes(contract.status)"
                      @click="terminateContract(contract)"
                      class="text-red-600 hover:text-red-900"
                    >
                      Terminate
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Create/Edit Contract Modal -->
    <ContractModal
      :show="showCreateModal || showEditModal"
      :contract="selectedContract"
      :is-edit="showEditModal"
      @close="closeModal"
      @saved="handleContractSaved"
    />

    <!-- View Contract Modal -->
    <ContractViewModal
      :show="showViewModal"
      :contract="selectedContract"
      @close="showViewModal = false"
      @edit="editContract"
      @approve="approveContract"
      @terminate="terminateContract"
    />
    </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import {
  PlusIcon,
  ArrowPathIcon,
  DocumentTextIcon,
  CheckCircleIcon,
  ClockIcon,
  ExclamationTriangleIcon,
  MagnifyingGlassIcon
} from '@heroicons/vue/24/outline/index.js'
import ContractModal from '~/components/hrm/ContractModal.vue'
import ContractViewModal from '~/components/hrm/ContractViewModal.vue'
import { useContractStore } from '~/stores/hrm/contract'


definePageMeta({
  layout: 'hrm'
})

// Store
const contractStore = useContractStore()

// Reactive data
const loading = ref(false)
const contracts = ref<any[]>([])
const expiringContracts = ref<any[]>([])
const statistics = ref<any>({
  total_contracts: 0,
  active_contracts: 0,
  pending_contracts: 0
})
const searchQuery = ref('')
const statusFilter = ref('')
const typeFilter = ref('')

// Modal states
const showCreateModal = ref(false)
const showEditModal = ref(false)
const showViewModal = ref(false)


// Computed
const filteredContracts = computed(() => {
  let filtered = contracts.value

  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    filtered = filtered.filter(contract =>
      contract.contract_number.toLowerCase().includes(query) ||
      contract.employee_name.toLowerCase().includes(query) ||
      contract.position.toLowerCase().includes(query)
    )
  }

  if (statusFilter.value) {
    filtered = filtered.filter(contract => contract.status === statusFilter.value)
  }

  if (typeFilter.value) {
    filtered = filtered.filter(contract => contract.contract_type === typeFilter.value)
  }

  return filtered
})

// Methods
const loadContracts = async () => {
  try {
    loading.value = true
    const response = await contractStore.getContracts({
      search: searchQuery.value,
      status: statusFilter.value,
      contract_type: typeFilter.value
    })
    
    contracts.value = response.data || response.results || []
  } catch (error) {
    console.error('Error loading contracts:', error)
  } finally {
    loading.value = false
  }
}

const loadStatistics = async () => {
  try {
    statistics.value = await contractStore.getStatistics()
  } catch (error) {
    console.error('Error loading statistics:', error)
  }
}

const loadExpiringContracts = async () => {
  try {
    loading.value = true
    const response = await contractStore.getExpiringContracts()
    contracts.value = response.data || response.results || []
  } catch (error) {
    console.error('Error loading expiring contracts:', error)
  } finally {
    loading.value = false
  }
}

const loadActiveContracts = async () => {
  try {
    loading.value = true
    const response = await contractStore.getActiveContracts()
    contracts.value = response.data || response.results || []
  } catch (error) {
    console.error('Error loading active contracts:', error)
  } finally {
    loading.value = false
  }
}

const refreshData = () => {
  loadContracts()
  loadStatistics()
}

const viewContract = (contract) => {
  selectedContract.value = contract
  showViewModal.value = true
}

const editContract = (contract) => {
  selectedContract.value = contract
  showEditModal.value = true
}

const approveContract = async (contract) => {
  try {
    await contractStore.approveContract(contract.id)
    await refreshData()
  } catch (error) {
    console.error('Error approving contract:', error)
  }
}

const terminateContract = async (contract) => {
  try {
    await contractStore.terminateContract(contract.id)
    await refreshData()
  } catch (error) {
    console.error('Error terminating contract:', error)
  }
}

const closeModal = () => {
  showCreateModal.value = false
  showEditModal.value = false
  selectedContract.value = null
}

const handleContractSaved = () => {
  closeModal()
  refreshData()
}

// Utility functions
const formatDate = (date) => {
  if (!date) return 'N/A'
  return new Date(date).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric'
  })
}

const formatCurrency = (amount) => {
  return new Intl.NumberFormat('vi-VN').format(amount)
}

const formatStatus = (status) => {
  const statusMap = {
    draft: 'Draft',
    pending: 'Pending',
    active: 'Active',
    expired: 'Expired',
    terminated: 'Terminated',
    cancelled: 'Cancelled'
  }
  return statusMap[status] || status
}

const formatContractType = (type) => {
  const typeMap = {
    full_time: 'Full Time',
    part_time: 'Part Time',
    contractor: 'Contractor',
    intern: 'Intern',
    temporary: 'Temporary',
    freelance: 'Freelance'
  }
  return typeMap[type] || type
}

const getStatusClass = (status) => {
  const classes = {
    draft: 'bg-gray-100 text-gray-800',
    pending: 'bg-yellow-100 text-yellow-800',
    active: 'bg-green-100 text-green-800',
    expired: 'bg-red-100 text-red-800',
    terminated: 'bg-red-100 text-red-800',
    cancelled: 'bg-gray-100 text-gray-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

const getInitials = (name) => {
  if (!name) return '??'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2)
}

// Watchers
watch([searchQuery, statusFilter, typeFilter], () => {
  loadContracts()
}, { deep: true })

// Lifecycle
onMounted(() => {
  loadContracts()
  loadStatistics()
  const route = useRoute()
  const qEmp = route.query.employee as string | undefined
  if (qEmp) {
    // open create modal prefilled by query param (handled in ContractModal)
    selectedContract.value = null
    showEditModal.value = false
    showCreateModal.value = true
  }
})
</script>