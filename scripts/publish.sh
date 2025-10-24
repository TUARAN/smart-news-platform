#!/bin/bash

echo "🚀 发布智能资讯平台到Docker Hub..."

# 设置变量
IMAGE_NAME="smart-news-platform"
VERSION=${1:-"latest"}
DOCKER_USERNAME=${DOCKER_USERNAME:-"tuaran"}

# 检查是否已登录Docker Hub
if ! docker info | grep -q "Username"; then
    echo "❌ 请先登录Docker Hub: docker login"
    exit 1
fi

# 推送镜像
echo "📤 推送镜像到Docker Hub..."
docker push ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION}

if [ $? -ne 0 ]; then
    echo "❌ 推送失败"
    exit 1
fi

# 推送latest标签 (如果不是latest)
if [ "$VERSION" != "latest" ]; then
    echo "📤 推送latest标签..."
    docker push ${DOCKER_USERNAME}/${IMAGE_NAME}:latest
fi

echo "✅ 发布成功！"
echo ""
echo "🌐 镜像地址:"
echo "  https://hub.docker.com/r/${DOCKER_USERNAME}/${IMAGE_NAME}"
echo ""
echo "📋 使用说明:"
echo "  docker pull ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION}"
echo "  docker run -d -p 80:8080 ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION}"
