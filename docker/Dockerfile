# 多阶段构建
FROM node:18-alpine AS base

# 安装系统依赖
RUN apk add --no-cache \
    python3 \
    py3-pip \
    gcc \
    musl-dev \
    postgresql-dev

# 设置工作目录
WORKDIR /app

# 复制package文件
COPY package*.json ./
COPY frontend/package*.json ./frontend/
COPY backend/package*.json ./backend/

# 安装依赖
RUN npm ci --only=production
RUN cd frontend && npm ci
RUN cd backend && npm ci

# 构建前端
FROM base AS frontend-builder
WORKDIR /app/frontend
COPY frontend/ .
RUN npm run build

# 构建后端
FROM base AS backend-builder
WORKDIR /app/backend
COPY backend/ .
RUN npm run build

# 生产镜像
FROM node:18-alpine AS production

# 安装运行时依赖
RUN apk add --no-cache \
    python3 \
    py3-pip \
    postgresql-client \
    redis

# 安装Python AI依赖
RUN pip3 install --no-cache-dir \
    openai \
    nltk \
    textblob

# 创建应用用户
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nextjs -u 1001

# 设置工作目录
WORKDIR /app

# 复制构建产物
COPY --from=frontend-builder --chown=nextjs:nodejs /app/frontend/dist ./frontend/dist
COPY --from=backend-builder --chown=nextjs:nodejs /app/backend/dist ./backend/dist
COPY --from=backend-builder --chown=nextjs:nodejs /app/backend/node_modules ./backend/node_modules
COPY --from=backend-builder --chown=nextjs:nodejs /app/backend/package.json ./backend/

# 复制启动脚本
COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# 设置环境变量
ENV NODE_ENV=production
ENV PORT=8080
ENV FRONTEND_URL=http://localhost:3000

# 暴露端口
EXPOSE 8080

# 切换到非root用户
USER nextjs

# 启动应用
ENTRYPOINT ["/entrypoint.sh"]
