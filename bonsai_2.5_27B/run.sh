#!/usr/bin/env bash
set -euo pipefail

MODEL_PATH="${MODEL_PATH:-./Ternary-Bonsai-2.5-27B-Q2_0-mtp.gguf}"
BACKEND_DIR="${BACKEND_DIR:-$HOME/.lmstudio/extensions/backends/llama.cpp-linux-x86_64-nvidia-cuda12-avx2-2.86.1}"
CUDA_VENDOR_DIR="${CUDA_VENDOR_DIR:-$HOME/.lmstudio/extensions/backends/vendor/linux-llama-cuda12-vendor-v1}"
PORT="${PORT:-8080}"
THREADS="${THREADS:-8}"
THREADS_BATCH="${THREADS_BATCH:-12}"
REASONING_EFFORT="${REASONING_EFFORT:-medium}"

if [[ ! -f "$MODEL_PATH" ]]; then
  echo "Error: Model file not found at: $MODEL_PATH" >&2
  echo "Set MODEL_PATH=/path/to/model.gguf and try again." >&2
  exit 1
fi

export LD_LIBRARY_PATH="$BACKEND_DIR:$CUDA_VENDOR_DIR:${LD_LIBRARY_PATH:-}"

exec "$BACKEND_DIR/llama-server" \
  --model "$MODEL_PATH" \
  --alias bonsai-2.5-27b \
  --ctx-size 102400 \
  --fit on \
  --fit-ctx 102400 \
  --fit-target 128 \
  --load-mode none \
  --cache-ram 0 \
  --flash-attn on \
  --cache-type-k q4_0 \
  --cache-type-v q4_0 \
  --cache-type-k-draft q4_0 \
  --cache-type-v-draft q4_0 \
  --batch-size 512 \
  --ubatch-size 64 \
  --parallel 1 \
  --threads "$THREADS" \
  --threads-batch "$THREADS_BATCH" \
  --jinja \
  --spec-type draft-mtp \
  --spec-draft-n-min 0 \
  --spec-draft-n-max 3 \
  --spec-draft-p-min 0.1 \
  --chat-template-kwargs "{\"reasoning_effort\":\"$REASONING_EFFORT\"}" \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  -lv 3 \
  --port "$PORT"
