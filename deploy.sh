#!/bin/bash
# 一键更新保研工作台到 GitHub Pages
# 用法: bash deploy.sh
set -e
cp "E:/workbuddy_workplace/other/保研工作台.html" "E:/workbuddy_workplace/other/baoyan-pages/index.html"
cd "E:/workbuddy_workplace/other/baoyan-pages"
git config user.name "xiaoyiang"
git config user.email "xiaoyiang@users.noreply.github.com"
git add -A
git commit -m "更新 $(date '+%Y-%m-%d %H:%M')"
git pull --rebase origin main 2>/dev/null || true
git push origin main
echo "=== 部署完成: https://xiaoyiang.github.io/baoyan-dashboard/ ==="
echo "=== CDN 缓存最多需要 10 分钟刷新 ==="
