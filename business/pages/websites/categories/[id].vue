<template>
  <div v-if="loading" class="flex justify-center py-8">
    <el-icon class="is-loading"><Loading /></el-icon>
  </div>
  
  <div v-else-if="error" class="p-6">
    <el-alert
      :title="error"
      type="error"
      show-icon
      :closable="false"
    />
  </div>
  
  <ClientOnly v-else>
    <WebsiteArticleCategoryEditor
      :category-id="categoryId"
      :default-data="categoryData"
    />
  </ClientOnly>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { Loading } from '@element-plus/icons-vue'
import { useOauthStore } from '@/stores/oauth'
import WebsiteArticleCategoryEditor from '@/components/websites/WebsiteArticleCategoryEditor.vue'

definePageMeta({
  layout: 'websites'
});

const route = useRoute()
const categoryId = ref<string>(Array.isArray(route.params.id) ? route.params.id[0] : (route.params.id as string))
const categoryData = ref({})
const loading = ref(true)
const error = ref('')

// Load category data
const loadCategory = async () => {
  try {
    loading.value = true
    error.value = ''
    
    const { $api } = useNuxtApp() as any
    const category = await $api(`/websites/categories/${categoryId.value}`) as any
    categoryData.value = {
      name: category.name || { origin: '' },
      slug: category.slug || '',
      description: category.description || ''
    }
  } catch (err: any) {
    console.error('Error loading category:', err)
    
    // Handle different error types
    if (err.status === 401) {
      error.value = 'Authentication required. Please log in again.'
    } else if (err.status === 403) {
      error.value = 'You do not have permission to view this category.'
    } else if (err.status === 404) {
      error.value = 'Category not found. It may have been deleted.'
    } else if (err.status >= 500) {
      error.value = 'Server error. Please try again later.'
    } else {
      error.value = 'Failed to load category data. Please check your connection and try again.'
    }
    
    ElMessage.error(error.value)
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadCategory()
})
</script>