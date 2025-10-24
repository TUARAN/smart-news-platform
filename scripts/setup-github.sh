#!/bin/bash

echo "🚀 设置GitHub仓库..."

# 检查是否在Git仓库中
if [ ! -d ".git" ]; then
    echo "📦 初始化Git仓库..."
    git init
fi

# 添加所有文件
echo "📝 添加文件到Git..."
git add .

# 创建初始提交
echo "💾 创建初始提交..."
git commit -m "🎉 初始提交: 智能资讯平台

✨ 功能特色:
- 🤖 AI智能分析系统
- 💬 深度讨论系统  
- 🔍 可追溯性系统
- 📊 价值判断系统

🛠️ 技术栈:
- 前端: Vue 3 + TypeScript + Tailwind CSS
- 后端: Node.js + Express + TypeScript
- 数据库: PostgreSQL + Redis
- 部署: Docker + Docker Compose"

# 设置远程仓库
echo "🔗 设置远程仓库..."
git remote add origin https://github.com/tuaran/smart-news-platform.git

# 设置默认分支
echo "🌿 设置默认分支..."
git branch -M main

echo "✅ GitHub仓库设置完成！"
echo ""
echo "📋 下一步操作："
echo "1. 推送代码到GitHub:"
echo "   git push -u origin main"
echo ""
echo "2. 构建Docker镜像:"
echo "   ./scripts/build.sh"
echo ""
echo "3. 发布到Docker Hub:"
echo "   ./scripts/publish.sh"
echo ""
echo "4. 启动项目:"
echo "   ./scripts/quick-start.sh"
