<template>
  <div class="text-center">
    <div class="text-2xl mb-1">{{ icon }}</div>
    <div class="text-2xl font-bold text-gray-900 mb-1">{{ value }}</div>
    <div class="text-sm text-gray-600">{{ title }}</div>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  title: string
  value: string | number
  icon: string
}>()
</script>
