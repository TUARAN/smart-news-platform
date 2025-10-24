#!/bin/sh

echo "🚀 启动智能资讯平台..."

# 启动Redis
redis-server --daemonize yes

# 启动PostgreSQL (如果配置了)
if [ "$DATABASE_URL" != "" ]; then
    echo "📊 初始化数据库..."
    # 这里可以添加数据库初始化逻辑
fi

# 启动后端API服务
echo "🔧 启动后端API服务..."
cd /app/backend
node dist/index.js &

# 等待后端服务启动
sleep 5

# 启动Nginx (如果需要)
if [ "$ENABLE_NGINX" = "true" ]; then
    echo "🌐 启动Nginx..."
    nginx -g "daemon off;" &
fi

# 保持容器运行
wait
