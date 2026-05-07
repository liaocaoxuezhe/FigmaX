---
name: getwebdesign.top Design System
version: 1.0.0
last_updated: 2026-05-03
author: https://getwebdesign.top
---

# Design Thinking
Before coding, understand the context and define a bold aesthetic direction:
- **Purpose**: What problem does this interface solve? Who is using it?
- **Style**: Choose an extreme style: minimalism, maximalism, retro-futurism, organic/natural, luxury/artisanal, playful/toy-like, magazine/editorial, raw/rough, art deco/geometric, soft pastel, industrial/practical, etc. There are many styles to choose from. You can draw inspiration from them, but ensure your design truly aligns with the selected aesthetic direction.
- **Constraints**: Technical requirements (frameworks, performance, accessibility).
- **Differentiation**: What makes it memorable? What one thing will people remember?
**Key**: Choose a clear conceptual direction and execute it precisely. Both bold maximalism and refined minimalism are viable — the key is intention, not intensity.
## Aesthetic Default Settings
- Start with composition, not components.
- Prioritize full-bleed hero images or full-canvas visual anchors.
- Make the brand or product name the most prominent text.
- Keep copy concise for quick scanning.
- Use white space, alignment, scaling, cropping, and contrast before adding borders.
- Default constraint system: no more than two fonts and one accent color.

# Overall Atmosphere
## Design System
### 1. Core Style
Dark cyber-SaaS aesthetic combining deep void backgrounds with indigo glow accents and layered glassmorphism. The design emphasizes technical precision through monospace code previews and structured grid layouts while maintaining elegance via serif display typography.

### 2. Color Palette
Deep black-to-charcoal base backgrounds with subtle grid texture overlays. Primary accents range from indigo-300 (soft glow) to indigo-600 (solid actions). Text hierarchy uses white at 90%, 60%, and 40% opacity levels. Borders consistently use white/10 for subtle separation.

### 3. Font Stack
Serif typeface for editorial headlines (font-serif class) creating contrast against the technical UI. Sans-serif for navigation and body. Monospace for code blocks, badges, and metadata labels. Uppercase tracking-widest (0.18em) for eyebrow labels and section identifiers.

### 4. Texture
Subtle grid pattern overlays on dark sections create depth. Glassmorphism achieved via translucent white backgrounds (white/[0.04] to white/[0.055]) combined with backdrop-blur and 1px white/10 borders. Indigo glow effects (indigo-glow class) applied to icon containers using box-shadow.

### 5. Motion Design
Micro-interactions use transition-colors with 150ms duration. Interactive elements shift border colors to indigo-300/35 on hover. Group-hover translate-x effects on link arrows. Smooth accordion expand/collapse for FAQ sections.

## Component Guidelines
### Button
Primary: Solid indigo-600 background, white text, rounded-full, px-6 py-3. Secondary: Transparent with white/10 border, white text. Tertiary (Language): Segmented pill switcher with active state filled indigo.
### Card
Glass-panel: bg-white/[0.035], border border-white/10, backdrop-blur-md, rounded-lg. Featured state: Solid indigo-600 background replacing glass.
### Navigation
Fixed positioning (top-0), z-50, transition-all for scroll effects. Contains logo (icon + text), horizontal link list, language toggle, and primary CTA.
### Typography
Eyebrow: text-[11px], uppercase, tracking-[0.18em], text-white/42. Headlines: font-serif, font-light, sizes ranging from text-4xl to text-[72px]. Body: text-sm to text-base, leading-relaxed, text-white/60.

## Distinctive Element Few-shot Examples

