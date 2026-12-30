# vibe-ui

> 让 AI 生成的页面不再有“AI 味”——从 Easy-Vibe 教程《用 LLM 和 Skills 让界面变好看》蒸馏出的前端设计 Skill。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](./skills/vibe-ui/SKILL.md)

AI 不是不会设计，而是默认回到**统计平均**：Inter 字体、紫色渐变、对称卡片网格。vibe-ui 让你从**字体、颜色、布局、动画、细节**五个维度告诉 AI 偏离平均值的方向。

## ✨ 特性

- **五维设计法**：字体 / 颜色 / 布局 / 动画 / 细节，缺一维就会回落平均值
- **8 大风格 + 1 个后台变体**：极简、玻璃拟态、新野兽派、Bento Grid、复古未来、手绘、杂志风、暗色奢华、Dashboard Dark
- **6 套成品配色 + 字体搭配表**，复制即用
- **6 套成品提示词配方**，覆盖落地页、后台、博客、品牌官网
- **反 AI 味禁用清单 + 9 项自检表**
- **品牌 Skill 模板**：沉淀你自己的设计规范，所有页面自动套用
- **一键自检脚本**：扫描源码里的“AI 味”信号

## 📦 安装

### 方式一：整仓克隆

```bash
git clone https://github.com/<your-name>/vibe-ui.git
```

然后把 `skills/vibe-ui` 目录复制到你的项目中（见方式二、三）。

### 方式二：Claude Code / CodeBuddy 等 AI IDE

```bash
# 项目级
cp -r skills/vibe-ui .claude/skills/vibe-ui
# 或 CodeBuddy
cp -r skills/vibe-ui .codebuddy/skills/vibe-ui
```

### 方式三：Cursor

把 `skills/vibe-ui/SKILL.md` 内容粘贴到 `.cursor/rules/vibe-ui.mdc`（保留 frontmatter）。

### 方式四：只想要提示词

直接用 `skills/vibe-ui/references/prompt-recipes.md` 里的配方，不需要装任何东西。

## 🚀 使用

安装后，在提示词里加一句：

```
使用 vibe-ui 风格：新野兽派，做一个 AI 写作助手落地页
```

或者写得更完整（推荐）：

```
使用 vibe-ui，按【杂志风】规范做一个个人博客首页。
内容：...
```

### 指定强度

| 场景 | 建议强度 | 说明 |
| :--- | :--- | :--- |
| 品牌官网 / 活动页 | 强 | 风格拉满，允许大胆 |
| SaaS 产品页 | 中 | 有个性但不牺牲转化 |
| 后台系统 | 中偏弱 | 克制，优先效率 |
| 金融 / 医疗 / 政务 | 弱 | 只做细节打磨，别乱来 |

## 📁 目录结构

```
vibe-ui/
├── skills/vibe-ui/
│   ├── SKILL.md                    # 主文件：五维法 + 工作流（入口）
│   ├── references/
│   │   ├── style-catalog.md        # 8 风格 + 后台变体五维规范
│   │   ├── color-palettes.md       # 6 套配色 + 60/30/10 法则
│   │   ├── typography.md           # 字体搭配 + 引入代码 + 字阶
│   │   ├── anti-ai-slop.md         # 禁用清单 + 自检表
│   │   └── prompt-recipes.md       # 6 套成品提示词配方
│   ├── assets/
│   │   └── brand-skill-template.md # 沉淀你自己品牌的 Skill 模板
│   └── scripts/
│       └── validate.sh             # AI 味自检脚本
├── examples/                       # 提示词前后对比示例
├── tests/                          # 结构校验
├── LICENSE
└── CONTRIBUTING.md
```

## 🧪 自检脚本

```bash
bash skills/vibe-ui/scripts/validate.sh ./your-project/src
```

扫描：标题用安全字体、紫色渐变、统一 fade-in、等宽三栏网格、AI 套话。命中即警告。

## 📊 效果对比

| | 普通提示词 | 五维提示词 |
| :--- | :--- | :--- |
| 字体 | Inter | Space Grotesk 800 |
| 配色 | 紫色渐变 | 按风格定（如 #FF6B00 + #FFFDF0） |
| 布局 | 对称三栏卡片 | 不对称 / Bento 大小不一 |
| 动画 | 统一 fade-in | 错峰弹入、方向性 hover |
| 观感 | “又是一个 AI 页面” | 有记忆点 |

见 [examples/](./examples)。

## 🙏 致谢与来源

本仓库蒸馏自 [Easy-Vibe](https://github.com/datawhalechina/easy-vibe) 教程 [《用 LLM 和 Skills 让界面变好看》](https://datawhalechina.github.io/easy-vibe/zh-cn/stage-2/frontend/llm-skills-beautiful/)，五维设计法与风格库源自该教程。同时致敬 [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) 与 Anthropic [skills](https://github.com/anthropics/skills)（frontend-design）的设计思路。

## 📄 License

[MIT](./LICENSE)
