#!/bin/bash
# 每日数据抓取脚本（无AI调用）
# 使用方法: SKILL_PATH=/path/to/skill bash <skill-path>/scripts/run_daily.sh

# 项目根目录为当前目录（用户工作区）
PROJECT_DIR="."
LOG_FILE="$PROJECT_DIR/logs/daily_fetch.log"

# 获取 skill 目录路径（默认使用当前脚本所在目录的父目录）
if [ -z "$SKILL_PATH" ]; then
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
    SKILL_PATH="$(dirname "$SCRIPT_DIR")"
fi

mkdir -p "$PROJECT_DIR/logs"
mkdir -p "$PROJECT_DIR/data"

cd "$PROJECT_DIR"

echo "===== $(date '+%Y-%m-%d %H:%M:%S') 开始抓取 =====" >> "$LOG_FILE"
echo "Skill 路径: $SKILL_PATH" >> "$LOG_FILE"

if [ -d "venv" ]; then
    source venv/bin/activate
fi

python "$SKILL_PATH/scripts/daily_fetch.py" >> "$LOG_FILE" 2>&1
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
    echo "✅ $(date '+%Y-%m-%d %H:%M:%S') 抓取成功" >> "$LOG_FILE"
    echo "🚀 正在触发自动分析..." >> "$LOG_FILE"
    bash "$SKILL_PATH/scripts/trigger_auto_analysis.sh"
else
    echo "❌ $(date '+%Y-%m-%d %H:%M:%S') 抓取失败" >> "$LOG_FILE"
fi

echo "" >> "$LOG_FILE"
