# 银行软件开发中心产品经理 — 分析任务执行说明（必读）

**目的**：从已抓取的趋势数据中提炼 **面向银行软开中心产品经理** 的洞察，支撑需求发现、方案论证、路线图与跨条线沟通（科技、业务、风险合规）。

**适用场景**：
- 用户想了解「金融科技 / 银行数字化」相关公开趋势摘要
- 用户需要「可转化为行内需求或能力」的线索（非个人变现）
- 用户要求「分析 GitHub trending / 开源项目」对行内系统的借鉴点
- 用户需要「小而专、可合规落地」的场景化能力建议
- 用户需要「需求与机会」日报或简报

---

## 正确流程（手工触发或 Cron 触发时均按此执行）

1. **确定日期**  
   用当前日期，格式 `YYYY-MM-DD`（例如 `2026-03-29`）。

2. **读取这两个文件**（项目根：当前工作区）  
   - `data/<日期>/raw_articles.json` — **数据**：全部待分析内容（含 README）。  
   - `data/<日期>/analysis_request.md` — 脚本生成的任务说明；若其中「输出格式」与本 Skill 的 `references/report-template.md`（银行 PM 版）不一致，**以本 Skill 的 report-template 为准**。

   数据仅存于 raw_articles.json，无需、也**禁止**再抓取或打开任何链接。

3. **禁止**  
   - **禁止使用 web_fetch** 或任何「打开 URL / 抓取网页」的工具（主代理与子代理均禁止）。  
   - 禁止打开资讯中的链接获取额外内容。

4. **本会话完成 或 交给子代理**  
   - **本会话完成**：按 **`references/report-template.md`（银行 PM 版）** 撰写完整报告，保存到 `output/<日期>/report.md`。  
   - **交给子代理**：必须把 **raw_articles.json 完整内容**、**analysis_request.md 全文**、以及 **`references/SUBAGENT_INSTRUCTIONS.md` 全文** 一并下发；明确写「禁止使用 web_fetch；仅基于下发内容；产出须按 SUBAGENT_INSTRUCTIONS（银行 PM 版）输出完整 Markdown」。

5. **主代理：最终报告**  
   - **无论是否使用子代理**，最终报告须符合 **银行 PM 版** 模板（`references/report-template.md`）。  
   - 若使用子代理：合并子代理输出，缺项（尤其是 **行内价值与差异化**、合规与安全风险）由主代理补全。  
   - 将完整报告写入：`output/<日期>/report.md`。

6. **可选**  
   向用户发送报告摘要（若已配置通知通道）。

---

## 为何子代理产出可能不可用？

- **产出简略**：未收到 SUBAGENT_INSTRUCTIONS 全文与明确结构要求。  
- **误用 web_fetch**：未下发 raw_articles 全文时，子代理可能尝试联网。

**正确做法**：下发 **raw_articles.json 全文** + **analysis_request.md** + **`references/SUBAGENT_INSTRUCTIONS.md` 全文**，并禁止 web_fetch。
