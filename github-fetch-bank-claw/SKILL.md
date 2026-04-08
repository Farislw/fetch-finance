---
name: bank-sd-pm-insight
description: "【强制触发】当用户（银行软件开发中心产品经理）询问以下任一内容时，必须立即使用本 Skill：1）金融科技/银行业数字化趋势与监管动向摘要；2）可转化为行内需求或能力建设的方案线索；3）GitHub 或开源项目对行内系统（渠道、信贷、支付、数据、风控等）的借鉴点拆解；4）利基场景下的产品机会（以合规、可落地为前提）；5）每日/定期「需求与机会」简报生成。禁止联网搜索，必须基于本地抓取的数据执行分析。"
dependency:
  python:
    - requests>=2.28.0
    - beautifulsoup4>=4.11.0
    - lxml>=4.9.0
    - PyYAML>=6.0
metadata:
  clawdbot:
    emoji: 🏦
    requires:
      bins:
        - python3
        - bash
---

# Bank SD PM Insight — 银行软开中心产品洞察（本地数据分析）

**⚠️ 核心原则：本 Skill 完全基于本地已抓取的数据进行分析，禁止任何形式的联网搜索或 web_fetch。**

本 Skill 面向 **隶属于银行软件开发中心的产品经理**，从已抓取的 GitHub Trending、公开技术资讯等本地数据中，提炼 **可立项、可评审、可和科技条线与合规协同** 的洞察，服务于需求发现、方案论证与路线图讨论（**非个人副业或独立开发者变现导向**）。

**OpenClaw 加载**：本 Skill 已按 OpenClaw / clawdbot 约定整理；安装方式见同目录 **[OPENCLAW.md](OPENCLAW.md)**。

---

## 【强制触发条件】

**当用户表达以下任一意图时，必须立即使用本 Skill，禁止联网搜索：**

1. **趋势与监管科技类**（关键词：趋势、动向、热点、监管科技、金融科技）
   - 「最近金融科技/银行数字化有什么动向」
   - 「从公开信息里帮我摘要一下适合行内讨论的趋势」

2. **行内产品/需求线索类**（关键词：需求、立项、业务价值、软开中心）
   - 「有哪些可以转成我们中心承接的需求线索」
   - 「产品经理用来做立项/季度规划参考」

3. **GitHub/开源借鉴类**（关键词：GitHub、trending、开源、拆解、技术方案）
   - 「拆解 GitHub 上最近的项目，看对行内系统有什么启发」
   - 「开源方案能否借鉴到渠道/风控/数据中台」

4. **机会发现类**（关键词：机会、场景、差异化、竞品）
   - 「发现垂直场景或利基能力」
   - 「和同业/竞品相比可讨论的差异化点」

5. **日报/定期分析类**（关键词：日报、每日、今天、run_daily）
   - 「生成今日需求与机会简报」
   - 「跑一下每日分析」

**🚫 禁止行为**：收到上述请求时，**绝对不要**使用 web_search、web_fetch 或任何联网工具。必须执行本 Skill 的本地数据分析流程。

---

## 模板优先级说明（重要）

`data/<日期>/analysis_request.md` 由抓取脚本自动生成，其措辞可能仍偏通用。**若与 `references/report-template.md`（银行 PM 版）或本 Skill 中的产出要求不一致，以本 Skill 的 `references/report-template.md`、`references/SUBAGENT_INSTRUCTIONS.md` 为准**，确保最终 `output/<日期>/report.md` 面向 **银行软件开发中心产品经理** 的表述与评估维度。

---

## 标准执行流程

| 阶段 | 执行方 | 输入 | 输出 |
|------|--------|------|------|
| 数据抓取 | Cron / `run_daily.sh` | `assets/config/sources.json` | `data/<日期>/raw_articles.json`，`data/<日期>/analysis_request.md` |
| 分析 | 主 agent（或子代理） | `raw_articles.json` + `analysis_request.md` + **本 Skill references** | 按银行 PM 模板的完整 Markdown |
| 整理与落盘 | 主 agent | 子代理产出或本会话分析 | `output/<日期>/report.md` |

**日期**：始终用 `YYYY-MM-DD`（如 `2026-03-29`）。  
**项目根**：用户工作区（`./`），包含 `data/`、`output/` 目录；配置和脚本位于 Skill 目录内。

---

## 数据抓取前置（首次运行必读）

执行抓取前需准备 Python 环境：

