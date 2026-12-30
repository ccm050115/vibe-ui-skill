# 字体搭配参考

> 字体是"AI 味"最明显的暴露点。**标题字体决定了整个页面的气质**。

---

## 核心原则

1. **标题有个性，正文要易读** —— 两者分工，不要 TextStyle 全程一个字体
2. **字重跨度拉大** —— 标题 700-900，正文 400，靠粗细制造层级而非靠颜色
3. **禁止用 Inter / Roboto / Arial 做标题** —— 这是 AI 默认三件套
4. **字体不超过 2 款** —— 一款展示字体 + 一款正文字体，够用了

---

## 展示字体（标题用）

| 字体 | 气质 | 适配风格 | 推荐字重 |
| :--- | :--- | :--- | :--- |
| Space Grotesk | 几何、理性、有科技感但不俗 | 新野兽派、开发者工具 | 700-900 |
| Playfair Display | 高对比衬线、优雅 | 杂志风、暗色奢华 | 700-900 |
| Cormorant Garamond | 极细衬线、高级 | 暗色奢华、品牌官网 | 500-600 |
| Outfit | 圆润几何、现代 | 玻璃拟态、SaaS | 600-800 |
| Plus Jakarta Sans | 亲和、清晰 | 后台、SaaS 标题 | 600-700 |
| Nunito | 圆体、可爱 | 手绘、儿童、宠物 | 700-800 |
| PP Neue Montreal | 中性克制、高级 | 极简 | 500-700 |
| SF Pro Display | 苹果系统感 | Bento Grid | 700 |
| Orbitron / Press Start 2P | 未来、像素 | 复古未来、游戏 | 400-700 |
| JetBrains Mono | 等宽、技术感 | 代码、数据、技术博客 | 500-700 |

## 正文字体

| 字体 | 特点 | 适用 |
| :--- | :--- | :--- |
| IBM Plex Sans | 理性、清晰、有性格 | 通用、技术类 |
| Plus Jakarta Sans | 亲和易读 | SaaS、后台 |
| Source Serif 4 | 衬线、适合长文 | 博客、阅读 |
| JetBrains Mono | 等宽 | 代码、数字、数据 |
| Nunito | 圆润易读 | 生活、教育 |

---

## 成品搭配组合

| 组合 | 标题 | 正文 | 气质 |
| :--- | :--- | :--- | :--- |
| 野兽派 | Space Grotesk 800 | IBM Plex Sans 400 | 硬朗、有态度 |
| 极简 | PP Neue Montreal 600 | Inter 400 | 克制（正文可用 Inter） |
| 玻璃 | Outfit 700 | Plus Jakarta Sans 500 | 现代、通透 |
| 便当 | SF Pro Display 700 | SF Pro Text 400 | 苹果味 |
| 杂志 | Playfair Display 800 | Source Serif 4 400 | 编辑感厚重 |
| 奢华 | Cormorant Garamond 600 | Inter 300 | 精致高级 |
| 治愈 | Nunito 800 | Nunito 500 | 温暖可爱 |
| 赛博 | Orbitron 700 | Space Mono 400 | 未来感 |

---

## 可复制的引入代码

### Google Fonts

```html
<!-- Space Grotesk + IBM Plex Sans（野兽派） -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@700;900&family=IBM+Plex+Sans:wght@400;500&display=swap" rel="stylesheet">
```

```html
<!-- Outfit + Plus Jakarta Sans（玻璃拟态） -->
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@600;800&family=Plus+Jakarta+Sans:wght@400;500&display=swap" rel="stylesheet">
```

```html
<!-- Playfair Display + Source Serif 4（杂志风） -->
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=Source+Serif+4:wght@400;600&display=swap" rel="stylesheet">
```

```html
<!-- Nunito（手绘/治愈） -->
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&display=swap" rel="stylesheet">
```

### CSS 变量写法（推荐）

```css
:root {
  --font-display: 'Space Grotesk', sans-serif;
  --font-body: 'IBM Plex Sans', sans-serif;
  --font-mono: 'JetBrains Mono', monospace;
}
h1, h2, h3 { font-family: var(--font-display); font-weight: 800; letter-spacing: -0.02em; }
body { font-family: var(--font-body); font-weight: 400; line-height: 1.6; }
```

---

## 字阶建议

| 层级 | 字号 | 字重 | 行高 | 说明 |
| :--- | :--- | :--- | :--- | :--- |
| H1 | 48-72px | 700-900 | 1.05-1.15 | 标题要大到不像网页 |
| H2 | 32-40px | 600-700 | 1.2 | |
| H3 | 20-24px | 600 | 1.3 | |
| Body | 16px | 400 | 1.6-1.75 | 长文可到 18px |
| Small | 14px | 400 | 1.5 | 辅助说明 |
| Mono/数据 | 14px | 500 | 1.4 | 用等宽，开启 tabular-nums |

**关键**：标题的字号要敢于往上顶。很多"AI 味"页面标题只有 32px，气场全无。

---

## 常见错误

| 错误 | 后果 | 改法 |
| :--- | :--- | :--- |
| 标题用 Inter | 一眼 AI | 换展示字体 |
| 全站一个字体靠颜色分层级 | 层级弱、没气质 | 标题正文分字体 + 拉大字重差 |
| 字号全在 14-18px 区间 | 没有视觉焦点 | H1 顶到 48px 以上 |
| 引入字体但没真正加载 | 回退到系统字体 | 检查 network 面板确认字体请求成功 |
| 中英文混排没处理 | 中文回退到默认黑体，很突兀 | 中文单独指定（如思源黑体 / 苹方），或用支持中文的字体 |