### 1. Hero Section with Glass Product Mockup
**Purpose:** Immediate product visualization demonstrating the core value proposition through a realistic browser extension interface preview with live tab switching.
**Evidence:** distinctiveCandidates shows `div.glass-panel.overflow-hidden` containing "LinearVercelStripe" tabs and split-screen mockup with "网页截图" and "DESIGN.md" sections. Screenshots confirm this is the central focal point below CTAs.
**Visual Rules:**
- Layout: Centered flex column with max-width container. Content stacks: badge → h1 → subtitle → button group → mockup. Mockup uses two-column grid (screenshot preview left, markdown code right).
- Color: Deep black background with subtle grid. Mockup container uses glassmorphism (translucent dark with blur). Active tab uses white text, inactive uses white/40.
- Typography: Hero headline uses serif font with gradient-text span for emphasis. Mockup code uses monospace font.
- Spacing: Large vertical rhythm with pt-16 padding top. Generous gap (gap-6) between text elements and mockup.
- Radius / border / shadow: Mockup container has rounded corners (rounded-lg), border-white/10, and heavy shadow with indigo glow emanating from behind.
- Motion: Tab switching content (implied by button list), stream output animation for code generation.
**Recreation Prompt:**
> Create a dark-themed SaaS hero section with a deep black background and subtle grid texture. Center a serif headline with gradient text treatment. Below, place two CTAs (primary purple rounded-full, secondary outline). The focal point is a large glassmorphism panel below containing a browser mockup with three tabs (Linear, Vercel, Stripe) and a split view showing a webpage wireframe on the left and generated markdown documentation on the right. Use backdrop-blur, white/10 borders, and an indigo glow shadow behind the panel. Include a "Chrome Web Store 推荐工具" badge with star icon above the headline.
**Structure Sketch:**
```html
<section class="relative min-h-screen overflow-hidden pt-16">
  <div class="container mx-auto text-center">
    <span class="inline-flex items-center gap-2 border border-white/10 bg-white/[0.04] px-3 py-1 rounded-full text-xs uppercase tracking-widest text-white/60">
      <svg class="text-indigo-300 w-4 h-4">...</svg>
      Chrome Web Store 推荐工具
    </span>
    <h1 class="font-serif text-5xl md:text-7xl text-white mt-6">
      任意网页，一键生成 <span class="gradient-text">完整设计规范</span>
    </h1>
    <p class="text-white/60 mt-6 max-w-2xl mx-auto">AI 自动提取配色、字体、间距、动效，30 秒输出可复用的 DESIGN.md 文档</p>
    <div class="flex justify-center gap-4 mt-8">
      <a href="#" class="bg-indigo-600 text-white rounded-full px-8 py-3">免费安装 Chrome 扩展</a>
      <a href="#" class="border border-white/10 text-white rounded-full px-8 py-3">查看案例输出</a>
    </div>
    <div class="glass-panel overflow-hidden mt-12 max-w-5xl mx-auto border border-white/10 rounded-lg backdrop-blur">
      <div class="flex gap-1 p-2 border-b border-white/10 bg-black/20">
        <button class="px-4 py-2 text-sm text-white">Linear</button>
        <button class="px-4 py-2 text-sm text-white/40">Vercel</button>
        <button class="px-4 py-2 text-sm text-white/40">Stripe</button>
      </div>
      <div class="grid md:grid-cols-2 h-96">
        <div class="border-r border-white/10 p-4">网页截图区域</div>
        <div class="p-4 font-mono text-sm text-white/70 overflow-auto">DESIGN.md 代码区域</div>
      </div>
    </div>
  </div>
</section>
```

### 2. Three-Step Workflow Grid
**Purpose:** Process explanation through numbered steps with iconography, establishing clear user journey from input to output.
**Evidence:** distinctiveCandidates shows "Workflow30 秒，拿到完整设计规范" section with "Step 01/02/03" labels and action titles ("打开任意网页", "点击分析", "下载设计文档"). Screenshot 2 confirms three columns with icon squares.
**Visual Rules:**
- Layout: Three-column grid (md:grid-cols-3) with equal width cards. Each card centers content vertically with internal padding.
- Color: Icon containers have border-white/10 and bg-white/[0.04] with indigo-300 icon color. Step labels use indigo-300 text.
- Typography: "STEP 01" uses uppercase tracking-widest (tracking-[0.2em]). Headlines use standard white. Descriptions use white/50.
- Spacing: Gap-6 between cards. Icon containers are fixed size (h-20 w-20) with mb-6.
- Radius / border / shadow: Icon containers use sharp or slightly rounded corners (not fully rounded). No visible shadow on cards.
- Motion: Hover effects transition border colors to indigo-300/35.
**Recreation Prompt:**
> Create a three-column workflow section on a dark grid background. Each column contains: a fixed-size square icon container with 1px white/10 border and translucent white background, a purple "STEP 01" label above a white headline, and a gray description below. Use Lucide-style icons (globe, search, file-text) in indigo color. Ensure generous vertical spacing between the icon and text elements.
**Structure Sketch:**
```html
<section class="grid-section py-24">
  <div class="container mx-auto">
    <p class="eyebrow text-center mb-4">Workflow</p>
    <h2 class="font-serif text-4xl text-white text-center mb-16">30 秒，拿到完整设计规范</h2>
    <div class="grid md:grid-cols-3 gap-6 max-w-5xl mx-auto">
      <div class="text-center p-6">
        <div class="w-20 h-20 mx-auto border border-white/10 bg-white/[0.04] flex items-center justify-center mb-6">
          <svg class="w-8 h-8 text-indigo-300">...</svg>
        </div>
        <p class="text-indigo-300 text-xs tracking-[0.2em] mb-2">STEP 01</p>
        <h3 class="text-white text-lg mb-2">打开任意网页</h3>
        <p class="text-white/50 text-sm">在浏览器中打开你想分析的网站，支持任意公开网页</p>
      </div>
      <!-- Step 02 and 03 follow same pattern -->
    </div>
  </div>
</section>
```

