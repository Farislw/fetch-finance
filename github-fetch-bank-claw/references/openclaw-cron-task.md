# OpenClaw Cron 任务描述（参考）— 银行软开中心 PM 版

迁移到其他项目时，将下方任务描述中的「项目根」路径替换为实际项目根目录；可放入 OpenClaw 的 cron 配置中使用。

---

## 任务文案

检查并分析今日 **银行软件开发中心产品经理** 用的本地抓取数据。用当前日期（YYYY-MM-DD）替换下面路径中的 `<日期>`，项目根为 **<项目根路径>**。步骤：

1) 读取 `data/<日期>/raw_articles.json` 与 `data/<日期>/analysis_request.md`（数据含 README；analysis_request 为脚本生成的任务说明）  
2) 若无数据则跳过  
3) 检查 `output/<日期>/report.md` 是否已存在，若已存在则跳过  
4) **仅基于** raw_articles.json 与 analysis_request.md 撰写报告；**禁止使用 web_fetch**；若交给子代理须将 raw_articles.json、analysis_request.md 及 **`references/SUBAGENT_INSTRUCTIONS.md` 全文**（本 Skill 银行 PM 版）下发给子代理，并要求子代理按 SUBAGENT_INSTRUCTIONS 输出完整 Markdown、禁止子代理使用 web_fetch  
5) 最终报告须符合本 Skill 的 **`references/report-template.md`（银行 PM 版）**；若与 analysis_request.md 冲突，以 report-template 为准；保存到 `output/<日期>/report.md`  
6) 读取 `output/<日期>/report.md` 的完整内容，将完整报告通过已配置通道发送给用户（可分条或附文档链接）。  

执行分析前请阅读本 Skill 的 **references/ANALYSIS_INSTRUCTIONS.md**。
