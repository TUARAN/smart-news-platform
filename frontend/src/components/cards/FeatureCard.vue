<template>
  <div 
    class="card hover:shadow-lg transition-all duration-300 cursor-pointer group"
    @click="$emit('click')"
  >
    <div class="text-center">
      <div class="text-4xl mb-4">{{ icon }}</div>
      <h3 class="text-xl font-semibold text-gray-900 mb-2 group-hover:text-primary-600 transition-colors duration-200">
        {{ title }}
      </h3>
      <p class="text-gray-600 text-sm">
        {{ description }}
      </p>
    </div>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  icon: string
  title: string
  description: string
}>()

defineEmits<{
  click: []
}>()
</script>
