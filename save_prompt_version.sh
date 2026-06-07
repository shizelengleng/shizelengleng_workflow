#!/bin/bash
# 自动保存提示词版本
# Usage: bash save_prompt_version.sh [版本说明]
# 修改 JSON 前运行此脚本，自动提取当前 prompt 并保存到历史记录

WORKFLOW_FILE="C:/Users/123/Desktop/comfyui workflow/kafka_img2img.json"
HISTORY_FILE="C:/Users/123/Desktop/comfyui workflow/prompt_history.md"

if [ ! -f "$WORKFLOW_FILE" ]; then
  echo "找不到工作流文件"
  exit 1
fi

# 提取当前 prompt
CURRENT_PROMPT=$(python -c "
import json, sys
with open(r'$WORKFLOW_FILE', 'r', encoding='utf-8') as f:
    data = json.load(f)
for node in data['nodes']:
    if node.get('type') == 'CLIPTextEncode' and 'Positive' in node.get('title', ''):
        print(node['widgets_values'][0])
        sys.exit(0)
print('')
")

if [ -z "$CURRENT_PROMPT" ]; then
  echo "未找到 Positive Prompt"
  exit 1
fi

# 获取下一个版本号
LAST_VERSION=$(grep -oE 'V[0-9]+' "$HISTORY_FILE" | grep -oE '[0-9]+' | sort -n | tail -1)
if [ -z "$LAST_VERSION" ]; then
  LAST_VERSION=0
fi
NEXT_VERSION=$((LAST_VERSION + 1))

NOTE="${1:-未命名版本}"
DATE=$(date +%Y-%m-%d)

# 插入到总结表之前
SUMMARY_LINE=$(grep -n "## 提示词演变总结" "$HISTORY_FILE" | head -1 | cut -d: -f1)

python -c "
import sys

with open(r'$HISTORY_FILE', 'r', encoding='utf-8') as f:
    content = f.read()

version = '$NEXT_VERSION'
note = '$NOTE'
date = '$DATE'
prompt = '''$CURRENT_PROMPT'''

block = f'''

---

### V{version} — {note}
\x60\x60\x60
{prompt}
\x60\x60\x60
'''

# 找到总结表位置，在其前面插入
lines = content.split('\n')
summary_idx = None
for i, line in enumerate(lines):
    if '## 提示词演变总结' in line:
        summary_idx = i
        break

if summary_idx is not None:
    lines.insert(summary_idx, block)
    with open(r'$HISTORY_FILE', 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines))
else:
    with open(r'$HISTORY_FILE', 'a', encoding='utf-8') as f:
        f.write(block)
"

echo "已保存 V${NEXT_VERSION}（${NOTE}）到 prompt_history.md"
