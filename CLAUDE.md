# AGENTS.md — Codex CLI 入口

本仓库是一个 **Figma 设计技能包**。Codex 在本目录下工作时，应该把它当作 `figma-access` 技能加载。

## 主入口

完整工作流以仓库根目录 [`SKILL.md`](./SKILL.md) 为准。**先读它，再动手**。

下面是给 Codex 的执行要点摘要，遇到任何冲突以 `SKILL.md` 原文为准。

## 起手必做（每个会话）

按顺序执行：

1. 检查 `figma_editor` MCP 连接：调用 `figma_editor.get_connection_status`。
   - 期望 `connected: true && pluginConnected: true`。
   - 不通就停下，引导用户跑 `scripts/check_connection.sh` 或参考 `commands/faq.md`。
2. 如用户提供了 figma.com URL，调用官方 Figma MCP 的 `get_design_context` / `get_screenshot` 把现状读进上下文。
3. 不读 `assets/design.md` 不动笔；不选 `references/layouts.md` 里的版式不下手。

## 画图标准动作

```
意图 → 读环境 → 选风格 → 选版式 → 落画布 → 截图自检 → 迭代 → 走 checklist → 导出
```

写入画布只能用 `figma_editor` 的工具。读上下文优先用官方 Figma MCP。

要点：
- 颜色/字号/间距统一通过 `create_variable_collection` + `bind_variable` 落到 Figma 变量，不要写死 hex/px。
- 排版用 `set_auto_layout`，不用绝对坐标。
- 每完成一个区块调一次 `mcp__plugin_figma_figma__get_screenshot` 亲眼看效果。
- 完工前对照 `assets/checklist.md` 自检，没过的项必须修。

## 资源索引

- 工作流详解：`SKILL.md`
- 排错：`commands/faq.md`
- 安装详解：`scripts/install_guide.md`
- 设计系统主张：`assets/design.md`
- 自检清单：`assets/checklist.md`
- 版式与尺寸：`references/layouts.md`
- 技能优化：`commands/optimize.md`
- 模板沉淀：`commands/save_template.md`

## 失败约束

- `pluginConnected: false` 时不要硬调写入工具。
- 不要在没读 `assets/design.md` 的情况下自由发挥色板/字体。
- 不要跳过 `assets/checklist.md` 直接报"完成"。
- 不要在没截图自检的情况下宣称画完。
