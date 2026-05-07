# 安装详解

本指南帮你把 `liaocao-figma-skill` 跑起来。完成后你就能在 Claude Code / Cursor / Codex 里聊天指挥 Figma 画稿。

## 0. 总览

要安装三件东西：

| 组件 | 作用 | 安装在哪 |
| --- | --- | --- |
| **Figma 桌面应用** | 真正的画布 | 你的电脑（Mac/Win/Linux） |
| **figma_editor 插件** | 让 MCP 能写画布 | Figma 桌面端的开发者插件位置 |
| **figma_editor MCP + Figma 官方 MCP** | AI 客户端调用的桥 | AI 客户端的 MCP 配置 |
| **本 Skill** | 让 AI 知道怎么用上面这些 | Skill / Rules / AGENTS.md |

## 1. Figma Desktop App

下载：https://www.figma.com/downloads/

> 浏览器版无法导入未发布插件，必须用桌面端。

## 2. figma_editor（写画布）

### 2.1 拉代码

```bash
git clone https://github.com/liaocaoxuezhe/figma_editor.git
cd figma_editor
```

### 2.2 装插件到 Figma

仓库里 `figma-plugin/` 目录已经预编译，无需自己 build：

1. 打开 Figma 桌面端，随便打开一个设计文件。
2. 顶部菜单 **Plugins → Development → Import plugin from manifest…**。
3. 选 `figma_editor/figma-plugin/manifest.json`。
4. 在 **Plugins → Development** 下能看到一个叫 `figma_editor` 的插件。
5. 点击它，会在 Figma 里弹出一个小面板。**保持这个面板开着**，关掉就断开了。

### 2.3 把 MCP 加到你用的 AI 客户端

JSON 配置统一格式（推荐用 npx，自动拉最新版）：

```json
{
  "mcpServers": {
    "figma_editor": {
      "command": "npx",
      "args": ["-y", "figma_editor"]
    }
  }
}
```

写到对应客户端的位置：

- **Claude Code**：`~/.claude/settings.json`（全局）或项目根的 `.mcp.json`。
- **Cursor**：`~/.cursor/mcp.json`，或在 **Settings → MCP → Add new global MCP server** 里加。
- **Codex**：`~/.codex/config.toml`（用 `[mcp_servers.figma_editor]` 段），或 `~/.codex/mcp.json`。

Codex 的 TOML 格式：

```toml
[mcp_servers.figma_editor]
command = "npx"
args = ["-y", "figma_editor"]
```

> 想跑本地 build 而不是 npx 远端：进 `figma_editor/` 跑 `npm run setup`，再把 command 改成
> `node`，args 改成 `["/绝对路径/figma_editor/mcp-server/dist/server.js"]`。

### 2.4 配置端口（可选）

默认 `FIGSOR_PORT=3055`。多个 AI 客户端共用一个 Figma 插件时：第一个启动的 MCP 进程占用端口当 hub，后启动的自动作为 proxy 接进来。所有客户端的命令通过 hub 串行队列发给插件，互不冲突。

如果 3055 被别的程序占了，全部客户端都得改成同一个新端口：

```json
{
  "mcpServers": {
    "figma_editor": {
      "command": "npx",
      "args": ["-y", "figma_editor"],
      "env": { "FIGSOR_PORT": "3056" }
    }
  }
}
```

## 3. Figma 官方 MCP（读画布）

Figma 官方提供一个 MCP，用于读取设计上下文。Claude Code 用户可以通过自带的插件市场安装，或参考 https://www.figma.com/developers 的最新文档。

最少需要的工具：
- `get_design_context` — 给 fileKey/nodeId，返回代码 + 截图 + 设计令牌提示
- `get_screenshot` — 给 fileKey/nodeId，返回画布缩略图
- `get_metadata` — 文件元数据
- `get_variable_defs` — 已有变量定义

## 4. 本 Skill

### 4.1 直接放进项目（最快）

把 `liaocao-figma-skill/` 整个目录放到任意位置：

- Claude Code：放进项目根，`.claude/skills/figma-access/` 会被自动识别。
- Cursor：放进项目根，`.cursor/rules/figma-access.mdc` 会被自动加载。
- Codex：放进项目根，`AGENTS.md` 会被自动读到。

### 4.2 打包成 .skill 分发

如果有 [skill-creator](https://github.com/anthropics/...)（Anthropic 官方 skill 工具）：

```bash
# 验证 + 打包
python /path/to/skill-creator/scripts/package_skill.py /path/to/liaocao-figma-skill
```

会生成 `liaocao-figma-skill.zip`，分发给其他用户解压使用。

### 4.3 装进全局

- Claude Code：把 `.claude/skills/figma-access/` 复制到 `~/.claude/skills/figma-access/`。
- Cursor：把 `.cursor/rules/figma-access.mdc` 复制到 `~/.cursor/rules/figma-access.mdc`。
- Codex：用户级别的 `AGENTS.md` 通常在 `~/.codex/` 下，参考 Codex 文档。

## 5. 验证

### 5.1 跑自检脚本

```bash
cd liaocao-figma-skill
./scripts/check_connection.sh
```

期望最后输出 `全部检查通过`。

### 5.2 让 AI 实测

打开 Figma 桌面端 → Plugins → Development → figma_editor，确保面板开着。

然后在 AI 客户端里发：

```
帮我用 figma_editor 检查一下连接状态。
```

期望它调用 `figma_editor.get_connection_status` 并返回：

```json
{
  "mode": "hub" 或 "proxy",
  "connected": true,
  "pluginConnected": true
}
```

### 5.3 画一笔

```
在 Figma 里创建一个 1080×1440 的小红书封面画框，
背景纯白，正中间放一行黑色大字"Hello Figma"。
```

如果 30 秒内画布上出现这个画框，安装成功。

## 6. 卸载

- Figma 插件：在 Figma 里 **Plugins → Development → Manage plugins in development** 里移除。
- MCP：从 AI 客户端的 mcp.json/config.toml 里删掉 `figma_editor` 条目。
- 本 Skill：删除 `.claude/skills/figma-access/`、`.cursor/rules/figma-access.mdc`、`AGENTS.md`。

## 7. 出问题怎么办

看 `commands/faq.md` 或在 AI 客户端里说 `/faq` 触发排错流程。
