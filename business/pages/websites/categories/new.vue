<template>
  <ClientOnly>
    <WebsiteArticleCategoryEditor
      :defaultData="{
        name: {origin: ''},
        slug: '',
        description: ''
      }"
    />
  </ClientOnly>
</template>

<script setup lang="ts">
import WebsiteArticleCategoryEditor from '@/components/websites/WebsiteArticleCategoryEditor.vue'

definePageMeta({
  layout: 'websites'
})
</script>
