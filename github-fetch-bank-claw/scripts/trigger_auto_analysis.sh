#!/bin/bash
# 自动触发分析 - 在数据抓取完成后执行
# 使用方法: SKILL_PATH=/path/to/skill bash <skill-path>/scripts/trigger_auto_analysis.sh

# 项目根目录为当前目录（用户工作区）
PROJECT_DIR="."
DATE_STR=$(date +%Y-%m-%d)
LOG_FILE="$PROJECT_DIR/logs/auto_analysis.log"

# 获取 skill 目录路径（默认使用当前脚本所在目录的父目录）
if [ -z "$SKILL_PATH" ]; then
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
    SKILL_PATH="$(dirname "$SCRIPT_DIR")"
fi

mkdir -p "$PROJECT_DIR/logs"
mkdir -p "$PROJECT_DIR/output/$DATE_STR"

echo "===== $(date '+%Y-%m-%d %H:%M:%S') 开始自动分析 =====" >> "$LOG_FILE"
echo "Skill 路径: $SKILL_PATH" >> "$LOG_FILE"

DATA_FILE="$PROJECT_DIR/data/$DATE_STR/raw_articles.json"
if [ ! -f "$DATA_FILE" ]; then
    echo "❌ 数据文件不存在: $DATA_FILE" >> "$LOG_FILE"
    exit 1
fi

REPORT_FILE="$PROJECT_DIR/output/$DATE_STR/report.md"
if [ -f "$REPORT_FILE" ]; then
    echo "✅ 报告已存在，跳过: $REPORT_FILE" >> "$LOG_FILE"
    exit 0
fi

if [ -d "$PROJECT_DIR/venv" ]; then
    source "$PROJECT_DIR/venv/bin/activate"
fi

python3 "$SKILL_PATH/scripts/analysis_dispatcher.py" >> "$LOG_FILE" 2>&1

if [ $? -eq 0 ]; then
    echo "✅ 分析调度完成" >> "$LOG_FILE"
else
    echo "⚠️ 分析调度可能有问题，但任务文件已创建" >> "$LOG_FILE"
fi

echo "" >> "$LOG_FILE"
