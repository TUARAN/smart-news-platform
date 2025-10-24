<template>
  <div 
    class="card hover:shadow-lg transition-all duration-300 cursor-pointer group"
    @click="$emit('click')"
  >
    <!-- 资讯头部 -->
    <div class="flex items-start justify-between mb-4">
      <div class="flex-1">
        <h3 class="text-lg font-semibold text-gray-900 group-hover:text-primary-600 transition-colors duration-200 line-clamp-2">
          {{ news.title }}
        </h3>
        <div class="flex items-center gap-2 mt-2">
          <span class="text-sm text-gray-500">{{ news.source }}</span>
          <span class="text-xs text-gray-400">•</span>
          <span class="text-sm text-gray-500">{{ formatTime(news.publishedAt) }}</span>
        </div>
      </div>
      <div class="flex items-center gap-2">
        <ValueScore :score="news.valueScore" />
        <CredibilityBadge :score="news.credibility" />
      </div>
    </div>

    <!-- 资讯内容 -->
    <p class="text-gray-600 text-sm line-clamp-3 mb-4">
      {{ news.content }}
    </p>

    <!-- 标签 -->
    <div class="flex flex-wrap gap-2 mb-4">
      <span 
        v-for="tag in news.tags" 
        :key="tag"
        class="px-2 py-1 bg-gray-100 text-gray-600 text-xs rounded-full"
      >
        {{ tag }}
      </span>
    </div>

    <!-- 统计信息 -->
    <div class="flex items-center justify-between text-sm text-gray-500">
      <div class="flex items-center gap-4">
        <span class="flex items-center gap-1">
          <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"></path>
          </svg>
          {{ news.discussionCount }}
        </span>
        <span class="flex items-center gap-1">
          <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
          </svg>
          {{ news.likeCount }}
        </span>
      </div>
      <div class="flex items-center gap-2">
        <button 
          @click.stop="analyzeNews"
          class="text-primary-600 hover:text-primary-700 text-xs font-medium"
        >
          AI分析
        </button>
        <button 
          @click.stop="viewDiscussion"
          class="text-primary-600 hover:text-primary-700 text-xs font-medium"
        >
          讨论
        </button>
        <button 
          @click.stop="viewTraceability"
          class="text-primary-600 hover:text-primary-700 text-xs font-medium"
        >
          追溯
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { formatDistanceToNow } from 'date-fns'
import { zhCN } from 'date-fns/locale'
import ValueScore from '@/components/common/ValueScore.vue'
import CredibilityBadge from '@/components/common/CredibilityBadge.vue'

interface News {
  id: string
  title: string
  content: string
  source: string
  publishedAt: string
  valueScore: number
  credibility: number
  tags: string[]
  discussionCount: number
  likeCount: number
}

defineProps<{
  news: News
}>()

defineEmits<{
  click: []
}>()

const formatTime = (date: string) => {
  return formatDistanceToNow(new Date(date), { 
    addSuffix: true, 
    locale: zhCN 
  })
}

const analyzeNews = () => {
  // 跳转到AI分析页面
  console.log('Analyze news')
}

const viewDiscussion = () => {
  // 跳转到讨论页面
  console.log('View discussion')
}

const viewTraceability = () => {
  // 跳转到追溯页面
  console.log('View traceability')
}
</script>

<style scoped>
.line-clamp-2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.line-clamp-3 {
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
</style>
