# Bank SD PM Insight — 银行软件开发中心产品洞察

本 Skill 面向 **隶属于银行软件开发中心的产品经理**，基于本地已抓取数据，支持 **趋势摘要、需求线索、开源方案借鉴、简报输出**；强调 **业务价值、合规与安全、跨条线协同**，**非个人副业或独立开发者变现场景**。

## 适用场景

- **趋势与监管科技摘要**：金融科技、数字化、公开监管科技相关动向（仅基于本地材料）
- **需求与能力线索**：可转化为 backlog、立项讨论、路线图输入的要点
- **开源与 GitHub 借鉴**：对渠道、信贷、支付、数据、风控、研发效能等域的启发式拆解
- **定期简报**：每日/每周「需求与机会」简报结构输出

## 目录结构

```
github-fetch-bank-claw/
├── SKILL.md                     # Skill 入口与指南（银行 PM 版）
├── OPENCLAW.md                  # OpenClaw / clawdbot 安装说明
├── references/
│   ├── README.md                # 本说明
│   ├── ANALYSIS_INSTRUCTIONS.md # 主代理流程与约束
│   ├── SUBAGENT_INSTRUCTIONS.md # 子代理任务与产出格式（银行 PM 版）
│   ├── report-template.md       # 报告模板（银行 PM 版）
│   └── openclaw-cron-task.md    # OpenClaw 定时任务描述参考
├── scripts/                     # 抓取与调度脚本
│   ├── daily_fetch.py
│   ├── run_daily.sh
│   ├── trigger_auto_analysis.sh
│   ├── analysis_dispatcher.py
│   ├── crawler.py
│   ├── config_manager.py
│   ├── progress_manager.py
│   └── requirements.txt
└── assets/config/
    ├── sources.json             # 信息源（含金融科技分类权重，可按机构启用）
    └── settings.yaml
```

## 使用方式

### 1. 安装依赖

在用户工作区（`./`）执行（建议使用虚拟环境）：

```bash
python3 -m venv venv
source venv/bin/activate   # Windows: venv\Scripts\activate
pip install -r <skill-path>/scripts/requirements.txt
```

### 2. 配置信息源

编辑 `assets/config/sources.json`：按需将信源的 `"enabled"` 设为 `true`。默认仍可与原配置一致（如仅 GitHub Trending）；已扩展 **金融科技/银行**、**监管合规** 等分类关键词供分析加权参考。

### 3. 运行数据抓取

在用户工作区执行：

```bash
bash <skill-path>/scripts/run_daily.sh
```

或：

```bash
python <skill-path>/scripts/daily_fetch.py
```

### 4. 分析阶段

由主 agent 按 `references/ANALYSIS_INSTRUCTIONS.md` 执行，产出符合 **`references/report-template.md`（银行 PM 版）** 的 `output/<日期>/report.md`。

### 5. 环境与说明

抓取脚本依赖的扩展模块可能与 **Python 版本、操作系统** 绑定。若在 Windows 本机无法加载 `.so` 模块，请在 **WSL2、Linux 容器或与模块一致的环境** 中运行；缺少二进制时见 `scripts/README_BINARIES.md`。

### 6. OpenClaw

见仓库根目录 **`OPENCLAW.md`**。

---

## 工作区目录结构（运行时）

```
./
├── data/<日期>/raw_articles.json
├── data/<日期>/analysis_request.md
├── output/<日期>/report.md
└── logs/
```
