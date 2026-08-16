#!/bin/bash
# 一键更新保研工作台到 GitHub Pages
# 用法: bash deploy.sh
cp "E:/workbuddy_workplace/other/保研工作台.html" "E:/workbuddy_workplace/other/baoyan-pages/index.html"
cd "E:/workbuddy_workplace/other/baoyan-pages"
git add -A
git commit -m "更新 $(date '+%Y-%m-%d %H:%M')"
git push origin main
echo "=== 部署完成: https://xiaoyiang.github.io/baoyan-dashboard/ ==="
