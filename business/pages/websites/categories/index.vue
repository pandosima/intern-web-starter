<template>
  <div class="p-6">
    <!-- Stats -->
    <CategoryStats />
    
    <div class="flex justify-between items-center mb-6">
      <h1 class="text-2xl font-bold text-gray-900">Article Categories</h1>
      <div class="flex space-x-3">
        <el-input
          v-model="searchQuery"
          placeholder="Search categories..."
          style="width: 300px"
          clearable
          @input="handleSearch"
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
        </el-input>
        <NuxtLink to="/websites/categories/new">
          <el-button type="primary">
            <el-icon><Plus /></el-icon>
            Add Category
          </el-button>
        </NuxtLink>
      </div>
    </div>

    <!-- Loading state -->
    <div v-if="loading" class="flex justify-center py-8">
      <el-icon class="is-loading"><Loading /></el-icon>
    </div>

    <!-- Error state -->
    <el-alert
      v-if="error"
      :title="error"
      type="error"
      show-icon
      :closable="false"
      class="mb-4"
    />

    <!-- Categories table -->
    <el-table
      v-if="!loading && categories.length > 0"
      :data="categories"
      stripe
      style="width: 100%"
    >
      <el-table-column prop="name" label="Name" min-width="200">
        <template #default="{ row }">
          <div class="flex items-center">
            <span class="font-medium">{{ getCategoryName(row) }}</span>
          </div>
        </template>
      </el-table-column>
      
      <el-table-column prop="slug" label="Slug" min-width="150">
        <template #default="{ row }">
          <el-tag type="info" size="small">{{ row.slug || 'N/A' }}</el-tag>
        </template>
      </el-table-column>
      
      <el-table-column prop="description" label="Description" min-width="250">
        <template #default="{ row }">
          <span class="text-gray-600">{{ row.description || 'No description' }}</span>
        </template>
      </el-table-column>
      
      <el-table-column prop="created_at" label="Created" min-width="120">
        <template #default="{ row }">
          <span class="text-sm text-gray-500">
            {{ formatDate(row.created_at) }}
          </span>
        </template>
      </el-table-column>
      
      <el-table-column label="Actions" width="150" fixed="right">
        <template #default="{ row }">
          <div class="flex space-x-2">
            <el-button
              size="small"
              @click="navigateTo(`/websites/categories/${row.id}`)"
            >
              Edit
            </el-button>
            <el-button
              size="small"
              type="danger"
              @click="deleteCategory(row.id)"
            >
              Delete
            </el-button>
          </div>
        </template>
      </el-table-column>
    </el-table>

    <!-- Empty state -->
    <div v-if="!loading && categories.length === 0" class="text-center py-16">
      <div class="max-w-md mx-auto">
        <el-icon size="80" class="text-gray-300 mb-6"><FolderOpened /></el-icon>
        <h3 class="text-2xl font-semibold text-gray-900 mb-3">No categories yet</h3>
        <p class="text-gray-500 mb-8 text-lg">
          Categories help organize your articles and content. Create your first category to get started.
        </p>
        <div class="space-y-4">
          <NuxtLink to="/websites/categories/new">
            <el-button 
              type="primary" 
              size="large"
              class="px-8 py-3"
            >
              <el-icon class="mr-2"><Plus /></el-icon>
              Create Your First Category
            </el-button>
          </NuxtLink>
          <div class="text-sm text-gray-400">
            <p>Categories help you:</p>
            <ul class="mt-2 space-y-1 text-left max-w-xs mx-auto">
              <li>• Organize articles by topic</li>
              <li>• Improve content discoverability</li>
              <li>• Create better user experience</li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, Loading, FolderOpened, Search } from '@element-plus/icons-vue'
import categoriesService from '@/services/websites/categories'

definePageMeta({
  layout: "websites"
});

const categories = ref([])
const loading = ref(false)
const error = ref('')
const searchQuery = ref('')
const searchTimeout = ref(null)

// Fetch categories
const fetchCategories = async (search = '') => {
  loading.value = true
  error.value = ''
  
  try {
    const params = search ? { search } : {}
    const response = await categoriesService.getAll(params)
    categories.value = (response && response.results) ? response.results : (response || [])
  } catch (err) {
    console.error('Error fetching categories:', err)
    
    // Handle different error types
    if (err.status === 401) {
      error.value = 'Authentication required. Please log in again.'
    } else if (err.status === 403) {
      error.value = 'You do not have permission to view categories.'
    } else if (err.status >= 500) {
      error.value = 'Server error. Please try again later.'
    } else {
      error.value = 'Failed to load categories. Please check your connection and try again.'
    }
    
    categories.value = []
  } finally {
    loading.value = false
  }
}

// Handle search with debounce
const handleSearch = () => {
  if (searchTimeout.value) {
    clearTimeout(searchTimeout.value)
  }
  
  searchTimeout.value = setTimeout(() => {
    fetchCategories(searchQuery.value)
  }, 500)
}

// Delete category
const deleteCategory = async (id) => {
  try {
    await ElMessageBox.confirm(
      'Are you sure you want to delete this category?',
      'Confirm Delete',
      {
        confirmButtonText: 'Delete',
        cancelButtonText: 'Cancel',
        type: 'warning',
      }
    )
    
    const { $api } = useNuxtApp()
    await $api(`/websites/categories/${id}`, { method: 'DELETE' })
    
    ElMessage.success('Category deleted successfully')
    await fetchCategories()
  } catch (err) {
    if (err !== 'cancel') {
      ElMessage.error('Failed to delete category')
      console.error('Error deleting category:', err)
    }
  }
}

// Get category name from nested structure
const getCategoryName = (category) => {
  if (category.name && typeof category.name === 'object') {
    return category.name.origin || 'N/A'
  }
  return category.name || 'N/A'
}

// Format date
const formatDate = (dateString) => {
  if (!dateString) return 'N/A'
  return new Date(dateString).toLocaleDateString()
}

onMounted(() => {
  fetchCategories()
})
</script>
