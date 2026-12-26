# Skills

每个技能占用一个一级子目录，目录名与 `SKILL.md` 中的 `name` 保持一致。新增技能后，在对应领域的 [pack.json](../packs/) 中登记，详见[新增和维护技能](../docs/skill-development.md)。

```text
skills/
└── <skill-name>/
    ├── SKILL.md        # 技能触发说明与执行步骤（必需）
    ├── scripts/        # 可选的配套脚本
    ├── references/     # 按需读取的参考资料
    └── assets/         # 生成产物用的模板和素材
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
