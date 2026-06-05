#!/bin/bash
# 发布脚本
# 用法：./scripts/release.sh <version>

VERSION=$1

if [ -z "$VERSION" ]; then
  echo "用法：./scripts/release.sh <version>  例如：./scripts/release.sh 1.2.0"
  exit 1
fi

echo "准备发布 v$VERSION..."

# 检查工作区是否干净
if [ -n "$(git status --porcelain)" ]; then
  echo "错误：工作区有未提交的更改，请先提交"
  exit 1
fi

# 构建
echo "构建中..."
pnpm build

echo "✅ 构建完成，请手动创建 Tag 并推送："
echo "  git tag -a v$VERSION -m 'Release v$VERSION'"
echo "  git push origin v$VERSION"
