<template>
  <div class="p-6">
    <div class="flex items-center mb-6">
      <BackButton />
      <h1 class="text-2xl font-bold text-gray-900 ml-4">
        {{ isEdit ? 'Edit' : 'Create' }} Article Category
      </h1>
    </div>

    <div class="max-w-2xl">
      <el-form
        ref="formRef"
        :model="formData"
        :rules="rules"
        label-width="120px"
        @submit.prevent="submitForm"
      >
        <el-form-item label="Name" prop="name" required>
          <el-input
            :model-value="formData.name"
            @update:model-value="(val) => formData.name = val"
            placeholder="Enter category name"
            maxlength="255"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="Slug" prop="slug">
          <el-input
            v-model="formData.slug"
            placeholder="Auto-generated from name"
            maxlength="255"
            show-word-limit
          >
            <template #append>
              <el-button @click="generateSlug">Generate</el-button>
            </template>
          </el-input>
        </el-form-item>

        <el-form-item label="Description" prop="description">
          <el-input
            v-model="formData.description"
            type="textarea"
            :rows="4"
            placeholder="Enter category description"
            maxlength="1000"
            show-word-limit
          />
        </el-form-item>

        <el-form-item>
          <div class="flex space-x-4">
            <el-button
              type="primary"
              :loading="loading"
              @click="submitForm"
            >
              {{ isEdit ? 'Update' : 'Create' }} Category
            </el-button>
            <el-button @click="navigateTo('/websites/categories')">
              Cancel
            </el-button>
          </div>
        </el-form-item>
      </el-form>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, watch } from 'vue'
import { ElMessage } from 'element-plus'
import BackButton from '@/components/BackButton.vue'
import { useOauthStore } from '@/stores/oauth'

interface Props {
  defaultData?: {
    name?: { origin: string }
    slug?: string
    description?: string
  }
  categoryId?: string
}

const props = withDefaults(defineProps<Props>(), {
  defaultData: () => ({
    name: { origin: '' },
    slug: '',
    description: ''
  }),
  categoryId: ''
})

const formRef = ref<any>(null)
const loading = ref(false)
const isEdit = ref(!!props.categoryId)

const formData = reactive({
  name: typeof props.defaultData?.name === 'string' 
    ? props.defaultData.name 
    : (props.defaultData?.name as any)?.origin || '',
  slug: props.defaultData?.slug || '',
  description: props.defaultData?.description || ''
})

const rules = {
  name: [
    { required: true, message: 'Please enter category name', trigger: 'blur' },
    { min: 2, max: 255, message: 'Name must be between 2 and 255 characters', trigger: 'blur' }
  ],
  slug: [
    { max: 255, message: 'Slug must not exceed 255 characters', trigger: 'blur' },
    { pattern: /^[a-z0-9-]*$/, message: 'Slug can only contain lowercase letters, numbers, and hyphens', trigger: 'blur' }
  ],
  description: [
    { max: 1000, message: 'Description must not exceed 1000 characters', trigger: 'blur' }
  ]
}

// Generate slug from name
const generateSlug = () => {
  if (formData.name) {
    const nameStr = typeof formData.name === 'string' ? formData.name : (formData.name as any)?.origin || ''
    formData.slug = nameStr
      .toLowerCase()
      .replace(/[^a-z0-9\s-]/g, '')
      .replace(/\s+/g, '-')
      .replace(/-+/g, '-')
      .trim('-')
  }
}

// Auto-generate slug when name changes
watch(() => formData.name, (newName) => {
  if (newName && !formData.slug) {
    generateSlug()
  }
})

// Submit form
const submitForm = async () => {
  if (!formRef.value) return
  
  try {
    const valid = await formRef.value.validate()
    if (!valid) return

    loading.value = true

    const payload = {
      name: {
        origin: formData.name
      },
      slug: formData.slug || null,
      description: formData.description || null
    }

    const { $api } = useNuxtApp() as any

    if (isEdit.value && props.categoryId) {
      await $api(`/websites/categories/${props.categoryId}`, { method: 'PUT', body: payload })
      ElMessage.success('Category updated successfully')
    } else {
      await $api('/websites/categories', { method: 'POST', body: payload })
      ElMessage.success('Category created successfully')
    }

    navigateTo('/websites/categories')
  } catch (err: any) {
    console.error('Error submitting form:', err)
    
    // Handle different error types
    let errorMessage = isEdit.value ? 'Failed to update category' : 'Failed to create category'
    
    if (err.status === 401) {
      errorMessage = 'Authentication required. Please log in again.'
    } else if (err.status === 403) {
      errorMessage = 'You do not have permission to perform this action.'
    } else if (err.status === 400) {
      errorMessage = 'Invalid data. Please check your input and try again.'
    } else if (err.status === 409) {
      errorMessage = 'A category with this name or slug already exists.'
    } else if (err.status >= 500) {
      errorMessage = 'Server error. Please try again later.'
    } else if (err.data && err.data.detail) {
      errorMessage = err.data.detail
    }
    
    ElMessage.error(errorMessage)
  } finally {
    loading.value = false
  }
}
</script>
