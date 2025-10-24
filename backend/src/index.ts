import express from 'express'
import cors from 'cors'
import helmet from 'helmet'
import compression from 'compression'
import morgan from 'morgan'
import { createServer } from 'http'
import { Server } from 'socket.io'
import dotenv from 'dotenv'

// 导入路由
import newsRoutes from './routes/news.js'
import analysisRoutes from './routes/analysis.js'
import discussionRoutes from './routes/discussion.js'
import traceabilityRoutes from './routes/traceability.js'
import userRoutes from './routes/user.js'

// 导入服务
import { NewsService } from './services/NewsService.js'
import { AnalysisService } from './services/AnalysisService.js'
import { DiscussionService } from './services/DiscussionService.js'
import { TraceabilityService } from './services/TraceabilityService.js'
import { DatabaseService } from './services/DatabaseService.js'
import { RedisService } from './services/RedisService.js'

// 导入中间件
import { errorHandler } from './middleware/errorHandler.js'
import { rateLimiter } from './middleware/rateLimiter.js'
import { authMiddleware } from './middleware/auth.js'

dotenv.config()

const app = express()
const server = createServer(app)
const io = new Server(server, {
  cors: {
    origin: process.env.FRONTEND_URL || "http://localhost:3000",
    methods: ["GET", "POST"]
  }
})

const PORT = process.env.PORT || 8080

// 中间件
app.use(helmet())
app.use(compression())
app.use(morgan('combined'))
app.use(cors({
  origin: process.env.FRONTEND_URL || "http://localhost:3000",
  credentials: true
}))
app.use(express.json({ limit: '10mb' }))
app.use(express.urlencoded({ extended: true }))
app.use(rateLimiter)

// 初始化服务
const databaseService = new DatabaseService()
const redisService = new RedisService()
const newsService = new NewsService(databaseService, redisService)
const analysisService = new AnalysisService()
const discussionService = new DiscussionService(databaseService, io)
const traceabilityService = new TraceabilityService(databaseService)

// 路由
app.use('/api/news', newsRoutes(newsService))
app.use('/api/analysis', analysisRoutes(analysisService))
app.use('/api/discussion', discussionRoutes(discussionService))
app.use('/api/traceability', traceabilityRoutes(traceabilityService))
app.use('/api/user', userRoutes())

// 健康检查
app.get('/health', (req, res) => {
  res.json({ 
    status: 'ok', 
    timestamp: new Date().toISOString(),
    version: process.env.npm_package_version || '1.0.0'
  })
})

// 错误处理
app.use(errorHandler)

// Socket.IO 连接处理
io.on('connection', (socket) => {
  console.log(`用户连接: ${socket.id}`)
  
  // 加入讨论房间
  socket.on('join-discussion', (newsId: string) => {
    socket.join(`discussion-${newsId}`)
    console.log(`用户 ${socket.id} 加入讨论 ${newsId}`)
  })
  
  // 离开讨论房间
  socket.on('leave-discussion', (newsId: string) => {
    socket.leave(`discussion-${newsId}`)
    console.log(`用户 ${socket.id} 离开讨论 ${newsId}`)
  })
  
  // 新讨论消息
  socket.on('new-discussion', async (data) => {
    try {
      const discussion = await discussionService.createDiscussion(data)
      io.to(`discussion-${data.newsId}`).emit('discussion-created', discussion)
    } catch (error) {
      socket.emit('error', { message: '创建讨论失败' })
    }
  })
  
  // 新回复
  socket.on('new-reply', async (data) => {
    try {
      const reply = await discussionService.createReply(data)
      io.to(`discussion-${data.newsId}`).emit('reply-created', reply)
    } catch (error) {
      socket.emit('error', { message: '创建回复失败' })
    }
  })
  
  socket.on('disconnect', () => {
    console.log(`用户断开连接: ${socket.id}`)
  })
})

// 启动服务器
server.listen(PORT, () => {
  console.log(`🚀 智能资讯平台后端服务启动成功`)
  console.log(`📡 服务地址: http://localhost:${PORT}`)
  console.log(`🔗 API文档: http://localhost:${PORT}/api/docs`)
  console.log(`💬 WebSocket: ws://localhost:${PORT}`)
})

// 优雅关闭
process.on('SIGTERM', () => {
  console.log('收到 SIGTERM 信号，正在关闭服务器...')
  server.close(() => {
    console.log('服务器已关闭')
    process.exit(0)
  })
})

process.on('SIGINT', () => {
  console.log('收到 SIGINT 信号，正在关闭服务器...')
  server.close(() => {
    console.log('服务器已关闭')
    process.exit(0)
  })
})
