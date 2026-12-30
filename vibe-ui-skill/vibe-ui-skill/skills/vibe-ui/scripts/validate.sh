#!/usr/bin/env bash
# vibe-ui 自检脚本：扫描源码中的“AI 味”信号
# 用法: bash validate.sh <目标目录或文件>
# 退出码: 0 = 未发现；1 = 发现疑似 AI 味（仅警告，不阻断）
#
# 只依赖 grep（POSIX），不依赖 rg。规则都是启发式，可能误报/漏报，需人工确认。
set -uo pipefail

TARGET="${1:-.}"
HITS=0

warn() { echo "⚠️  [$1] $2"; HITS=$((HITS + 1)); }

# 递归取常见前端源码文件，避免扫描 node_modules/.git
list_files() {
  if false && command -v rg >/dev/null 2>&1; then
    :
  else
    find "$TARGET" -type d \( -name node_modules -o -name .git \) -prune -o -type f \
      \( -name '*.css' -o -name '*.scss' -o -name '*.less' -o -name '*.html' \
         -o -name '*.jsx' -o -name '*.tsx' -o -name '*.vue' -o -name '*.svelte' \
         -o -name '*.js' -o -name '*.ts' \) -print 2>/dev/null
  fi
}

case "$TARGET" in
  *.css|*.scss|*.less|*.html|*.jsx|*.tsx|*.vue|*.svelte|*.js|*.ts) FILES="$TARGET" ;;
  *) FILES="$(list_files)" ;;
esac

if [ -z "$FILES" ]; then
  echo "未在 $TARGET 下找到可扫描的前端源文件（css/html/jsx/tsx/vue 等）"
  exit 0
fi

echo "🔍 扫描 $TARGET ..."
echo

# 1. 安全字体做标题（h1/h2/.title/.heading/.display 规则块内出现 Inter/Roboto/Arial）
while IFS= read -r l; do
  warn "字体" "标题疑似使用安全字体：$(echo "$l" | sed 's/^[^:]*://' | sed 's/^[[:space:]]*//' | cut -c1-80)"
  break
done <<EOF
$(printf '%s\n' "$FILES" | xargs -r grep -n -i -E '(h1|h2|title|heading|display)[^{]*\{[^}]*font-family[^;}]*\b(Inter|Roboto|Arial)\b' 2>/dev/null | head -3)
EOF

# 2. 紫/靛色渐变
while IFS= read -r l; do
  [ -z "$l" ] && continue
  warn "颜色" "发现紫/靛色渐变：$(echo "$l" | sed 's/^[^:]*://' | sed 's/^[[:space:]]*//' | cut -c1-80)"
  break
done <<EOF
$(printf '%s\n' "$FILES" | xargs -r grep -n -i -E '(linear-gradient|radial-gradient|bg-gradient)[^;}"'"'"']*(#[0-9a-fA-F]{3,8})?[^;}"'"'"']*\b(purple|violet|indigo|fuchsia|rebeccapurple)\b|(linear-gradient|radial-gradient|bg-gradient)[^;}"'"'"']*#[0-9a-fA-F]*\b(7c|8b|6d|a7|93|4f)[0-9a-fA-F]{2}\b' 2>/dev/null | head -3)
EOF

# 3. 统一 fade-in
if printf '%s\n' "$FILES" | xargs -r grep -n -E 'animation[^:]*:\s*fadeIn|animate-fade-in|\.fade-in\s*\{' 2>/dev/null | grep -q .; then
  warn "动画" "发现统一 fade-in，建议错峰/方向性入场"
fi

# 4. 对称三栏等宽卡片网格
if printf '%s\n' "$FILES" | xargs -r grep -n -E 'grid-cols-3\b|repeat\(3,\s*1fr\)|repeat\(3,\s*minmax' 2>/dev/null | grep -q .; then
  warn "布局" "发现等宽三栏网格，考虑不对称或 Bento 大小不一"
fi

# 5. AI 套话文案
if printf '%s\n' "$FILES" | xargs -r grep -n -i -E '\b(seamless(ly)?|cutting-edge|robust|elevate your|unleash|game-changer|in today.s (digital|fast-paced)|in the (world|era) of)\b' 2>/dev/null | grep -q .; then
  warn "文案" "发现 AI 套话，建议换具体表达"
fi

echo
if [ "$HITS" -gt 0 ]; then
  echo "发现 $HITS 类疑似问题（仅为提示，需人工确认）。"
  exit 1
fi
echo "✅ 未发现明显 AI 味信号"
exit 0
