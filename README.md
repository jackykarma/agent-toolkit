# jacky-skills

个人 AI 技能仓库。每个技能在 [skills/](skills/) 下维护一份，按使用场景编入 [packs/](packs/) 中的一个或多个技能包。

## 技能包

| 技能包 | 范围 | 依赖 | 直接收录 |
| --- | --- | --- | --- |
| [基础](packs/core/README.md) · `core` | 思考、技能发现、中文润色、绘图、设计、文档制作 | 无 | 8 |
| [产品需求开发](packs/product/README.md) · `product` | 需求、设计、开发、测试与验收 | `core` | 0 |
| [股票投资](packs/investing/README.md) · `investing` | 公司研究、财报、估值与复盘 | `core` | 0 |
| [学习成长](packs/learning/README.md) · `learning` | 学习规划、精读、知识整理与自测 | `core` | 0 |
| [视频制作](packs/video/README.md) · `video` | 选题、脚本、分镜、剪辑与发布 | `core` | 0 |

每个包的 `pack.json` 记录技能清单及依赖。当前四个领域包已建好目录，专属技能会按需添加。

## 目录结构

```text
jacky-skills/
├── AGENTS.md                 # 本仓库的维护约定
├── README.md
├── manifest.json             # 安装目标和目录映射
├── packs/                    # 每个包包含 pack.json 和 README.md
│   ├── core/
│   ├── product/
│   ├── investing/
│   ├── learning/
│   └── video/
├── skills/                   # 技能实现
│   └── <skill-name>/
│       └── SKILL.md
├── tools/                    # 跨技能共享的工具
├── scripts/                  # 仓库管理和安装脚本
│   ├── install.ps1
│   └── install.sh
└── docs/                     # 维护文档
    └── skill-development.md
```

## 安装

当前脚本全量安装 `skills/` 下含有 `SKILL.md` 的一级目录，暂不支持按包安装。默认复制到 `~/.cursor/skills` 和 `~/.claude/skills`。**安装会替换目标中的同名技能目录**，请先保存其中的本地修改。

### Windows PowerShell

```powershell
# 全量复制到 Cursor 和 Claude Code
.\scripts\install.ps1

# 只为 Cursor 创建符号链接
.\scripts\install.ps1 -Target cursor -Mode link
```

Windows 创建符号链接可能需要启用开发者模式或使用管理员权限。

### macOS / Linux

```bash
# 全量复制到 Cursor 和 Claude Code
bash scripts/install.sh

# 只为 Claude Code 创建符号链接
bash scripts/install.sh --target claude --mode link
```

目标可选 `all`、`cursor`、`claude`，模式可选 `copy`、`link`。复制模式下更新技能后需要重新安装。链接模式下修改已有技能会直接生效，新增技能后需要重新运行脚本。

## 扩展仓库

参阅[新增和维护技能](docs/skill-development.md)，了解如何编写技能、选择归属和更新包清单。通用脚本与 CLI 工具的用法记录在 [tools/README.md](tools/README.md)。
