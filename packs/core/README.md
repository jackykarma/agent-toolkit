# 基础技能包

[技能清单](pack.json)收录跨领域复用的能力。其他包通过 `dependencies` 引用 `core`，无需重复登记下列技能。

| 用途 | 技能 |
| --- | --- |
| 查找和安装技能 | [find-skills](../../skills/find-skills/SKILL.md) |
| 从第一性原理分析问题 | [first-principles-thinking](../../skills/first-principles-thinking/SKILL.md) |
| 润色中文文稿 | [humanizer-zh](../../skills/humanizer-zh/SKILL.md) |
| 绘制架构图和流程图 | [archify](../../skills/archify/SKILL.md) |
| 根据文档格式选择绘图方式 | [doc-diagrams](../../skills/doc-diagrams/SKILL.md) |
| 设计前端界面 | [frontend-design](../../skills/frontend-design/SKILL.md) |
| 生成独立 HTML 文档 | [html-document](../../skills/html-document/SKILL.md) |
| 制作和编辑演示文稿 | [pptx](../../skills/pptx/SKILL.md) |

调整归属时留意技能间的引用。`html-document` 使用 `frontend-design`、`doc-diagrams` 和 `humanizer-zh`，`doc-diagrams` 在 Markdown 场景中调用 `archify`。
