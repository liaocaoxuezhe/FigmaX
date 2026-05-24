# layouts.md — Figma 常用版式与尺寸

按用户需求挑一个。每个模板写明：**用途 → 画布尺寸 → 推荐版式 → 关键 figma_editor 调用顺序**。

直接 `Cmd/Ctrl+F` 搜：`公众号` / `小红书` / `海报` / `Web` / `移动` / `信息卡` / `PPT` / `品牌` 等关键字快速定位。

---

## 1. 公众号封面（首图）

### 1.1 通栏首图（横版）

- **画布**：`900 × 383 px`（公众号文章首图官方推荐）
- **风格定位**：信息密度中等。需要在小尺寸下让标题清晰。
- **版式要点**：
  - 标题占满左半边或上 2/3。
  - 副标题/作者放右下或下方一行。
  - 字号建议：主标题 60-80，副标题 22-28。
  - 安全边距 ≥ 32px。
- **调用顺序**：

```
1. create_frame(width=900, height=383, name="WeChat Cover Hero")
   set_auto_layout(direction="HORIZONTAL", padding=40, gap=24)
2. create_frame(name="Left/Title", layoutAlign="STRETCH", layoutGrow=1)
   create_text(text="主标题", fontSize=72, fontWeight=800)
   create_text(text="副标题/期号", fontSize=20, opacity=.6)
3. create_frame(name="Right/Visual", width=300)
   set_image_fill(...) 或 create_svg_node(...)
4. export_as_image(format="PNG", scale=2)
```

### 1.2 多图 9:16（次图）

- **画布**：`383 × 383 px`（方图 1:1）或 `900 × 500 px` 自定义
- **用途**：文章正文里的 section 分隔图、配图。

---

## 2. 小红书

### 2.1 标准封面

- **画布**：`1080 × 1440 px`（3:4，最常用）
- **风格定位**：信息密度高，标题大、对比强、能拿手机扫一眼。
- **版式要点**：
  - 顶部 200-300px 留给品牌/作者。
  - 中间 800-1000px 给主视觉 + 主标题。
  - 底部 200-300px 留给副文案 / hashtag。
  - 主标题字号 96-160，让远看也能读到。
- **调用顺序**：

```
1. create_frame(width=1080, height=1440, name="XHS Cover")
   set_auto_layout(direction="VERTICAL", padding=64, gap=40)
2. create_frame(name="Header", height=120) → 品牌 / 作者头像
3. create_frame(name="Main", layoutGrow=1)
   create_text(text="主标题", fontSize=120, fontWeight=900)
   create_rectangle(...) 或 set_image_fill(...) 作为主视觉
4. create_frame(name="Footer", height=160)
   create_text(text="#话题 #话题", fontSize=28, opacity=.5)
```

### 2.2 长图正文

- **画布**：`1080 × 1920 px`（9:16）或 `1080 × N`（任意长度）
- **用途**：知识卡片、教程图、长 quote。
- **要点**：字数多用 28-32px 字号、行高 1.6、段落间距 24px。

### 2.3 信息卡 9 宫格

- **画布**：每张 `1080 × 1080 px`，共 9 张
- **要点**：每张一个核心信息点。统一品牌色 + 角标编号。

---

## 3. 海报

### 3.1 A4 竖版

- **画布**：`595 × 842 pt`（72dpi）= `1240 × 1748 px`（150dpi）= `2480 × 3508 px`（300dpi 印刷级）
- **用途**：活动海报、宣传单页。
- **版式要点**：
  - 黄金分割：标题区 / 主视觉区 / 信息区比例 1:1.618。
  - 印刷出血位 3mm（如做印刷版需要画 `1252 × 1772 px`）。

### 3.2 横版广告位

- **画布**：`1920 × 1080 px`（16:9）/ `1500 × 500 px`（推特 banner）/ `1280 × 720 px`（YouTube 缩略图）

### 3.3 大字号海报（极简）

- **画布**：自定义，常用 `1200 × 1600 px`
- **要点**：
  - 一句话占画面 60%-80%。
  - 背景纯色或低噪点。
  - 字体选 `Anton` / `Bebas Neue` / `Source Han Serif`。

---

## 4. 社交媒体

| 平台 | 类型 | 尺寸 |
| --- | --- | --- |
| 微信朋友圈 | 单图 | `1080 × 1080` 或 `1080 × 1440` |
| 微博 | 长图 | `900 × N` |
| Twitter/X | Header | `1500 × 500` |
| Twitter/X | Post 图 | `1600 × 900` |
| Instagram | Square | `1080 × 1080` |
| Instagram | Portrait | `1080 × 1350` |
| Instagram | Story | `1080 × 1920` |
| LinkedIn | Banner | `1584 × 396` |
| YouTube | Thumbnail | `1280 × 720` |
| Bilibili | 封面 | `1146 × 717` |

---

## 5. Web 落地页 mockup

### 5.1 桌面 Hero 区

