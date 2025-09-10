<template>
  <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-6">
    <div class="bg-white p-6 rounded-lg shadow">
      <div class="flex items-center">
        <div class="p-3 rounded-full bg-blue-100 text-blue-600">
          <el-icon size="24"><FolderOpened /></el-icon>
        </div>
        <div class="ml-4">
          <p class="text-sm font-medium text-gray-600">Total Categories</p>
          <p class="text-2xl font-semibold text-gray-900">{{ stats.total }}</p>
        </div>
      </div>
    </div>

    <div class="bg-white p-6 rounded-lg shadow">
      <div class="flex items-center">
        <div class="p-3 rounded-full bg-green-100 text-green-600">
          <el-icon size="24"><Document /></el-icon>
        </div>
        <div class="ml-4">
          <p class="text-sm font-medium text-gray-600">With Articles</p>
          <p class="text-2xl font-semibold text-gray-900">{{ stats.withArticles }}</p>
        </div>
      </div>
    </div>

    <div class="bg-white p-6 rounded-lg shadow">
      <div class="flex items-center">
        <div class="p-3 rounded-full bg-yellow-100 text-yellow-600">
          <el-icon size="24"><Clock /></el-icon>
        </div>
        <div class="ml-4">
          <p class="text-sm font-medium text-gray-600">Recently Created</p>
          <p class="text-2xl font-semibold text-gray-900">{{ stats.recent }}</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { FolderOpened, Document, Clock } from '@element-plus/icons-vue'
import { useOauthStore } from '@/stores/oauth'

interface Stats {
  total: number
  withArticles: number
  recent: number
}

const stats = ref<Stats>({
  total: 0,
  withArticles: 0,
  recent: 0
})

const fetchStats = async () => {
  try {
    const { $api } = useNuxtApp() as any
    const response = await $api('/websites/categories') as any
    const categories = response.results || response || []
    
    const now = new Date()
    const sevenDaysAgo = new Date(now.getTime() - 7 * 24 * 60 * 60 * 1000)
    
    stats.value = {
      total: categories.length,
      withArticles: categories.filter((cat: any) => 
        cat.articles && cat.articles.length > 0
      ).length,
      recent: categories.filter((cat: any) => 
        cat.created_at && new Date(cat.created_at) > sevenDaysAgo
      ).length
    }
  } catch (err) {
    console.error('Error fetching category stats:', err)
    // Set default values when there's an error
    stats.value = {
      total: 0,
      withArticles: 0,
      recent: 0
    }
  }
}

onMounted(() => {
  fetchStats()
})
</script>
