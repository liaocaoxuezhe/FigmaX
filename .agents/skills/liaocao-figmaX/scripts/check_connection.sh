#!/usr/bin/env bash
# check_connection.sh — 检查 figma_editor MCP 与 Figma 桌面端插件的连通状况
#
# 不调用 MCP 协议本身（那需要在 AI 客户端里发起）。这个脚本聚焦在用户
# 本机环境层面：Figma 桌面端有没有装、figma_editor 端口有没有占用、
# Node 版本够不够、npx 能不能拉到 figma_editor 包。
#
# 用法：
#   ./scripts/check_connection.sh
#
# 退出码：
#   0  — 全部通过
#   1  — 有警告（不致命，但可能影响体验）
#   2  — 有错误（必须解决才能开始用）

set -u

PORT="${FIGSOR_PORT:-3055}"
ERRORS=0
WARNINGS=0

color_red()   { printf "\033[31m%s\033[0m" "$1"; }
color_green() { printf "\033[32m%s\033[0m" "$1"; }
color_yellow(){ printf "\033[33m%s\033[0m" "$1"; }
color_dim()   { printf "\033[2m%s\033[0m" "$1"; }

ok()   { printf "  [%s] %s\n" "$(color_green OK)" "$1"; }
warn() { printf "  [%s] %s\n" "$(color_yellow WARN)" "$1"; WARNINGS=$((WARNINGS+1)); }
err()  { printf "  [%s] %s\n" "$(color_red FAIL)" "$1"; ERRORS=$((ERRORS+1)); }
info() { printf "  %s\n" "$(color_dim "$1")"; }

section() { printf "\n%s\n" "$1"; }

section "1. 操作系统与终端"
case "$(uname -s)" in
  Darwin) ok "macOS 终端检测通过";;
  Linux)  ok "Linux 终端检测通过";;
  MINGW*|MSYS*|CYGWIN*) warn "Windows 终端检测通过；原生 PowerShell 用户建议改用项目中的 .ps1 替代脚本（待补）";;
  *) warn "未识别的操作系统：$(uname -s)";;
esac

section "2. Figma 桌面端"
if [ "$(uname -s)" = "Darwin" ]; then
  if [ -d "/Applications/Figma.app" ] || [ -d "$HOME/Applications/Figma.app" ]; then
    ok "找到 Figma Desktop 应用"
  else
    err "未找到 Figma Desktop。请到 https://www.figma.com/downloads/ 下载（不能用浏览器版）"
  fi
elif [ "$(uname -s)" = "Linux" ]; then
  if command -v figma-linux >/dev/null 2>&1 || [ -d "/opt/figma-linux" ]; then
    ok "找到 figma-linux"
  else
    warn "未在常见路径检测到 Figma；如果你装在自定义路径请忽略本项"
  fi
else
  info "Windows 用户请确认 Figma Desktop 已安装"
fi

section "3. Node.js 与 npx"
if command -v node >/dev/null 2>&1; then
  NODE_VERSION="$(node -v)"
  NODE_MAJOR="${NODE_VERSION#v}"; NODE_MAJOR="${NODE_MAJOR%%.*}"
  if [ "$NODE_MAJOR" -ge 18 ] 2>/dev/null; then
    ok "Node ${NODE_VERSION}（>= 18）"
  else
    err "Node ${NODE_VERSION} 太老，figma_editor 需要 Node ≥ 18。请升级 Node（推荐 nvm）"
  fi
else
  err "未检测到 Node.js。请安装 Node ≥ 18（推荐 https://nodejs.org/ 或 nvm）"
fi

if command -v npx >/dev/null 2>&1; then
  ok "npx 可用"
else
  err "未检测到 npx（一般随 Node 一起安装）"
fi

section "4. figma_editor 包可达性"
if command -v npm >/dev/null 2>&1; then
  if npm view figma_editor version >/dev/null 2>&1; then
    REMOTE_VERSION="$(npm view figma_editor version 2>/dev/null)"
    ok "npm registry 上 figma_editor 可拉取（最新版 ${REMOTE_VERSION}）"
  else
    warn "无法从 npm registry 拉取 figma_editor。检查网络或 npm 镜像"
  fi
else
  warn "未检测到 npm，跳过远端检查"
fi

section "5. WebSocket 端口 ${PORT}"
if command -v lsof >/dev/null 2>&1; then
  if lsof -i ":${PORT}" >/dev/null 2>&1; then
    PROCESS_INFO="$(lsof -i ":${PORT}" -F p 2>/dev/null | head -1 | sed 's/^p//')"
    ok "端口 ${PORT} 已被占用（PID ${PROCESS_INFO}）——通常意味着 figma_editor hub 已在运行"
    info "如果是其它进程占用，需要换 FIGSOR_PORT 或先终止它"
  else
    ok "端口 ${PORT} 空闲。第一个启动的 MCP 客户端会接管它作为 hub"
  fi
elif command -v ss >/dev/null 2>&1; then
  if ss -lnt "( sport = :${PORT} )" 2>/dev/null | grep -q ":${PORT}"; then
    ok "端口 ${PORT} 已被占用"
  else
    ok "端口 ${PORT} 空闲"
  fi
else
  warn "未检测到 lsof / ss，跳过端口检查"
fi

section "6. AI 客户端配置（启发式）"
HAS_ANY_CONFIG=0

if [ -f "${HOME}/.claude/settings.json" ] && grep -q "figma_editor" "${HOME}/.claude/settings.json" 2>/dev/null; then
  ok "Claude Code 全局 settings.json 引用了 figma_editor"
  HAS_ANY_CONFIG=1
fi

if [ -f "${HOME}/.cursor/mcp.json" ] && grep -q "figma_editor" "${HOME}/.cursor/mcp.json" 2>/dev/null; then
  ok "Cursor mcp.json 引用了 figma_editor"
  HAS_ANY_CONFIG=1
fi

if [ -f "${HOME}/.codex/config.toml" ] && grep -q "figma_editor" "${HOME}/.codex/config.toml" 2>/dev/null; then
  ok "Codex config.toml 引用了 figma_editor"
  HAS_ANY_CONFIG=1
elif [ -f "${HOME}/.codex/mcp.json" ] && grep -q "figma_editor" "${HOME}/.codex/mcp.json" 2>/dev/null; then
  ok "Codex mcp.json 引用了 figma_editor"
  HAS_ANY_CONFIG=1
fi

if [ "$HAS_ANY_CONFIG" -eq 0 ]; then
  warn "未在 Claude Code / Cursor / Codex 的常见配置文件里检测到 figma_editor。参考 scripts/install_guide.md 配置一份"
fi

section "7. 总结"
if [ "$ERRORS" -gt 0 ]; then
  printf "  %s 错误项 %d 个，必须先解决。\n" "$(color_red ✗)" "$ERRORS"
fi
if [ "$WARNINGS" -gt 0 ]; then
  printf "  %s 警告项 %d 个，不致命但建议留意。\n" "$(color_yellow !)" "$WARNINGS"
fi
if [ "$ERRORS" -eq 0 ] && [ "$WARNINGS" -eq 0 ]; then
  printf "  %s 全部检查通过。下一步：\n" "$(color_green ✓)"
  printf "    1. 打开 Figma Desktop App，新建或打开一个设计文件\n"
  printf "    2. Plugins → Development → figma_editor，让插件面板保持打开\n"
  printf "    3. 在 AI 客户端里说：\"用 figma_editor 检查连接状态\"\n"
fi

if [ "$ERRORS" -gt 0 ]; then exit 2; fi
if [ "$WARNINGS" -gt 0 ]; then exit 1; fi
exit 0
