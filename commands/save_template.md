# /save_template — 把当前画稿沉淀成可复用模板

> **用法**：用户在 Figma 里有了一个满意的画稿后说 `/save_template` 或"把这张图存成模板"。Agent 进入本流程，把当前画布的结构、变量、组件、配色提取出来，写到 `assets/templates/` 下，下次类似需求可以直接套用。
>
> **核心价值**：让"这次画的好"变成"以后都能这样画"。

## 工作方式

### 1. 让用户选定要存的根节点

询问用户：

> 「把哪个 frame 存成模板？告诉我它的名字或者在 Figma 里选中它，我用 `get_selection` 取。」

调 `figma_editor.get_selection`，确认拿到的 nodeId 和用户预期一致（必要时再调 `read_node_properties` 看 name + size 复核）。

### 2. 询问模板元数据

让用户给三个信息：

- **模板名**（`<style>-<purpose>-<size>`，例如 `minimal-wechat-cover-900x383`）。
- **用途描述**（一句话："极简编辑风格的公众号封面，左标题右配图"）。
- **关键 token**：主色、字体、独特的版式元素，是否需要保留。

### 3. 提取结构

调 `figma_editor.read_node_properties` + 递归 `get_page_structure`，把根节点及其子树的：

- 节点类型（FRAME / TEXT / RECTANGLE / VECTOR ...）
- 尺寸 / 自动布局参数
- 字体 / 字号 / 字重
- 填充颜色 / 边框 / 阴影（含变量绑定）
- 命名

整理成结构化 JSON。

### 4. 提取设计令牌

- `figma_editor.get_variables` → 取这个画稿用到的所有变量（colors / spacing / typography / radius）。
- `figma_editor.get_local_styles` → 取本地样式（如有）。
- 把 token 与节点引用对应关系保存。

### 5. 写模板文件

在 `assets/templates/<模板名>/` 下创建：

```
assets/templates/<模板名>/
├── README.md          # 用途、风格说明、缩略图
├── tokens.json        # 提取出的设计令牌
├── structure.json     # 节点结构（带变量引用）
├── recipe.md          # 给 Agent 的"复刻配方"，按 figma_editor 调用顺序写
└── preview.png        # 缩略图（用 export_as_image 导出）
```

### 5.1 `recipe.md` 格式

最关键的文件，下次复用时 Agent 读它。建议结构：

```markdown
# <模板名>

**用途**：<一句话>
**画布**：<W × H>
**风格**：<参考 assets/design.md 哪一节>

## 复刻步骤

1. `create_variable_collection` 建 token 集合（值见 tokens.json）。
2. `create_frame` 根 frame，设置 auto_layout（参数见 structure.json:Root）。
3. 子区块按以下顺序建：
   - <Header>: ...
   - <Hero>: ...
   - <Footer>: ...
4. 关键节点 `bind_variable` 到对应 token。
5. （可选）替换主图：`set_image_fill` 用户提供的图片。
6. 截图自检：`get_screenshot`。
7. 导出：`export_as_image(format="PNG", scale=2)`。

## 可定制参数

- 主标题文案：节点 `Hero/Title`，调 `modify_node` 改 characters。
- 主色：变量 `Colors/primary`。
- 主图：节点 `Hero/Visual`，重新 `set_image_fill`。
- ...
```

### 6. 写一条索引

在 `assets/templates/INDEX.md` 追加一行（如果文件不存在则创建）：

```markdown
- [<模板名>](<模板名>/recipe.md) — <一句话用途> · <画布尺寸>
```

便于 Agent / 用户日后浏览。

### 7. 给用户复盘

回复用户：

```
模板已存到 assets/templates/<模板名>/。
下次想复用，直接说："用 <模板名> 模板帮我做一张 <主题>"，我会读 recipe.md 重建。

本次提取到的 token：
- 颜色：<列出>
- 字体：<列出>
- 关键尺寸：<列出>
```

## 不要做

- 不要把用户的私人内容（具体文案、人名、私密图片）写进 recipe.md。recipe 应该只关心**结构和样式**，文案用占位符。
- 不要把模板名起得太宽泛（"cover-1"、"poster"）——找不到也用不来。
- 不要存了模板就完事——**鼓励用户下一次类似任务确实用一下**，不能用就回到 `commands/optimize.md` 改 recipe。

## 模板复用怎么用

下一次用户说"用 <模板名> 模板做一张 <X>"时，Agent 应该：

1. 读 `assets/templates/<模板名>/recipe.md` + `tokens.json`。
2. 按 recipe 的步骤调 figma_editor 工具复刻骨架。
3. 把用户给的新内容（标题文字、主图）填进对应节点。
4. 走 `assets/checklist.md` 自检。
5. 导出。

模板不是死的，是**带可定制参数的骨架**。
