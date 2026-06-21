#!/bin/bash
# 加密发布脚本：本地加密 → 推到 gh-pages 分支
# 用法：SITE_PASSWORD=你的密码 ./deploy.sh
set -e

STATICRYPT="/Users/rainlei/.nvm/versions/node/v23.11.0/bin/staticrypt"
PASSWORD="${SITE_PASSWORD:?请先设置 SITE_PASSWORD 环境变量，例如：export SITE_PASSWORD=yourpassword}"
DIST="dist"

echo ">>> 清理 dist/ ..."
rm -rf "$DIST"
mkdir -p "$DIST"

echo ">>> 复制 assets/ ..."
cp -r assets "$DIST/"

echo ">>> 加密 HTML 文件 ..."
while IFS= read -r -d '' file; do
  "$STATICRYPT" "$file" --password "$PASSWORD" --directory "$DIST" --remember 0 --short 2>/dev/null
done < <(find . -name "*.html" \
  -not -path "./.git/*" \
  -not -path "./$DIST/*" \
  -not -path "./node_modules/*" \
  -print0)

echo ">>> 推送到 gh-pages 分支 ..."
cd "$DIST"
git init -q
git checkout -b gh-pages
git add -A
git commit -q -m "Deploy encrypted site"
git remote add origin "$(cd .. && git remote get-url origin)"
git push -f origin gh-pages
cd ..

echo ""
echo "✓ 完成！稍等 1-2 分钟后访问："
echo "  https://rainyulei.github.io/agent-engineer-note/"
