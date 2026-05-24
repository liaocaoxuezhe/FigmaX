# checklist.md — 完工前自检清单

宣称"完成"前，逐条对照。**没过的项必须改**，不要交付半成品。

每一项要么 ✅ 通过 / ⚠️ 接受偏差（注明理由）/ ❌ 未通过。出现任何 ❌ 都返工。

## A. 基础设施（务必）

- [ ] **A1. 连接健康**：`figma_editor.get_connection_status` 返回 `connected: true && pluginConnected: true`。
- [ ] **A2. 没丢命令**：操作过程中没出现 `pluginConnected: false` 报错；如果出现过，事后用 `find_nodes` 或 `get_page_structure` 验证目标节点确实存在。
- [ ] **A3. 截图核验**：调过 `mcp__plugin_figma_figma__get_screenshot` 至少一次，看到的画面与预期一致。

## B. 画布与结构

- [ ] **B1. 尺寸正确**：根 frame 的 `width × height` 与目标场景吻合（公众号封面 900×383 / 小红书 1080×1440 / A4 595×842pt 等，参考 `references/layouts.md`）。
- [ ] **B2. 安全边距**：核心内容距离画框边缘 ≥ 24-48px；不要顶到边。
- [ ] **B3. 自动布局**：所有列表 / 卡片 / 区块都用了 `set_auto_layout`，没有手算坐标。
- [ ] **B4. 节点命名**：关键节点 `name` 字段是人类可读的（"Hero/Title"，不是 "Frame 12"）。
- [ ] **B5. 图层结构清晰**：调 `figma_editor.get_page_structure` 看一眼，没有"幽灵节点"（重复、隐藏、空 frame）。

## C. 设计令牌

- [ ] **C1. 颜色不是写死的**：fill / stroke 都通过 `bind_variable` 绑定到颜色变量，没有零散 hex。
- [ ] **C2. 字号不是写死的**：标题/正文/标签的 fontSize 来自 Typography 变量（或至少在 `assets/design.md` 列出的字号阶梯里）。
- [ ] **C3. 圆角统一**：整张稿子的圆角值数量 ≤ 3 种，且都是 4 / 8 / 16 / 24 / 32 / pill 等系统值。
- [ ] **C4. 间距对齐网格**：相邻元素的 spacing 是 4 的倍数（4 / 8 / 12 / 16 / 24 / 32 / 48 / 64）。

## D. 排版

- [ ] **D1. 字体可用**：用到的字体都在 `figma_editor.list_available_fonts` 返回的列表里；中文字体有 `PingFang SC` / `Noto Sans SC` 这一类合理字体，不是回退到默认黑体。
- [ ] **D2. 中英文 fallback**：包含中文的文本节点的 fontFamily 链含中文字体在前。
- [ ] **D3. 文字不溢出**：调过 `read_node_properties` 看 height/width，文字没有截断/溢出。
- [ ] **D4. 行高合理**：中文段落 lineHeight 在 1.5-1.7 倍字号；英文段落在 1.3-1.5 倍。
- [ ] **D5. 层级清晰**：display > heading > body > caption 的字号对比足够（display 至少是 body 的 1.4 倍）。

## E. 视觉系统

- [ ] **E1. 不超过两种字体**：除非有明确意图。
- [ ] **E2. 不超过一种强调色**：辅以中性色阶梯。
- [ ] **E3. 留白足够**：区块之间垂直距离 48-96px；不是堆得满满的。
- [ ] **E4. 视觉重心明确**：扫一眼能找到主标题/主图，不是平均用力。
- [ ] **E5. 阴影克制**：除非风格需要，flat 派系阴影 ≤ `0 4px 10px rgba(0,0,0,.06)`。

## F. 图片素材

- [ ] **F1. 比例正确**：`set_image_fill` 的 `scaleMode` 不是默认 `FILL` 导致主体被裁切。人脸/产品主体完整可见。
- [ ] **F2. 分辨率足够**：导出尺寸 / 图片原始分辨率 ≥ 2x（避免模糊）。
- [ ] **F3. 没占位图**：没有"image-placeholder"、"todo"、Lorem ipsum 等没替换掉的占位内容。

## G. AI 痕迹清理（防烂大街）

- [ ] **G1. 不是紫蓝渐变 + 白底**。
- [ ] **G2. 标题不是 Inter / Roboto / Arial / system-ui**（除非客户/品牌指定）。
- [ ] **G3. 没有"AI dribbble 风"几何装饰**：抽象色块、毛玻璃光晕、3D 渐变球。
- [ ] **G4. 文案不是 GPT 套话**："unleash your potential" / "redefine the future" / "powered by AI" 之类。

## H. 可复用性

- [ ] **H1. 关键元素已组件化**：复用 ≥ 2 次的卡片/按钮做成 `create_component` + 多次 `create_component_instance`。
- [ ] **H2. 设计系统页**：变量集合在专门的"Tokens"或"Design System"页里，便于交接。

## I. 交付

- [ ] **I1. 关键 nodeId 已记录**：本轮创建/修改的根节点 ID 已发给用户，方便 ta 继续追加修改。
- [ ] **I2. 导出件齐全**（如需要）：用 `export_as_image` 出了用户要的格式（PNG/JPG/SVG/PDF）。
- [ ] **I3. 摘要清楚**：给用户回复"创建了什么 + 关键决策（颜色/字体/版式选择的理由）+ 下一步建议"。

## J. 反例（最近一次出过问题，留作记忆）

> 留给用户/Agent 在 `commands/optimize.md` 流程里自己往里加：每次返工的具体踩坑，记下来下次别犯。

例：
- ❌ 用了 `Inter` 作为中文标题字体 → 中文字回退到 macOS 默认 Helvetica，丑。下次提前 `list_available_fonts` 确认。
- ❌ 公众号封面写死 `width: 900, height: 400`，应是 383。下次先查 `references/layouts.md`。

---

**通过这份清单不代表"一定好看"，但通过不了一定不能交付。**
