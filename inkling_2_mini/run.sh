#!/usr/bin/env bash
set -euo pipefail

MODEL_PATH="${MODEL_PATH:-./Inkling-2-Mini-UD-IQ3_XXS.gguf}"
BACKEND_DIR="${BACKEND_DIR:-$HOME/.lmstudio/extensions/backends/llama.cpp-unsloth-b12588}"
CUDA_VENDOR_DIR="${CUDA_VENDOR_DIR:-$HOME/.lmstudio/extensions/backends/vendor/linux-llama-cuda12-vendor-v1}"
PORT="${PORT:-8080}"
THREADS="${THREADS:-8}"
THREADS_BATCH="${THREADS_BATCH:-14}"

if [[ ! -f "$MODEL_PATH" ]]; then
  echo "Error: Model file not found at: $MODEL_PATH" >&2
  echo "Set MODEL_PATH=/path/to/model.gguf and try again." >&2
  exit 1
fi

export LD_LIBRARY_PATH="$BACKEND_DIR:$CUDA_VENDOR_DIR:${LD_LIBRARY_PATH:-}"

exec "$BACKEND_DIR/llama-server" \
  --model "$MODEL_PATH" \
  --ctx-size 100000 \
  --n-gpu-layers 99 \
  --fit off \
  --flash-attn on \
  --cache-type-k q8_0 \
  --cache-type-v q8_0 \
  --jinja \
  -ot "blk\.([0-5]|1[5-9]|2[0-3])\.ffn_.*_exps\.=CPU" \
  --no-op-offload \
  --threads "$THREADS" \
  --threads-batch "$THREADS_BATCH" \
  --batch-size 256 \
  --ubatch-size 32 \
  --parallel 1 \
  --load-mode none \
  --temp 1.0 --top-p 1.0 --top-k 0 --min-p 0.0 \
  --port "$PORT"
