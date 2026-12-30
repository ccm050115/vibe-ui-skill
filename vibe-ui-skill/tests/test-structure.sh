#!/usr/bin/env bash
# 仓库结构与内容完整性校验
# 用法: bash tests/test-structure.sh
set -u

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PASS=0; FAIL=0

ok()   { echo "  ✅ $1"; PASS=$((PASS+1)); }
bad()  { echo "  ❌ $1"; FAIL=$((FAIL+1)); }

# 1. 必需文件存在
echo "📁 文件存在性"
for f in README.md LICENSE CONTRIBUTING.md .gitignore \
         skills/vibe-ui/SKILL.md \
         skills/vibe-ui/references/style-catalog.md \
         skills/vibe-ui/references/anti-ai-slop.md \
         skills/vibe-ui/references/color-palettes.md \
         skills/vibe-ui/references/typography.md \
         skills/vibe-ui/references/prompt-recipes.md \
         skills/vibe-ui/assets/brand-skill-template.md \
         skills/vibe-ui/scripts/validate.sh; do
  [ -f "$ROOT/$f" ] && ok "$f" || bad "缺少 $f"
done

# 2. SKILL.md frontmatter
echo; echo "📝 SKILL.md frontmatter"
FM=$(head -20 "$ROOT/skills/vibe-ui/SKILL.md")
for k in "name:" "description:"; do
  echo "$FM" | grep -q "^$k" && ok "含 $k" || bad "frontmatter 缺 $k"
done

# 3. 风格目录五维完整（每个风格小节应含五维关键词）
echo; echo "🎨 风格目录五维完整性"
DIMS=("字体" "颜色" "布局" "动画" "细节")
for s in 极简 玻璃 野兽 Bento 复古 手绘 杂志 暗色; do
  SEC=$(awk "/^## .*$s/{f=1} f&&/^## /&&!/$s/{if(NR>1)exit} f{print}" "$ROOT/skills/vibe-ui/references/style-catalog.md")
  MISSING=""
  for d in "${DIMS[@]}"; do
    echo "$SEC" | grep -q "$d" || MISSING="$MISSING $d"
  done
  if [ -z "$MISSING" ]; then ok "风格[$s] 五维齐全"
  else bad "风格[$s] 缺维度:$MISSING"; fi
done

# 4. 脚本可执行/可运行
echo; echo "🧪 脚本自检"
bash -n "$ROOT/skills/vibe-ui/scripts/validate.sh" && ok "validate.sh 语法通过" || bad "validate.sh 语法错误"

# 5. 配方可用性
echo; echo "🍱 提示词配方"
REC=$(wc -l < "$ROOT/skills/vibe-ui/references/prompt-recipes.md")
[ "$REC" -gt 80 ] && ok "prompt-recipes.md 行数=$REC" || bad "配方内容偏少"

echo; echo "=========="
echo "通过 $PASS，失败 $FAIL"
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
