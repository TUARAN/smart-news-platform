<template>
  <div class="space-y-8">
    <!-- 页面标题 -->
    <div class="text-center">
      <h1 class="text-4xl font-bold text-gray-900 mb-4">
        智能资讯平台
      </h1>
      <p class="text-xl text-gray-600 max-w-3xl mx-auto">
        汇聚全网热点，智能分析价值，深度讨论观点，追溯资讯真相
      </p>
    </div>

    <!-- 功能导航 -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
      <FeatureCard
        icon="🤖"
        title="AI智能分析"
        description="多维度价值评估，情感分析，关键词提取"
        @click="$router.push('/analysis')"
      />
      <FeatureCard
        icon="💬"
        title="深度讨论"
        description="分层讨论，专家认证，观点碰撞"
        @click="$router.push('/discussion')"
      />
      <FeatureCard
        icon="🔍"
        title="资讯追溯"
        description="传播路径，来源分析，版本历史"
        @click="$router.push('/traceability')"
      />
    </div>

    <!-- 热门资讯 -->
    <section class="space-y-6">
      <div class="flex items-center justify-between">
        <h2 class="text-2xl font-bold text-gray-900">热门资讯</h2>
        <button 
          @click="refreshNews"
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
          刷新
        </button>
      </div>

      <!-- 资讯列表 -->
      <div class="grid grid-cols-1 lg:grid-cols-2 xl:grid-cols-3 gap-6">
        <NewsCard
          v-for="news in newsList"
          :key="news.id"
          :news="news"
          @click="viewNews(news.id)"
        />
      </div>
    </section>

    <!-- 统计信息 -->
    <section class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-4">平台统计</h3>
      <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
        <StatCard
          title="今日资讯"
          :value="stats.todayNews"
          icon="📰"
        />
        <StatCard
          title="活跃讨论"
          :value="stats.activeDiscussions"
          icon="💬"
        />
        <StatCard
          title="专家参与"
          :value="stats.expertCount"
          icon="👨‍💼"
        />
        <StatCard
          title="可信度"
          :value="`${stats.credibility}%`"
          icon="✅"
        />
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useNewsStore } from '@/stores/news'
import FeatureCard from '@/components/cards/FeatureCard.vue'
import NewsCard from '@/components/cards/NewsCard.vue'
import StatCard from '@/components/cards/StatCard.vue'

const router = useRouter()
const newsStore = useNewsStore()

const loading = ref(false)
const newsList = ref([])
const stats = ref({
  todayNews: 0,
  activeDiscussions: 0,
  expertCount: 0,
  credibility: 0
})

const refreshNews = async () => {
  loading.value = true
  try {
    await newsStore.loadNews()
    newsList.value = newsStore.news.slice(0, 6)
  } finally {
    loading.value = false
  }
}

const viewNews = (id: string) => {
  router.push({ name: 'NewsDetail', params: { id } })
}

onMounted(async () => {
  await refreshNews()
  // 加载统计数据
  stats.value = {
    todayNews: 156,
    activeDiscussions: 23,
    expertCount: 8,
    credibility: 92
  }
})
</script>
