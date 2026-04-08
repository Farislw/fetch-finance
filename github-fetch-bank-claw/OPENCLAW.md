# OpenClaw（clawdbot）加载说明

本目录为 **bank-sd-pm-insight** 技能包，已与 OpenClaw 官方文档中的 Skill 约定对齐：

- 根目录包含 **`SKILL.md`**（YAML frontmatter 含 `name`、`description`、`metadata.clawdbot`）。
- **禁止** frontmatter 行首多余缩进，否则可能导致技能加载失败。

## 技能目录加载顺序（参考官方文档）

OpenClaw 按优先级从以下位置加载技能：

1. **工作区下的 `skills/`**（优先级最高）
2. **`~/.clawdbot/skills/`**（用户级）
3. 内置技能（最低）

常见错误：把技能放在 `~/clawd/skills/` 而实际应使用 **`~/.clawdbot/skills/`**，或通过配置指定目录。

## 方式 A：放到用户技能目录（推荐）

将本文件夹 **整体复制或符号链接** 到 `~/.clawdbot/skills/` 下，例如文件夹名为 `bank-sd-pm-insight` 或 `github-fetch-bank-claw`（与 `SKILL.md` 中 `name: bank-sd-pm-insight` 可不同，以目录名为准即可）：

- Windows 用户目录示例：`C:\Users\<用户名>\.clawdbot\skills\github-fetch-bank-claw\`
- 确保该目录下直接可见 `SKILL.md`。

然后重启网关（若使用 CLI）：

```bash
clawdbot gateway restart
```

查看是否加载成功：

```bash
clawdbot skills list
```

## 方式 B：放在当前工作区的 `skills/`

在 **你的业务项目根目录**（生成 `data/`、`output/` 的工作区）下创建 `skills` 文件夹，将本目录复制或链接为子目录，例如：

```text
你的项目/
├── skills/
│   └── github-fetch-bank-claw/
│       ├── SKILL.md
│       ├── references/
│       └── ...
├── data/
└── output/
```

分析时仍在 **项目根** 读写 `data/` 与 `output/`；Skill 路径用于读取 `references/` 与运行 `scripts/`。

## 方式 C：在 clawdbot.json 中指定自定义技能目录

若希望技能留在固定盘符路径（例如 `D:\skill\github-fetch-bank-claw`），可在配置中设置 `skills.dir` 与条目开关（字段名以你本机 `clawdbot` 版本为准，以下为示意）：

```json
{
  "skills": {
    "dir": "D:/skill",
    "entries": {
      "github-fetch-bank-claw": {
        "enabled": true
      }
    }
  }
}
```

此时要求 `D:/skill/github-fetch-bank-claw/SKILL.md` 存在。具体键名请以 `clawdbot config get skills.dir` 或官方文档为准。

## 定时分析（Cron）

抓取仍由系统 cron / 任务计划或 `run_daily.sh` 完成；**分析阶段**在 OpenClaw 里配置定时任务时，可直接复制 `references/openclaw-cron-task.md` 中的任务文案，并把「项目根」换成你的业务工作区根路径。

## 故障排查

| 现象 | 建议 |
|------|------|
| 技能未出现 | 确认目录名与 `SKILL.md` 位置；检查 `skills.dir`；执行 `clawdbot skills list` |
| 加载报错 | 检查 `SKILL.md` 顶部 `---` 与 YAML 缩进；勿在 frontmatter 行首加空格 |
| 工具/技能中途消失 | 官方文档建议重启 `clawdbot gateway` 或缩短会话 |
