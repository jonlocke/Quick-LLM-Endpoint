#!/usr/bin/env bash
set -euo pipefail
export LD_LIBRARY_PATH="$PWD/build/bin:${LD_LIBRARY_PATH:-}"
unset GGML_VK_DISABLE
MODEL="Qwen2.5-1.5B-Instruct-Q4_K_M.gguf" # Works good
#MODEL="Qwen3.5-4B-Q4_K_M.gguf" # Too big..
#MODEL="Qwen3.5-2B-Q4_K_M.gguf" # Too slow .56 tps
#MODEL="Qwen3.5-2B-Q4_K_S.gguf"

exec ./build/bin/llama-server \
  -m "models/$MODEL" \
  --host 0.0.0.0 \
  --port 10000 \
  --ctx-size 32000 \
  --threads 4 \
  --batch-size 32 \
  --ubatch-size 16 \
  --parallel 1 \
  --n-gpu-layers 999 \
  -fa 1 \
  --cache-ram 0 \
  --no-warmup
