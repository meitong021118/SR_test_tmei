#!/bin/bash

# kill_encoder_safe.sh - 安全地终止 Encoder 进程

SCRIPT_NAME=$(basename "$0")
ENCODER_PATTERN="Encoder"

echo "=========================================="
echo "🔍 查找包含 '$ENCODER_PATTERN' 的进程"
echo "=========================================="

# 查找相关进程
processes=$(ps aux | grep -i "$ENCODER_PATTERN" | grep -v grep | grep -v "$SCRIPT_NAME")

if [ -z "$processes" ]; then
    echo "✅ 没有找到包含 '$ENCODER_PATTERN' 的进程"
    exit 0
fi

echo "找到以下进程："
echo "$processes"

# 显示进程数量
count=$(echo "$processes" | wc -l)
echo ""
echo "共计: $count 个进程"

# 询问确认
read -p "❓ 确定要终止这些进程吗？(y/N): " confirm

case $confirm in
    [yY]|[yY][eE][sS])
        echo "⏳ 正在终止进程..."
        
        # 先尝试正常终止
        pkill -f "$ENCODER_PATTERN"
        sleep 2
        
        # 检查是否还有进程存活
        remaining=$(ps aux | grep -i "$ENCODER_PATTERN" | grep -v grep | grep -v "$SCRIPT_NAME" | wc -l)
        
        if [ $remaining -gt 0 ]; then
            echo "⚠️  还有 $remaining 个进程存活，尝试强制终止..."
            pkill -9 -f "$ENCODER_PATTERN"
        fi
        
        # 最终检查
        final_check=$(ps aux | grep -i "$ENCODER_PATTERN" | grep -v grep | grep -v "$SCRIPT_NAME" | wc -l)
        
        if [ $final_check -eq 0 ]; then
            echo "✅ 所有 Encoder 进程已成功终止"
        else
            echo "❌ 仍有 $final_check 个进程无法终止"
        fi
        ;;
    *)
        echo "🔒 操作已取消"
        ;;
esac