### 3. Pricing Tier Cards with Featured Highlight
**Purpose:** Clear pricing differentiation with visual emphasis on the recommended "Pro" tier through color inversion and badge treatment.
**Evidence:** distinctiveCandidates shows pricing section with Free/Pro/Max tiers. Pro contains "Most Popular" badge. Screenshot 3 confirms middle card uses solid purple/indigo while flanking cards use glassmorphism.
**Visual Rules:**
- Layout: Three-column grid (max-w-5xl mx-auto, gap-6). Middle card is elevated (higher z-index or transform) and visually distinct.
- Color: Free/Max use glass-panel styling (bg-white/[0.035], border-white/10). Pro uses solid indigo-600 background with white text. "Most Popular" badge uses black background with white text positioned absolute top.
- Typography: Price uses large serif font (text-4xl) with /月 suffix. Plan names use small uppercase with lightning bolt icon.
- Spacing: p-8 internal padding. Consistent vertical rhythm for features list.
- Radius / border / shadow: All cards use rounded-lg. Pro card may have enhanced shadow.
- Motion: Hover states adjust border colors on glass cards; Pro card may have subtle glow intensification.
**Recreation Prompt:**
> Create a three-tier pricing grid on a dark background. The middle card (Pro) should be a solid indigo/purple color with a "Most Popular" badge at the top center, while the left (Free) and right (Max) cards use glassmorphism (translucent dark backgrounds with white borders). Each card includes: a lightning bolt icon and plan name at top, large serif price display, billing period, primary CTA button (white for Pro, indigo for others), and a feature list with checkmarks. Use monthly/yearly toggle switch above the grid.
**Structure Sketch:**
```html
<section class="grid-section py-24">
  <div class="container mx-auto max-w-5xl">
    <div class="text-center mb-12">
      <p class="eyebrow mb-4">定价</p>
      <h2 class="font-serif text-4xl text-white mb-4">简单透明的定价</h2>
      <div class="flex justify-center items-center gap-4">
        <span class="text-white/60">月付</span>
        <button class="w-12 h-6 bg-indigo-600 rounded-full relative">
          <span class="absolute right-1 top-1 w-4 h-4 bg-white rounded-full"></span>
        </button>
        <span class="text-white">年付</span>
        <span class="text-xs bg-white/10 px-2 py-1 rounded">8折优惠</span>
      </div>
    </div>
    <div class="grid md:grid-cols-3 gap-6">
      <!-- Free Card -->
      <div class="glass-panel border border-white/10 p-8 rounded-lg">
        <div class="flex items-center gap-2 mb-4">
          <svg class="text-white/60 w-4 h-4">...</svg>
          <span class="text-white/60 text-xs uppercase">Free</span>
        </div>
        <h3 class="text-4xl font-serif text-white mb-1">免费</h3>
        <p class="text-white/40 text-sm mb-6">无限次（自带 API Key）</p>
        <button class="w-full bg-indigo-600 text-white rounded-full py-3">免费安装</button>
        <ul class="mt-6 space-y-3 text-sm text-white/60">
          <li class="flex items-center gap-2">✓ 自定义 API Key</li>
          <li class="flex items-center gap-2">✓ AI 流式输出</li>
        </ul>
      </div>
      
      <!-- Pro Card (Featured) -->
      <div class="bg-indigo-600 text-white p-8 rounded-lg relative transform md:-translate-y-4">
        <span class="absolute -top-3 left-1/2 -translate-x-1/2 bg-black text-white text-xs px-3 py-1 rounded-full">Most Popular</span>
        <div class="flex items-center gap-2 mb-4">
          <svg class="w-4 h-4"></svg>
          <span class="text-xs uppercase opacity-80">Pro</span>
        </div>
        <div class="flex items-baseline gap-1 mb-1">
          <span class="text-4xl font-serif">$5</span>
          <span class="text-sm opacity-80">/月</span>
        </div>
        <p class="text-xs opacity-80 mb-6">50 次/月</p>
        <button class="w-full bg-white text-indigo-600 rounded-full py-3">升级 Pro</button>
        <ul class="mt-6 space-y-3 text-sm opacity-90">
          <li class="flex items-center gap-2">✓ 平台额度，无需配置</li>
        </ul>
      </div>
      
      <!-- Max Card -->
      <div class="glass-panel border border-white/10 p-8 rounded-lg">
        <!-- Similar structure to Free -->
      </div>
    </div>
  </div>
</section>
```

