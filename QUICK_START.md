# 🚀 快速启动指南

## 📋 准备工作

### 1. 环境要求
- Docker 20.10+
- Docker Compose 2.0+
- Git 2.30+

### 2. 获取项目
```bash
# 克隆项目
git clone https://github.com/tuaran/smart-news-platform.git
cd smart-news-platform
```

## 🚀 一键启动

### 方法1: 使用快速启动脚本 (推荐)
```bash
./scripts/quick-start.sh
```

### 方法2: 使用Docker Compose
```bash
# 启动所有服务
docker-compose up -d

# 查看服务状态
docker-compose ps

# 查看日志
docker-compose logs -f
```

### 方法3: 手动构建
```bash
# 构建镜像
./scripts/build.sh

# 运行容器
docker run -d -p 80:8080 \
  -e OPENAI_API_KEY="your-api-key" \
  tuaran/smart-news-platform:latest
```

## 🔧 配置环境变量

### 必需配置
```bash
# 复制环境变量模板
cp env.example .env

# 编辑环境变量
nano .env
```

### 关键配置项
```bash
# AI配置 (必需)
OPENAI_API_KEY=your-openai-api-key-here

# 数据库配置
DATABASE_URL=postgresql://postgres:password@db:5432/smart_news
REDIS_URL=redis://redis:6379

# 安全配置
JWT_SECRET=your-jwt-secret-key-here
```

## 📱 访问应用

启动成功后，可以通过以下地址访问：

- **主界面**: http://localhost
- **API接口**: http://localhost:8080/api
- **健康检查**: http://localhost:8080/health
- **API文档**: http://localhost:8080/api/docs

## 🔍 验证功能

### 1. 检查服务状态
```bash
# 查看容器状态
docker-compose ps

# 查看服务日志
docker-compose logs -f app
```

### 2. 测试API接口
```bash
# 健康检查
curl http://localhost:8080/health

# 获取资讯列表
curl http://localhost:8080/api/news

# AI分析测试
curl -X POST http://localhost:8080/api/analysis \
  -H "Content-Type: application/json" \
  -d '{"content":"测试资讯内容","source":"测试来源"}'
```

### 3. 测试Web界面
打开浏览器访问 http://localhost，应该能看到：
- 智能资讯平台首页
- 热门资讯列表
- AI分析功能
- 讨论系统
- 追溯功能

## 🐛 故障排除

### 常见问题

#### 1. 端口被占用
```bash
# 检查端口占用
lsof -i :80
lsof -i :8080

# 停止占用端口的服务
sudo kill -9 <PID>
```

#### 2. Docker镜像构建失败
```bash
# 清理Docker缓存
docker system prune -a

# 重新构建
./scripts/build.sh
```

#### 3. 数据库连接失败
```bash
# 检查数据库服务
docker-compose logs db

# 重启数据库服务
docker-compose restart db
```

#### 4. AI分析功能不工作
- 检查OpenAI API密钥是否正确
- 确认网络连接正常
- 查看API调用日志

### 调试命令
```bash
# 进入容器调试
docker-compose exec app sh

# 查看容器资源使用
docker stats

# 查看网络连接
docker network ls
```

## 📊 性能优化

### 1. 数据库优化
```bash
# 创建数据库索引
docker-compose exec app npm run db:index

# 优化查询性能
docker-compose exec app npm run db:optimize
```

### 2. 缓存优化
```bash
# 预热缓存
docker-compose exec app npm run cache:warmup

# 清理缓存
docker-compose exec app npm run cache:clear
```

### 3. 负载均衡
```bash
# 启动多个实例
docker-compose up -d --scale app=3
```

## 🔄 更新和维护

### 更新应用
```bash
# 拉取最新代码
git pull origin main

# 重新构建
./scripts/build.sh

# 重启服务
docker-compose down
docker-compose up -d
```

### 备份数据
```bash
# 备份数据库
docker-compose exec db pg_dump -U postgres smart_news > backup.sql

# 备份Redis数据
docker-compose exec redis redis-cli BGSAVE
```

### 清理资源
```bash
# 清理未使用的镜像
docker image prune -a

# 清理未使用的容器
docker container prune

# 清理未使用的网络
docker network prune
```

## 📚 更多信息

- **详细文档**: [README.md](README.md)
- **部署指南**: [DEPLOYMENT.md](DEPLOYMENT.md)
- **API文档**: http://localhost:8080/api/docs
- **GitHub仓库**: https://github.com/tuaran/smart-news-platform

## 🆘 获取帮助

如果遇到问题，可以：

1. 查看项目文档
2. 检查GitHub Issues
3. 提交新的Issue
4. 联系维护者

---

**让资讯更有价值，让讨论更有深度，让真相更可追溯。** 🚀
