#!/bin/bash

echo "🚀 构建智能资讯平台..."

# 设置变量
IMAGE_NAME="smart-news-platform"
VERSION=${1:-"latest"}
DOCKER_USERNAME=${DOCKER_USERNAME:-"tuaran"}

# 构建镜像
echo "📦 构建Docker镜像..."
docker build -f docker/Dockerfile -t ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION} .

if [ $? -ne 0 ]; then
    echo "❌ 镜像构建失败"
    exit 1
fi

echo "✅ 镜像构建成功: ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION}"

# 标记为latest (如果是版本号)
if [ "$VERSION" != "latest" ]; then
    docker tag ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION} ${DOCKER_USERNAME}/${IMAGE_NAME}:latest
    echo "✅ 标记为latest版本"
fi

echo "🎉 构建完成！"
echo ""
echo "📋 使用说明："
echo "  运行镜像: docker run -d -p 80:8080 ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION}"
echo "  推送到仓库: docker push ${DOCKER_USERNAME}/${IMAGE_NAME}:${VERSION}"
echo "  使用docker-compose: docker-compose up -d"
