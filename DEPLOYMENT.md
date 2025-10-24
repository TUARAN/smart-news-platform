# 🚀 部署指南

## 快速开始

### 1. 一键启动 (推荐)
```bash
# 克隆项目
git clone https://github.com/tuaran/smart-news-platform.git
cd smart-news-platform

# 一键启动
./scripts/quick-start.sh
```

### 2. 使用Docker Compose
```bash
# 启动所有服务
docker-compose up -d

# 查看服务状态
docker-compose ps

# 查看日志
docker-compose logs -f
```

### 3. 手动构建
```bash
# 构建镜像
./scripts/build.sh

# 运行容器
docker run -d -p 80:8080 \
  -e OPENAI_API_KEY="your-api-key" \
  -e DATABASE_URL="postgresql://user:pass@host:port/db" \
  smart-news-platform:latest
```

## 环境配置

### 必需环境变量
```bash
# AI配置
OPENAI_API_KEY=your-openai-api-key

# 数据库配置
DATABASE_URL=postgresql://user:pass@host:port/db
REDIS_URL=redis://localhost:6379

# 安全配置
JWT_SECRET=your-jwt-secret-key
```

### 可选环境变量
```bash
# 功能开关
ENABLE_AI_ANALYSIS=true
ENABLE_DISCUSSION=true
ENABLE_TRACEABILITY=true

# 外部API
NEWS_API_KEY=your-news-api-key
ANALYSIS_API_URL=https://api.example.com/analyze
```

## 生产环境部署

### 1. 使用Docker Hub
```bash
# 拉取镜像
docker pull tuaran/smart-news-platform:latest

# 运行容器
docker run -d -p 80:8080 \
  --name smart-news \
  -e OPENAI_API_KEY="your-api-key" \
  -e DATABASE_URL="postgresql://user:pass@host:port/db" \
  tuaran/smart-news-platform:latest
```

### 2. 使用Kubernetes
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: smart-news-platform
spec:
  replicas: 3
  selector:
    matchLabels:
      app: smart-news-platform
  template:
    metadata:
      labels:
        app: smart-news-platform
    spec:
      containers:
      - name: smart-news-platform
        image: tuaran/smart-news-platform:latest
        ports:
        - containerPort: 8080
        env:
        - name: OPENAI_API_KEY
          valueFrom:
            secretKeyRef:
              name: smart-news-secrets
              key: openai-api-key
```

### 3. 使用云服务
- **AWS**: 使用ECS或EKS
- **Google Cloud**: 使用Cloud Run或GKE
- **Azure**: 使用Container Instances或AKS

## 监控和维护

### 健康检查
```bash
# 检查服务状态
curl http://localhost:8080/health

# 检查数据库连接
docker-compose exec app npm run db:check

# 检查Redis连接
docker-compose exec app npm run redis:check
```

### 日志管理
```bash
# 查看应用日志
docker-compose logs -f app

# 查看数据库日志
docker-compose logs -f db

# 查看Redis日志
docker-compose logs -f redis
```

### 备份和恢复
```bash
# 备份数据库
docker-compose exec db pg_dump -U postgres smart_news > backup.sql

# 恢复数据库
docker-compose exec -T db psql -U postgres smart_news < backup.sql

# 备份Redis数据
docker-compose exec redis redis-cli BGSAVE
```

## 性能优化

### 1. 数据库优化
- 创建适当的索引
- 配置连接池
- 启用查询缓存

### 2. 缓存优化
- 配置Redis缓存策略
- 启用CDN加速
- 使用浏览器缓存

### 3. 负载均衡
- 使用Nginx负载均衡
- 配置多实例部署
- 启用自动扩缩容

## 安全配置

### 1. 网络安全
- 配置防火墙规则
- 启用HTTPS
- 使用WAF防护

### 2. 数据安全
- 加密敏感数据
- 配置访问控制
- 启用审计日志

### 3. 应用安全
- 使用JWT认证
- 配置CORS策略
- 启用速率限制

## 故障排除

### 常见问题
1. **服务启动失败**: 检查端口占用和依赖服务
2. **数据库连接失败**: 检查数据库配置和网络连接
3. **AI分析失败**: 检查OpenAI API密钥和网络连接

### 调试命令
```bash
# 进入容器调试
docker-compose exec app sh

# 查看容器资源使用
docker stats

# 查看网络连接
docker network ls
```

## 更新和维护

### 更新应用
```bash
# 拉取最新镜像
docker pull tuaran/smart-news-platform:latest

# 重启服务
docker-compose down
docker-compose up -d
```

### 数据迁移
```bash
# 运行数据库迁移
docker-compose exec app npm run db:migrate

# 清理旧数据
docker-compose exec app npm run db:cleanup
```
