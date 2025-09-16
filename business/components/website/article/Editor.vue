<template>
  <div class="flex flex-col justify-center pt-20 px-5">
    <BackButton class="mb-5" />
    
    <!-- Article Editor Form -->
    <div class="max-w-4xl mx-auto w-full">
      <form @submit.prevent="handleSubmit" class="space-y-6">
        
        <!-- Article Title -->
        <div>
          <label for="title" class="block text-sm font-medium text-gray-700 mb-2">
            Article Title *
          </label>
          <input
            id="title"
            v-model="form.title"
            type="text"
            placeholder="Enter article title..."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            required
          />
          <p v-if="errors.title" class="mt-1 text-sm text-red-600">{{ errors.title }}</p>
        </div>

        <!-- Article Summary/Excerpt -->
        <div>
          <label for="summary" class="block text-sm font-medium text-gray-700 mb-2">
            Summary
          </label>
          <textarea
            id="summary"
            v-model="form.summary"
            rows="3"
            placeholder="Brief summary of the article..."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          ></textarea>
        </div>

        <!-- Article Content -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Content *
          </label>
          <LongContentEditor 
            v-model="form.content"
            placeholder="Write your article content here..."
            class="min-h-[400px]"
          />
          <p v-if="errors.content" class="mt-1 text-sm text-red-600">{{ errors.content }}</p>
        </div>

        <!-- Tags -->
        <div>
          <label for="tags" class="block text-sm font-medium text-gray-700 mb-2">
            Tags
          </label>
          <TagEditor v-model="form.tags" placeholder="Add tags..." />
        </div>

        <!-- Article Status -->
        <div class="flex items-center space-x-4">
          <div>
            <label for="status" class="block text-sm font-medium text-gray-700 mb-2">
              Status
            </label>
            <select
              id="status"
              v-model="form.status"
              class="px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            >
              <option value="draft">Draft</option>
              <option value="published">Published</option>
            </select>
          </div>
          
          <!-- Featured Article -->
          <div class="flex items-center">
            <input
              id="featured"
              v-model="form.featured"
              type="checkbox"
              class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
            />
            <label for="featured" class="ml-2 block text-sm text-gray-700">
              Featured Article
            </label>
          </div>
        </div>

        <!-- Submit Buttons -->
        <div class="flex justify-end space-x-3 pt-4">
          <button
            type="button"
            @click="saveDraft"
            class="px-4 py-2 text-gray-700 bg-gray-200 rounded-md hover:bg-gray-300 focus:outline-none focus:ring-2 focus:ring-gray-500"
            :disabled="loading"
          >
            Save as Draft
          </button>
          <button
            type="submit"
            class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
            :disabled="loading"
            @click="console.log('Publish button clicked!')"
          >
            {{ loading ? 'Publishing...' : 'Publish Article' }}
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup>
import LongContentEditor from '~/components/LongContentEditor.vue'
import TagEditor from '~/components/TagEditor.vue'

const props = defineProps({
	defaultData: {
		type: Object,
		default: null
	}
});

// Reactive form data
const form = ref({
  title: '',
  summary: '',
  content: '',
  tags: [],
  status: 'draft',
  featured: false
});

// Form validation errors
const errors = ref({});

// Loading state
const loading = ref(false);

// Initialize form with default data if provided
onMounted(() => {
  if (props.defaultData) {
    Object.assign(form.value, props.defaultData);
  }
});

// Form validation
const validateForm = () => {
  errors.value = {};
  
  if (!form.value.title.trim()) {
    errors.value.title = 'Title is required';
  }
  
  if (!form.value.content.trim()) {
    errors.value.content = 'Content is required';
  }
  
  return Object.keys(errors.value).length === 0;
};

// Save as draft
const saveDraft = async () => {
  console.log('Save as draft triggered');
  form.value.status = 'draft';
  await handleSubmit();
};

// Handle form submission
const handleSubmit = async () => {
  console.log('Form submit triggered!', form.value);
  
  if (!validateForm()) {
    console.log('Form validation failed:', errors.value);
    return;
  }
  
  loading.value = true;
  console.log('Loading set to true, form is loading...');
  
  try {
    // Prepare article data according to backend API structure
    const articleData = {
      title: {
        origin: form.value.title,
        // You may need to add other languages if multilingual
      },
      description: form.value.summary ? {
        origin: form.value.summary
      } : null,
      content: {
        origin: form.value.content
      },
      keywords: form.value.tags.join(', '), // Convert array to string
      status: form.value.status === 'published' ? 1 : 0, // 0=DRAFT, 1=PUBLISHED
      // category_ids: [], // Add if you have categories
      // site_ids: [], // Add if you need to assign to specific sites
    };
    
    console.log('Article data to be submitted:', articleData);
    
    // Make actual API call to backend
    const response = await $fetch('/api/v1/websites/articles', {
      method: 'POST',
      body: articleData,
      headers: {
        'Content-Type': 'application/json',
        // Add authentication headers if needed
        // 'Authorization': `Bearer ${accessToken}`
      }
    });
    
    console.log('✅ Article saved successfully!', response);
    alert('Article saved successfully!');
    
    // Reset form after successful submission
    form.value = {
      title: '',
      summary: '',
      content: '',
      tags: [],
      status: 'draft',
      featured: false
    };
    
    // Optionally redirect to articles list
    // await navigateTo('/articles');
    
  } catch (error) {
    console.error('❌ Error saving article:', error);
    
    // Handle specific API errors
    if (error.response) {
      console.error('API Error Response:', error.response);
      alert(`API Error: ${error.response.status} - ${error.response.statusText}`);
    } else if (error.request) {
      console.error('Network Error:', error.request);
      alert('Network error. Please check your connection.');
    } else {
      alert('Failed to save article. Please try again.');
    }
  } finally {
    loading.value = false;
    console.log('Loading set to false, form is ready again');
  }
};

// Expose form data and methods for parent components
defineExpose({
  form,
  handleSubmit,
  saveDraft
});

</script>