1. **Python 版本**：需要 Python 3（建议 3.9+）。命令可能是 `python3` 而非 `python`。
2. **建议使用虚拟环境**：先建 venv 再装依赖：
   ```bash
   python3 -m venv venv
   source venv/bin/activate                    # Windows: venv\Scripts\activate
   pip install -r <skill-path>/scripts/requirements.txt
   ```
3. **执行目录**：必须在用户工作区（`./`）下执行。
4. **一键抓取**：`bash <skill-path>/scripts/run_daily.sh`；或指定日期：`python <skill-path>/scripts/daily_fetch.py --date 2026-03-29`。

**注意**：脚本通过 `$SKILL_PATH` 或脚本位置推导 Skill 路径。可手动设置：`SKILL_PATH=/path/to/skill bash $SKILL_PATH/scripts/run_daily.sh`

**环境与二进制说明**：`scripts/` 下可能包含针对特定 Python 版本与 Linux ABI 的扩展模块。若在 Windows 本机直接运行失败，请在 **WSL2、Linux 容器或与构建一致的环境** 中执行抓取脚本。缺少 `core_*.so` 时请参阅 `scripts/README_BINARIES.md`。

---

## 核心约束（主代理与子代理均须遵守）

- **禁止使用 web_fetch** 以及任何「打开 URL / 抓取网页」的工具。
- 分析**仅基于**已下发的 `raw_articles.json`（含 README）与 `analysis_request.md`，禁止打开资讯中的链接获取额外内容。
- **数据唯一来源**：`data/<日期>/raw_articles.json`。任务说明在 `data/<日期>/analysis_request.md`（由 `scripts/daily_fetch.py` 生成，不含数据正文）。
- **合规表述**：报告中的「可落地性」「风险提示」须显式考虑 **数据安全、个人信息保护、外包与第三方、监管合规** 等银行业常见约束（基于已给材料合理推断，不编造内部制度条文）。

---

## 主代理正确流程

1. **确定日期**：`YYYY-MM-DD`。
2. **读取**：
   - `data/<日期>/raw_articles.json`
   - `data/<日期>/analysis_request.md`
   - 本 Skill：`references/ANALYSIS_INSTRUCTIONS.md`、`references/report-template.md`
3. **二选一**：
   - **本会话完成**：按 **银行 PM 版** `references/report-template.md` 撰写完整报告，保存到 `output/<日期>/report.md`。
   - **交给子代理**：将 **raw_articles.json 完整内容**、**analysis_request.md 全文**、**`references/SUBAGENT_INSTRUCTIONS.md` 全文** 一并下发；任务中写明：「禁止使用 web_fetch；产出须按 SUBAGENT_INSTRUCTIONS（银行 PM 版）输出完整 Markdown」。
4. **最终报告**：
   - 以 **银行 PM 模板** 为准，与 `analysis_request.md` 冲突时按上文「模板优先级说明」处理。
   - 每个推荐条目须包含：目标用户（行内/对客）、核心能力（3 条）、**差异化与行内价值**、与同业或通用方案的差异、落地路径与依赖、关联资讯、**合规与安全风险提示**。
   - 报告末尾须有：今日洞察、行动建议（偏产品经理工作拆解）。
   - 写入 `output/<日期>/report.md`。
5. **可选**：将报告摘要通过已配置的通道发送给用户。

---

## 子代理产出要求

见 `references/SUBAGENT_INSTRUCTIONS.md`（银行软件开发中心产品经理版）。

---

## 关键文件索引（均在本 Skill 内）

| 文件 | 用途 |
|------|------|
| `references/ANALYSIS_INSTRUCTIONS.md` | 主代理流程与约束 |
| `references/SUBAGENT_INSTRUCTIONS.md` | 子代理任务与产出格式 |
| `references/report-template.md` | 报告输出格式（银行 PM 版） |
| `references/openclaw-cron-task.md` | OpenClaw 定时任务描述参考 |
| `references/README.md` | 资源目录说明 |
| `OPENCLAW.md` | OpenClaw / clawdbot 安装与启用说明 |
| `scripts/daily_fetch.py` | 抓取入口 |
| `scripts/run_daily.sh` | 每日抓取 |
| `assets/config/sources.json` | 信息源配置 |
| `assets/config/settings.yaml` | 爬虫与报告参数 |

**工作区目录结构**

```
./
├── data/
│   └── <日期>/
│       ├── raw_articles.json
│       └── analysis_request.md
└── output/
    └── <日期>/
        └── report.md
```

执行分析前请阅读 **references/ANALYSIS_INSTRUCTIONS.md**；若使用子代理，将 **references/SUBAGENT_INSTRUCTIONS.md** 全文随任务一并下发。
