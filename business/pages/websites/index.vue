<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900 mb-2">Website Management</h1>
      <p class="text-gray-600">Manage your websites, categories, and content</p>
    </div>

    <!-- Stats Overview -->
    <CategoryStats />

    <!-- Quick Actions -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
      <div class="bg-white p-6 rounded-lg shadow hover:shadow-md transition-shadow">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-blue-100 text-blue-600">
            <el-icon size="24"><FolderOpened /></el-icon>
          </div>
          <div class="ml-4">
            <h3 class="text-lg font-semibold text-gray-900">Categories</h3>
            <p class="text-sm text-gray-600">Manage article categories</p>
          </div>
        </div>
        <div class="mt-4">
          <el-button type="primary" @click="navigateTo('/websites/categories')">
            View Categories
          </el-button>
        </div>
      </div>

      <div class="bg-white p-6 rounded-lg shadow hover:shadow-md transition-shadow">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-green-100 text-green-600">
            <el-icon size="24"><Document /></el-icon>
          </div>
          <div class="ml-4">
            <h3 class="text-lg font-semibold text-gray-900">Articles</h3>
            <p class="text-sm text-gray-600">Manage articles and content</p>
          </div>
        </div>
        <div class="mt-4">
          <el-button type="primary" disabled>
            Coming Soon
          </el-button>
        </div>
      </div>

      <div class="bg-white p-6 rounded-lg shadow hover:shadow-md transition-shadow">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-purple-100 text-purple-600">
            <el-icon size="24"><Monitor /></el-icon>
          </div>
          <div class="ml-4">
            <h3 class="text-lg font-semibold text-gray-900">Sites</h3>
            <p class="text-sm text-gray-600">Manage websites and domains</p>
          </div>
        </div>
        <div class="mt-4">
          <el-button type="primary" disabled>
            Coming Soon
          </el-button>
        </div>
      </div>
    </div>

    <!-- Recent Categories -->
    <div class="bg-white rounded-lg shadow">
      <div class="p-6 border-b border-gray-200">
        <div class="flex items-center justify-between">
          <h2 class="text-xl font-semibold text-gray-900">Recent Categories</h2>
          <el-button 
            type="primary" 
            size="small"
            @click="navigateTo('/websites/categories')"
          >
            View All
          </el-button>
        </div>
      </div>
      
      <div v-if="loading" class="p-6 text-center">
        <el-icon class="is-loading"><Loading /></el-icon>
        <p class="mt-2 text-gray-500">Loading categories...</p>
      </div>
      
      <div v-else-if="error" class="p-6">
        <el-alert
          :title="error"
          type="error"
          show-icon
          :closable="false"
        />
      </div>
      
      <div v-else-if="recentCategories.length === 0" class="p-6 text-center">
        <el-icon size="48" class="text-gray-400 mb-4"><FolderOpened /></el-icon>
        <h3 class="text-lg font-medium text-gray-900 mb-2">No categories yet</h3>
        <p class="text-gray-500 mb-4">Create your first category to get started</p>
        <el-button type="primary" @click="navigateTo('/websites/categories/new')">
          Create Category
        </el-button>
      </div>
      
      <div v-else class="divide-y divide-gray-200">
        <div 
          v-for="category in recentCategories" 
          :key="category.id"
          class="p-6 hover:bg-gray-50 transition-colors"
        >
          <div class="flex items-center justify-between">
            <div class="flex-1">
              <h3 class="text-lg font-medium text-gray-900">
                {{ getCategoryName(category) }}
              </h3>
              <p class="text-sm text-gray-500 mt-1">
                {{ category.description || 'No description' }}
              </p>
              <div class="flex items-center mt-2 space-x-4">
                <span class="text-xs text-gray-400">
                  Created {{ formatDate(category.created_at) }}
                </span>
                <el-tag v-if="category.slug" type="info" size="small">
                  {{ category.slug }}
                </el-tag>
              </div>
            </div>
            <div class="flex space-x-2">
              <el-button 
                size="small"
                @click="navigateTo(`/websites/categories/${category.id}`)"
              >
                Edit
              </el-button>
            </div>
          </div>
        </div>
      </div>
    </div>
    </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { FolderOpened, Document, Monitor, Loading } from '@element-plus/icons-vue'
import { useOauthStore } from '@/stores/oauth'

definePageMeta({
    layout: 'websites'
})

const recentCategories = ref<any[]>([])
const loading = ref(false)
const error = ref('')

// Fetch recent categories
const fetchRecentCategories = async () => {
  loading.value = true
  error.value = ''
  
  try {
    const response = await $fetch('/api/v1/websites/categories', { 
      params: {
        limit: 5,
        ordering: '-created_at'
      },
      headers: {
        'Authorization': `Bearer ${useOauthStore().tokenInfo.access_token}`
      }
    }) as any
    recentCategories.value = response.results || response || []
  } catch (err) {
    error.value = 'Failed to load recent categories'
    console.error('Error fetching recent categories:', err)
  } finally {
    loading.value = false
  }
}

// Get category name from nested structure
const getCategoryName = (category: any) => {
  if (category.name && typeof category.name === 'object') {
    return category.name.origin || 'N/A'
  }
  return category.name || 'N/A'
}

// Format date
const formatDate = (dateString: any) => {
  if (!dateString) return 'N/A'
  return new Date(dateString).toLocaleDateString()
}

onMounted(() => {
  fetchRecentCategories()
})
</script>