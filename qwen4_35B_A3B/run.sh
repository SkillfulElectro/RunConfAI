#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   MODEL_PATH=/path/to/model.gguf ./run.sh              -> 2688 MiB MoE cache, CUDA graphs OFF
#   MODEL_PATH=/path/to/model.gguf ./run.sh 2752         -> test larger MoE cache, CUDA graphs OFF
#   GRAPHS=1 MODEL_PATH=/path/to/model.gguf ./run.sh 2368 -> smaller MoE cache, CUDA graphs ON

MOE_CACHE_MIB="${1:-2688}"
MODEL_PATH="${MODEL_PATH:-./Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-00001-of-00002.gguf}"
BACKEND_DIR="${BACKEND_DIR:-$HOME/.lmstudio/extensions/backends/llama.cpp-linux-x86_64-nvidia-cuda12-avx2-2.86.1}"
CUDA_VENDOR_DIR="${CUDA_VENDOR_DIR:-$HOME/.lmstudio/extensions/backends/vendor/linux-llama-cuda12-vendor-v1}"
PORT="${PORT:-8080}"
THREADS="${THREADS:-6}" # P-Cores Count
THREADS_BATCH="${THREADS_BATCH:-6}"

if [[ ! -f "$MODEL_PATH" ]]; then
  echo "Error: Model file not found at: $MODEL_PATH" >&2
  echo "Set MODEL_PATH=/path/to/model.gguf and try again." >&2
  exit 1
fi

export LD_LIBRARY_PATH="$BACKEND_DIR:$CUDA_VENDOR_DIR:${LD_LIBRARY_PATH:-}"

if [[ "${GRAPHS:-0}" == "0" ]]; then
  export GGML_CUDA_DISABLE_GRAPHS=1
fi

exec "$BACKEND_DIR/llama-server" \
  --model "$MODEL_PATH" \
  --fit off \
  --n-gpu-layers 99 \
  --n-cpu-moe 40 \
  --moe-cache-mib "$MOE_CACHE_MIB" \
  --moe-cache-cpu-share 0.5 \
  --load-mode auto \
  --lazy-mode on \
  -ot "per_layer_token_embd=CPU" \
  --ctx-size 128000 \
  --flash-attn on \
  --cache-ram 0 \
  --no-cache-idle-slots \
  --ctx-checkpoints 0 \
  --cache-type-k q8_0 \
  --cache-type-v q8_0 \
  --spec-type draft-mtp \
  --spec-draft-n-max 2 \
  --spec-draft-p-min 0.6 \
  --spec-draft-n-ubatch 128 \
  --batch-size 1024 \
  --ubatch-size 256 \
  --threads "$THREADS" \
  --threads-batch "$THREADS_BATCH" \
  --parallel 1 \
  --jinja \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 --presence-penalty 0.0 --repeat-penalty 1.0 \
  --port "$PORT"