- **画布**：`1440 × 900 px`（设计稿默认）/ `1920 × 1080 px`（大屏）
- **结构**：
  ```
  ┌──────────── Header (height: 72-88) ────────────┐
  │ Logo          Nav            CTA               │
  ├─────────────── Hero (min-height: 600) ─────────┤
  │           Big title (display)                  │
  │           Subtitle                             │
  │           [ Primary CTA ]  [ Secondary ]       │
  │           (visual / mockup)                    │
  └────────────────────────────────────────────────┘
  ```
- **figma_editor 调用**：

```
create_frame(width=1440, height=900, name="Landing/Hero")
  set_auto_layout(direction="VERTICAL", gap=0, padding=0)
  ├── create_frame(name="Header", height=80)
  │     set_auto_layout(direction="HORIZONTAL", padding=[24,32], counterAxisAlignItems="CENTER")
  └── create_frame(name="Hero", layoutGrow=1)
        set_auto_layout(direction="VERTICAL", gap=24, padding=[120,96], counterAxisAlignItems="CENTER")
        create_text(text="Headline", fontSize=64, fontWeight=700)
        create_text(text="Subtitle", fontSize=20, opacity=.6)
        create_frame(name="CTAs") with two buttons
```

### 5.2 完整页骨架

```
Header  →  Hero  →  Features (3-col grid)  →  Showcase  →  Testimonials  →  FAQ  →  Final CTA  →  Footer
```

每个 section vertical padding 取 `96 / 120 / 160`。

---

## 6. 移动端 UI

### 6.1 iOS 标准

- **画布**：`375 × 812 px`（iPhone 11 Pro 系列尺寸）/ `390 × 844 px`（iPhone 14）
- **安全区**：顶部状态栏 44px，底部 home indicator 34px。
- **触摸目标**：最小 44 × 44 px。

### 6.2 Android 标准

- **画布**：`360 × 780 dp`（Material 3 默认）
- **触摸目标**：最小 48 × 48 dp。

### 6.3 常用版式

- 列表页：Header 56px → Search 64px → List 16px gap。
- 详情页：Hero 图（高度 = 屏宽 0.6） → Title → Body → Bottom Action。
- Tab Bar：底部 80px，4-5 个 tab。

---

## 7. 信息卡（Editorial Card）

### 7.1 编辑式信息卡（密度高，扫读）

- **画布**：常见比例 `3:4` / `4:3` / `1:1` / `16:9` / `9:16` / `2.35:1` / `3:1` / `5:2`
- **结构**：
  ```
  ┌─────────────────────────────┐
  │ Label                       │ ← 标签 / 编号
  │                             │
  │ MAIN TITLE                  │ ← 主标题（display）
  │ Sub-title / one liner       │ ← 副标题
  │                             │
  │ • Point 1                   │
  │ • Point 2  (high density)   │ ← 多个信息块
  │ • Point 3                   │
  │                             │
  │ Footer / source / brand     │
  └─────────────────────────────┘
  ```
- **要点**：
  - 标题与正文使用强对比。
  - 颜色 ≤ 3 块（背景 + 文字 + 强调）。
  - 边距生成节奏：上下大、左右中、内部块小。

---

## 8. PPT / 演示稿

- **画布**：`1920 × 1080 px`（16:9 标准）/ `1280 × 720 px`（轻量）
- **结构**：标题页 + 章节页 + 内容页（一页一观点）+ 收尾页。
- **要点**：内容页留 ≥ 35% 白；标题字号 ≥ 56px。

---

## 9. 品牌 / Logo Lockup

- **画布**：`800 × 600 px`（横版 logo + 副标）
- **结构**：logo + 标准间距 + wordmark + 标语，水平居中或左对齐。
- **要点**：保护区域 = logo 高度 × 0.5，禁压字。

---

## 10. 通用调用模板（Auto Layout 起手式）

最常用的"先骨架后填充"模板：

```
1. createPage(name="Design") → 切到工作页
2. create_frame(width=W, height=H, name="Root")
   set_auto_layout(
     direction="VERTICAL",
     primaryAxisSizing="FIXED",
     counterAxisSizing="FIXED",
     padding=[topPadding, rightPadding, bottomPadding, leftPadding],
     gap=sectionGap
   )
3. 循环创建子 frame 作为 section：
   for each section in plan:
     create_frame(name=section.name, height=section.height, layoutAlign="STRETCH")
     set_auto_layout(...)
     ... 填充内容 ...
4. 每完成一个 section：
   mcp__plugin_figma_figma__get_screenshot(nodeId=section.id)
   核对效果，必要时 modify_node 调整
```

---

## 11. 怎么选

| 用户想要的产物 | 去看哪一节 |
| --- | --- |
| 公众号文章首图 | §1 |
| 小红书封面/笔记 | §2 |
| 印刷海报、活动单页 | §3 |
| Twitter/Instagram/LinkedIn 配图 | §4 |
| 落地页设计稿 | §5 |
| App 界面 mockup | §6 |
| 信息密度高的科普卡 | §7 |
| 演示稿/PPT 单页 | §8 |
| 品牌 logo 排列 | §9 |

不在表里？退回 `assets/design.md` 先定调风格，再用 §10 的模板自由发挥。
