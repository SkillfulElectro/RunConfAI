# Ternary-Bonsai-2.5-27B (Q2_0-mtp)

## Requirements
* **Model:** `unsloth/Bonsai-2.5` (`Ternary-Bonsai-2.5-27B-Q2_0-mtp.gguf`)
* **Backend:** LM Studio `llama.cpp` CUDA 12 backend (`v2.86.1` or newer) with support for `draft-mtp` speculative decoding and `--fit`.
* **NVIDIA CUDA 12** runtime libraries.

## How to Run
```bash
chmod +x run.sh

# Default (medium reasoning effort)
MODEL_PATH="/path/to/Ternary-Bonsai-2.5-27B-Q2_0-mtp.gguf" ./run.sh

# Change reasoning effort (low / medium / high)
REASONING_EFFORT=high MODEL_PATH="/path/to/Ternary-Bonsai-2.5-27B-Q2_0-mtp.gguf" ./run.sh
```

## Results on Reference Hardware

    Hardware: RTX 4060 Mobile (8GB VRAM) | 16GB RAM | i7 12th Gen H

    Context Size: 102,400 (q4_0 KV cache)

    Generation Speed: ~15 tk/s