### 4. FAQ Accordion Panel
**Purpose:** Collapsible question-answer pairs for addressing user objections while maintaining clean information density.
**Evidence:** distinctiveCandidates shows FAQ section with six expandable questions as buttons ("免费版有什么限制？", "支持哪些浏览器？" etc.). Screenshot 2 shows similar accordion items with chevron indicators.
**Visual Rules:**
- Layout: Single column, max-width container (max-w-3xl mx-auto). Each item is a full-width row with flex between question and icon.
- Color: Transparent backgrounds. Border-bottom white/10 dividing lines. Icons are simple chevrons in white/40.
- Typography: Questions use standard white text (hover to indigo-200). Answers use text-sm white/60 with relaxed line-height.
- Spacing: py-5 for each row. gap-4 between text and icon.
- Radius / border / shadow: No border-radius on individual rows. Container may have rounded corners.
- Motion: Chevron rotates 180deg on expand. Smooth height transition for answer reveal.
**Recreation Prompt:**
> Create an FAQ accordion section on a dark background. Each item is a full-width row with a question text on the left and a chevron-down icon on the right. Clicking toggles the answer visibility and rotates the chevron. Use white/10 bottom borders between items. Questions use white text with indigo hover states. Answers use smaller, muted white text (white/60) with increased line height. The expanded answer appears below the question with smooth animation.
**Structure Sketch:**
```html
<section class="grid-section py-24">
  <div class="max-w-3xl mx-auto px-6">
    <h2 class="font-serif text-4xl text-white text-center mb-12">常见问题</h2>
    <div class="border-b border-white/10">
      <button class="w-full flex justify-between items-center py-5 text-white hover:text-indigo-200 transition-colors group">
        <span class="text-left">免费版有什么限制？</span>
        <svg class="w-5 h-5 text-white/40 group-hover:text-indigo-200 transition-transform duration-200" :class="{'rotate-180': open}">...</svg>
      </button>
      <div class="hidden pb-5 text-white/60 text-sm leading-relaxed" :class="{'block': open}">
        免费版允许你使用自己的 API Key 进行无限次分析...
      </div>
    </div>
    <!-- Repeat for other questions -->
  </div>
</section>
```

