import { defineStore } from 'pinia'

export const useContractStore = defineStore('contract', {
  state: () => ({
    contracts: [],
    currentContract: null,
    loading: false,
    error: null,
    pagination: null,
    statistics: {}
  }),

  getters: {
    activeContracts: (state) => state.contracts.filter(contract => contract.status === 'active'),
    pendingContracts: (state) => state.contracts.filter(contract => contract.status === 'pending'),
    expiringContracts: (state) => state.contracts.filter(contract => {
      if (!contract.end_date) return false
      const endDate = new Date(contract.end_date)
      const today = new Date()
      const diffTime = endDate - today
      const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24))
      return diffDays <= 30 && diffDays >= 0
    })
  },

  actions: {
    async getContracts(params = {}) {
      this.loading = true
      this.error = null
      
      try {
        const { $api } = useNuxtApp()
        const queryParams = {}
        
        if (params.page) queryParams.page = params.page
        if (params.search) queryParams.search = params.search
        if (params.status) queryParams.status = params.status
        if (params.contract_type) queryParams.contract_type = params.contract_type
        if (params.employee) queryParams.employee = params.employee
        if (params.department) queryParams.department = params.department
        if (params.start_date) queryParams.start_date = params.start_date
        if (params.end_date) queryParams.end_date = params.end_date
        
        const response = await $api('/hr/contracts', { params: queryParams })
        
        this.contracts = response.results || response.data || []
        this.pagination = response.pagination || {
          current_page: 1,
          total_pages: 1,
          total: this.contracts.length,
          has_next: false,
          has_prev: false
        }
        
        return response
      } catch (error) {
        this.error = error.message || 'Failed to fetch contracts'
        console.error('Error fetching contracts:', error)
        throw error
      } finally {
        this.loading = false
      }
    },

    async getContract(id) {
      this.loading = true
      this.error = null
      
      try {
        const { $api } = useNuxtApp()
        const response = await $api(`/hr/contracts/${id}`)
        this.currentContract = response
        return response
      } catch (error) {
        this.error = error.message || 'Failed to fetch contract'
        console.error('Error fetching contract:', error)
        throw error
      } finally {
        this.loading = false
      }
    },

    async createContract(contractData) {
      this.loading = true
      this.error = null
      
      try {
        const { $api } = useNuxtApp()
        const response = await $api('/hr/contracts', {
          method: 'POST',
          body: contractData
        })
        
        this.contracts.unshift(response)
        return response
      } catch (error) {
        this.error = error.message || 'Failed to create contract'
        console.error('Error creating contract:', error)
        throw error
      } finally {
        this.loading = false
      }
    },

    async updateContract(id, contractData) {
      this.loading = true
      this.error = null
      
      try {
        const { $api } = useNuxtApp()
        const response = await $api(`/hr/contracts/${id}`, {
          method: 'PUT',
          body: contractData
        })
        
        const index = this.contracts.findIndex(contract => contract.id === id)
        if (index !== -1) {
          this.contracts[index] = response
        }
        
        if (this.currentContract && this.currentContract.id === id) {
          this.currentContract = response
        }
        
        return response
      } catch (error) {
        this.error = error.message || 'Failed to update contract'
        console.error('Error updating contract:', error)
        throw error
      } finally {
        this.loading = false
      }
    },

    async deleteContract(id) {
      this.loading = true
      this.error = null
      
      try {
        const { $api } = useNuxtApp()
        await $api(`/hr/contracts/${id}`, {
          method: 'DELETE'
        })
        
        this.contracts = this.contracts.filter(contract => contract.id !== id)
        
        if (this.currentContract && this.currentContract.id === id) {
          this.currentContract = null
        }
        
        return true
      } catch (error) {
        this.error = error.message || 'Failed to delete contract'
        console.error('Error deleting contract:', error)
        throw error
      } finally {
        this.loading = false
      }
    },

    async approveContract(id) {
      this.loading = true
      this.error = null
      
      try {
        const { $api } = useNuxtApp()
        const response = await $api(`/hr/contracts/${id}/approve`, {
          method: 'POST'
        })
        
        const index = this.contracts.findIndex(contract => contract.id === id)
        if (index !== -1) {
          this.contracts[index] = response
        }
        
        if (this.currentContract && this.currentContract.id === id) {
          this.currentContract = response
        }
        
        return response
      } catch (error) {
        this.error = error.message || 'Failed to approve contract'
        console.error('Error approving contract:', error)
        throw error
      } finally {
        this.loading = false
      }
    },

    async terminateContract(id) {
      this.loading = true
      this.error = null
      
      try {
        const { $api } = useNuxtApp()
        const response = await $api(`/hr/contracts/${id}/terminate`, {
          method: 'POST'
        })
        
        const index = this.contracts.findIndex(contract => contract.id === id)
        if (index !== -1) {
          this.contracts[index] = response
        }
        
        if (this.currentContract && this.currentContract.id === id) {
          this.currentContract = response
        }
        
        return response
      } catch (error) {
        this.error = error.message || 'Failed to terminate contract'
        console.error('Error terminating contract:', error)
        throw error
      } finally {
        this.loading = false
      }
    },

    async getActiveContracts() {
      try {
        const { $api } = useNuxtApp()
        const response = await $api('/hr/contracts/active')
        return response
      } catch (error) {
        this.error = error.message || 'Failed to fetch active contracts'
        console.error('Error fetching active contracts:', error)
        throw error
      }
    },

    async getExpiringContracts(days = 30) {
      try {
        const { $api } = useNuxtApp()
        const response = await $api('/hr/contracts/expiring', { params: { days } })
        return response
      } catch (error) {
        this.error = error.message || 'Failed to fetch expiring contracts'
        console.error('Error fetching expiring contracts:', error)
        throw error
      }
    },

    async getStatistics() {
      try {
        const { $api } = useNuxtApp()
        const response = await $api('/hr/contracts/statistics')
        this.statistics = response
        return response
      } catch (error) {
        this.error = error.message || 'Failed to fetch statistics'
        console.error('Error fetching statistics:', error)
        throw error
      }
    },

    clearError() {
      this.error = null
    },

    setCurrentContract(contract) {
      this.currentContract = contract
    }
  }
})


