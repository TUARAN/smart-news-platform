<template>
  <div class="card">
    <div class="flex items-center justify-between mb-6">
      <h3 class="text-xl font-semibold text-gray-900">AI智能分析</h3>
      <button 
        @click="refreshAnalysis"
        class="btn-secondary flex items-center gap-2"
        :disabled="loading"
      >
        <svg v-if="loading" class="animate-spin h-4 w-4" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        <svg v-else class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"></path>
        </svg>
        重新分析
      </button>
    </div>

    <!-- 综合评分 -->
    <div class="mb-8">
      <div class="flex items-center justify-center mb-4">
        <div class="relative">
          <div class="w-24 h-24 rounded-full border-8 border-gray-200 flex items-center justify-center">
            <div 
              class="w-20 h-20 rounded-full flex items-center justify-center text-2xl font-bold"
              :class="getScoreClass(analysis.overallScore)"
            >
              {{ analysis.overallScore }}
            </div>
          </div>
          <div class="absolute -bottom-2 left-1/2 transform -translate-x-1/2 text-sm text-gray-600">
            综合评分
          </div>
        </div>
      </div>
    </div>

    <!-- 详细指标 -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
      <MetricCard
        title="时效性"
        :value="analysis.timeliness"
        icon="⏰"
        description="资讯的时效性评分"
      />
      <MetricCard
        title="权威性"
        :value="analysis.authority"
        icon="🏛️"
        description="来源的权威性评分"
      />
      <MetricCard
        title="社会价值"
        :value="analysis.socialValue"
        icon="🌟"
        description="对社会的影响价值"
      />
      <MetricCard
        title="讨论热度"
        :value="analysis.discussion"
        icon="🔥"
        description="讨论参与度评分"
      />
    </div>

    <!-- 情感分析 -->
    <div class="mb-8">
      <h4 class="text-lg font-semibold text-gray-900 mb-4">情感分析</h4>
      <div class="flex items-center gap-4">
        <div class="flex-1">
          <div class="flex items-center justify-between mb-2">
            <span class="text-sm text-gray-600">情感倾向</span>
            <span class="text-sm font-medium" :class="getSentimentClass(analysis.sentiment)">
              {{ getSentimentText(analysis.sentiment) }}
            </span>
          </div>
          <div class="w-full bg-gray-200 rounded-full h-2">
            <div 
              class="h-2 rounded-full transition-all duration-500"
              :class="getSentimentBarClass(analysis.sentiment)"
              :style="{ width: `${Math.abs(analysis.sentimentScore)}%` }"
            ></div>
          </div>
        </div>
        <div class="text-2xl">
          {{ getSentimentIcon(analysis.sentiment) }}
        </div>
      </div>
    </div>

    <!-- 关键词 -->
    <div class="mb-8">
      <h4 class="text-lg font-semibold text-gray-900 mb-4">关键词提取</h4>
      <div class="flex flex-wrap gap-2">
        <span 
          v-for="(keyword, index) in analysis.keywords" 
          :key="index"
          class="px-3 py-1 bg-primary-100 text-primary-800 text-sm rounded-full"
          :style="{ fontSize: `${getKeywordSize(keyword.weight)}px` }"
        >
          {{ keyword.word }}
        </span>
      </div>
    </div>

    <!-- 可信度指标 -->
    <div>
      <h4 class="text-lg font-semibold text-gray-900 mb-4">可信度指标</h4>
      <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
        <IndicatorCard
          :active="analysis.hasSource"
          icon="📰"
          title="有来源"
        />
        <IndicatorCard
          :active="analysis.hasNumbers"
          icon="🔢"
          title="有数据"
        />
        <IndicatorCard
          :active="analysis.hasQuotes"
          icon="💬"
          title="有引用"
        />
        <IndicatorCard
          :active="analysis.hasLinks"
          icon="🔗"
          title="有链接"
        />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import MetricCard from '@/components/analysis/MetricCard.vue'
import IndicatorCard from '@/components/analysis/IndicatorCard.vue'

interface Analysis {
  overallScore: number
  timeliness: number
  authority: number
  socialValue: number
  discussion: number
  sentiment: 'positive' | 'negative' | 'neutral'
  sentimentScore: number
  keywords: Array<{ word: string; weight: number }>
  hasSource: boolean
  hasNumbers: boolean
  hasQuotes: boolean
  hasLinks: boolean
}

const loading = ref(false)
const analysis = ref<Analysis>({
  overallScore: 0,
  timeliness: 0,
  authority: 0,
  socialValue: 0,
  discussion: 0,
  sentiment: 'neutral',
  sentimentScore: 0,
  keywords: [],
  hasSource: false,
  hasNumbers: false,
  hasQuotes: false,
  hasLinks: false
})

const refreshAnalysis = async () => {
  loading.value = true
  try {
    // 模拟API调用
    await new Promise(resolve => setTimeout(resolve, 1000))
    
    // 模拟分析结果
    analysis.value = {
      overallScore: Math.floor(Math.random() * 40) + 60,
      timeliness: Math.floor(Math.random() * 30) + 70,
      authority: Math.floor(Math.random() * 25) + 75,
      socialValue: Math.floor(Math.random() * 35) + 65,
      discussion: Math.floor(Math.random() * 40) + 60,
      sentiment: ['positive', 'negative', 'neutral'][Math.floor(Math.random() * 3)] as any,
      sentimentScore: Math.floor(Math.random() * 100),
      keywords: [
        { word: '科技', weight: 0.9 },
        { word: '创新', weight: 0.8 },
        { word: '发展', weight: 0.7 },
        { word: '未来', weight: 0.6 },
        { word: '技术', weight: 0.5 }
      ],
      hasSource: Math.random() > 0.3,
      hasNumbers: Math.random() > 0.4,
      hasQuotes: Math.random() > 0.5,
      hasLinks: Math.random() > 0.6
    }
  } finally {
    loading.value = false
  }
}

const getScoreClass = (score: number) => {
  if (score >= 80) return 'bg-green-500 text-white'
  if (score >= 60) return 'bg-yellow-500 text-white'
  return 'bg-red-500 text-white'
}

const getSentimentClass = (sentiment: string) => {
  const classes = {
    positive: 'text-green-600',
    negative: 'text-red-600',
    neutral: 'text-gray-600'
  }
  return classes[sentiment] || 'text-gray-600'
}

const getSentimentText = (sentiment: string) => {
  const texts = {
    positive: '积极',
    negative: '消极',
    neutral: '中性'
  }
  return texts[sentiment] || '中性'
}

const getSentimentIcon = (sentiment: string) => {
  const icons = {
    positive: '😊',
    negative: '😞',
    neutral: '😐'
  }
  return icons[sentiment] || '😐'
}

const getSentimentBarClass = (sentiment: string) => {
  const classes = {
    positive: 'bg-green-500',
    negative: 'bg-red-500',
    neutral: 'bg-gray-500'
  }
  return classes[sentiment] || 'bg-gray-500'
}

const getKeywordSize = (weight: number) => {
  return Math.max(12, Math.min(18, 12 + weight * 6))
}

onMounted(() => {
  refreshAnalysis()
})
</script>
