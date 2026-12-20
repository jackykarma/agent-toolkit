# Skills

本目录存放可复用的 Agent Skills。每个 Skill 占一个独立子目录，至少包含一个 `SKILL.md`：

```text
skills/
└── <skill-name>/
    ├── SKILL.md        # 技能触发说明与执行步骤（必需）
    ├── scripts/        # 可选：配套脚本
    └── references/     # 可选：参考模板或文档
```

## `SKILL.md` 基本格式

```markdown
---
name: your-skill-name
description: 一句话说明该技能的用途与触发时机
---

# 技能标题

## 适用场景
...

## 执行步骤
1. ...
2. ...
```
