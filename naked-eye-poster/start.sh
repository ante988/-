#!/bin/bash
# 启动本地服务器

echo "🎨 甲方语录生成器 - 裸眼海报制作工具"
echo "=================================="
echo ""
echo "正在启动本地服务器..."
echo ""

# 检测可用的端口
PORT=8080

# 尝试启动服务器
if command -v python3 &> /dev/null; then
    echo "📡 服务器已启动: http://localhost:$PORT"
    echo "按 Ctrl+C 停止服务器"
    echo ""
    python3 -m http.server $PORT
elif command -v python &> /dev/null; then
    echo "📡 服务器已启动: http://localhost:$PORT"
    echo "按 Ctrl+C 停止服务器"
    echo ""
    python -m SimpleHTTPServer $PORT
else
    echo "❌ 未找到 Python，请直接在浏览器中打开 index.html"
fi
