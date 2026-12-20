# agent-toolkit

个人跨项目 AI Agent 插件包，集中管理日常高频使用的 **Rules（规则）**、**Skills（技能）** 与 **Tools（工具脚本）**，支持通过安装脚本一键同步或软链到 Cursor、Claude Code 等不同工具目录，在多个项目间复用。

## 目录结构

```text
agent-toolkit/
├── manifest.json           # 插件清单与目标目录映射
├── rules/                  # 通用规则（编码规范、提交规范、工作流约束等）
│   ├── README.md
│   └── example-rule.md
├── skills/                 # 可复用技能（每个技能独立目录 + SKILL.md）
│   ├── README.md
│   └── example-skill/
│       └── SKILL.md
├── tools/                  # 常用脚本与 CLI 工具
│   └── README.md
└── scripts/
    ├── install.ps1         # Windows PowerShell 安装脚本
    └── install.sh          # macOS / Linux 安装脚本
```

## 快速安装

### Windows (PowerShell)

```powershell
# 默认同步到 Cursor 与 Claude Code（复制模式）
.\scripts\install.ps1

# 仅安装到 Cursor
.\scripts\install.ps1 -Target cursor

# 使用软链接模式（修改本仓库后立即生效，Windows 需开发者模式或管理员权限）
.\scripts\install.ps1 -Target all -Mode link
```

### macOS / Linux

```bash
chmod +x ./scripts/install.sh

# 默认同步到 Cursor 与 Claude Code（复制模式）
./scripts/install.sh

# 仅安装到 Cursor，使用软链接模式
./scripts/install.sh --target cursor --mode link
```

## 如何扩充内容

1. **新增 Rule**：在 `rules/` 下新增 `.md` 文件，参见 `rules/README.md`。
2. **新增 Skill**：在 `skills/<skill-name>/` 下新增 `SKILL.md` 及配套脚本/模板，参见 `skills/README.md`。
3. **新增 Tool**：将通用脚本或 CLI 工具放入 `tools/`，并在 `tools/README.md` 记录用法。
4. 更新完成后，重新运行安装脚本即可同步到本机各工具目录（使用 `link` 模式则无需重复执行）。
