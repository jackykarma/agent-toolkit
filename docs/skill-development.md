# 新增和维护技能

## 选择归属

先查看 [现有技能](../skills/) 和 [技能包](../packs/)。例如，中文润色适用于多个领域，可以放入 `core`。把口播稿拆成带景别和时长的分镜表，适合放入 `video`。

每个技能在 `skills/` 下只保存一份。多个领域可以在各自的清单中引用同一个技能。如果基础包已经收录了该技能，领域包通过 `dependencies` 引用 `core` 即可。

## 添加技能

以计划中的 `video-storyboard` 为例。

1. 创建 `skills/video-storyboard/SKILL.md`，按[技能格式](../skills/README.md)填写名称、触发场景与执行步骤。目录名与 `name` 保持一致。
2. 有分镜表模板时，放在该技能的 `assets/` 中，在 `SKILL.md` 中说明使用时机。专用脚本放在 `scripts/`，按需读取的资料放在 `references/`。
3. 在 [视频包清单](../packs/video/pack.json) 的 `skills` 数组中加入 `"video-storyboard"`，同步更新包内说明。
4. 用一段口播稿试跑，检查是否能根据原稿生成可拍摄的镜头安排，并确认模板和脚本路径可用。

## 维护包清单

| 字段 | 含义 |
| --- | --- |
| `name` | 包标识，与 `packs/` 下的目录名一致 |
| `displayName`、`description` | 中文名称与收录范围 |
| `version` | 技能包版本 |
| `dependencies` | 依赖的包标识，避免循环依赖 |
| `skills` | 本包直接收录的技能目录名，只登记已有 `SKILL.md` 的技能 |

当前安装脚本扫描 `skills/*/SKILL.md`，不会读取包清单。新建技能入口后，全量安装就会包含该技能。删除清单中的条目也不会卸载已安装的技能。