### 5. Navigation Bar with Language Toggle
**Purpose:** Persistent header providing wayfinding and immediate action (extension install) with locale switching.
**Evidence:** distinctiveCandidates shows header with "fixed top-0 left-0 right-0 z-50 transition-all" containing logo, nav links (功能, 案例, 定价, 文档, 博客), language buttons (中文/EN), and CTA. Screenshots confirm this appears on all pages.
**Visual Rules:**
- Layout: Flex row with justify-between. Logo left, nav links center (hidden on mobile), language toggle and CTA right.
- Color: Initially transparent, gains glassmorphism/bg on scroll (implied by transition-all). Language toggle uses segmented pill with active state filled indigo.
- Typography: Nav links use text-sm white/60 hover to white. Logo uses uppercase tracking-widest.
- Spacing: h-16 height. px-6 horizontal padding.
- Radius / border / shadow: No border initially. Language toggle buttons have rounded-md.
- Motion: Background blur and color transition on scroll. Text color transitions on hover.
**Recreation Prompt:**
> Create a fixed navigation bar at the top of a dark-themed page. Left side has a logo icon + "Design Extractor" text. Center has horizontal nav links (功能, 案例, 定价, 文档, 博客) hidden on mobile. Right side has a segmented language toggle (中文/EN) where the active language has an indigo background, followed by a primary "安装 Chrome 扩展" button. The nav should transition from transparent to glassmorphism (backdrop-blur, bg-white/5) on scroll.
**Structure Sketch:**
```html
<header class="fixed top-0 left-0 right-0 z-50 transition-all duration-300">
  <div class="container mx-auto h-16 flex items-center justify-between px-6">
    <div class="flex items-center gap-2">
      <div class="w-8 h-8 bg-indigo-600 rounded flex items-center justify-center">
        <svg class="text-white w-5 h-5">...</svg>
      </div>
      <span class="text-white font-medium tracking-wider">Design Extractor</span>
    </div>
    
    <nav class="hidden md:flex items-center gap-8">
      <a href="#" class="text-white/60 hover:text-white text-sm transition-colors">功能</a>
      <a href="#" class="text-white/60 hover:text-white text-sm transition-colors">案例</a>
      <a href="#" class="text-white/60 hover:text-white text-sm transition-colors">定价</a>
      <a href="#" class="text-white/60 hover:text-white text-sm transition-colors">文档</a>
      <a href="#" class="text-white/60 hover:text-white text-sm transition-colors">博客</a>
    </nav>
    
    <div class="flex items-center gap-4">
      <div class="flex bg-white/10 rounded-lg p-1">
        <button class="px-3 py-1 text-xs text-white/60">中文</button>
        <button class="px-3 py-1 text-xs bg-indigo-600 text-white rounded">EN</button>
      </div>
      <a href="#" class="hidden md:block bg-indigo-600 text-white text-sm rounded-full px-4 py-2">安装 Chrome 扩展</a>
    </div>
  </div>
</header>
```

## Engineering CSS Evidence

Compressed from live DOM computed styles. This section keeps high-frequency tokens and intent, not raw CSS dumps.

### Compressed Design Tokens

**Mode:** mixed

#### Color Roles
- **color.text.primary:** #ffffff (139)
- **color.text.secondary:** #ffffff (56)
- **color.surface.base:** #ffffff (9)
- **color.accent:** #ffffff (103)
- **color.border.default:** #ffffff (150)
- **color.focus.ring:** #ffffff (139)

#### Typography Roles
- **font.family.primary:** __Inter_f367f3 (145)
- **font.family.secondary:** Georgia (7)
- **font.size.display:** 72px (21)
- **font.size.body:** 14px (51)
- **font.size.label:** 11px (2)
- **ratio:** display is 5.14x body

#### Spacing Rhythm
- **base unit:** 4px
- **space.1:** 16px (83)
- **space.2:** 10px (58)
- **space.3:** 12px (49)
- **space.4:** 20px (35)
- **space.5:** 112px (21)

#### Radius Roles
- **radius.pill:** 9999px (12)

#### Shadow Intent
- **level:** rare accent
- **usage:** 4
- **note:** 3 recurring shadow treatments, compressed to intent

#### Motion Intent
- **level:** moderate
- **range:** 150-300ms
- **common durations:** 150ms (49), 300ms (1)
- **easing style:** cubic-bezier(0.4, 0, 0.2, 1) (50)

### Distinctive Implementation Signals

- Frequent pill radius (9999px) creates a soft/capsule interaction language.
- Motion is moderate, centered around 150-300ms.
- Type hierarchy is ratio-driven: display is 5.14x body.

### Extraction Diagnostics

- Sampled 154 visible elements from 625 total DOM elements.
- Confidence: high.
- No extraction warnings.

## Core Principles
1. Firmly Refuse (Negative Constraints):
- Prohibit using purple/blue gradients on white backgrounds
- Prohibit using common fonts (Inter, Roboto, Arial, system-ui)
- Prohibit using predictable hero-CTA-feature-review templates
- Prohibit using common geometric shapes or abstract spots
- Prohibit using visual effects that look like stock images or clichés
## Performance Optimization
- Ensure pages load quickly, avoid unnecessary large resources
- Use modern image formats (WebP) and appropriate compression
- Implement lazy loading techniques for long page content
**Important Note**: The implementation complexity should match the aesthetic vision. Maximalist designs require complex code as well as a lot of animations and effects. Minimalist or refined designs require restraint, precision, and attention to spacing, typography, and subtle details. Elegance comes from a perfect interpretation of the vision.