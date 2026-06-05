#!/bin/bash
# 快速创建新应用脚本
# 用法：./scripts/create-app.sh <app-name> <type: react|next|rn|taro>

APP_NAME=$1
APP_TYPE=${2:-react}

if [ -z "$APP_NAME" ]; then
  echo "用法：./scripts/create-app.sh <app-name> <type: react|next|rn|taro>"
  exit 1
fi

APP_DIR="apps/$APP_NAME"

if [ -d "$APP_DIR" ]; then
  echo "错误：$APP_DIR 已存在"
  exit 1
fi

mkdir -p "$APP_DIR/src"

echo "正在创建 $APP_DIR（类型：$APP_TYPE）..."

# 生成 package.json
cat > "$APP_DIR/package.json" <<EOF
{
  "name": "$APP_NAME",
  "version": "0.0.0",
  "private": true,
  "scripts": {
    "dev": "vite",
    "build": "tsc && vite build",
    "lint": "eslint src --ext ts,tsx",
    "typecheck": "tsc --noEmit",
    "clean": "rm -rf dist"
  },
  "dependencies": {
    "@erxiao/ui": "workspace:*",
    "@erxiao/hooks": "workspace:*",
    "@erxiao/utils": "workspace:*",
    "@erxiao/types": "workspace:*",
    "@erxiao/request": "workspace:*",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "@erxiao/config": "workspace:*"
  }
}
EOF

echo "✅ $APP_DIR 创建成功！"
echo "下一步：cd $APP_DIR && pnpm install"
