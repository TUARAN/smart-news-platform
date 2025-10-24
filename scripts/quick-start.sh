#!/bin/bash

echo "🚀 智能资讯平台快速启动脚本"
echo "================================"

# 检查Docker是否安装
if ! command -v docker &> /dev/null; then
    echo "❌ Docker未安装，请先安装Docker"
    exit 1
fi

# 检查Docker Compose是否安装
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose未安装，请先安装Docker Compose"
    exit 1
fi

echo "✅ Docker环境检查通过"

# 构建镜像
echo "📦 构建Docker镜像..."
docker build -f docker/Dockerfile -t smart-news-platform:latest .

if [ $? -ne 0 ]; then
    echo "❌ 镜像构建失败"
    exit 1
fi

echo "✅ 镜像构建成功"

# 启动服务
echo "🚀 启动服务..."
docker-compose up -d

if [ $? -ne 0 ]; then
    echo "❌ 服务启动失败"
    exit 1
fi

echo "✅ 服务启动成功"

# 等待服务启动
echo "⏳ 等待服务启动..."
sleep 10

# 检查服务状态
echo "🔍 检查服务状态..."
docker-compose ps

echo ""
echo "🎉 智能资讯平台启动成功！"
echo ""
echo "📱 访问地址："
echo "  主界面: http://localhost"
echo "  API接口: http://localhost:8080/api"
echo "  健康检查: http://localhost:8080/health"
echo ""
echo "🔧 管理命令："
echo "  查看日志: docker-compose logs -f"
echo "  停止服务: docker-compose down"
echo "  重启服务: docker-compose restart"
echo ""
echo "✨ 功能特色："
echo "  🤖 AI智能分析 - 多维度价值评估"
echo "  💬 深度讨论系统 - 分层讨论和专家认证"
echo "  🔍 可追溯性 - 完整的资讯传播路径"
echo "  📊 价值判断 - 智能评分系统"
