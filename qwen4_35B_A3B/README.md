# Qwen4-35B-A3B (IQ3_XXS)

## Requirements
* **Model:** `ISTA-DASLab/Qwen4-35B-A3B-GSQ-RCO-GGUF` (`Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-00001-of-00002.gguf` + part 2)
* **Backend:** LM Studio `llama.cpp` CUDA 12 backend (`v2.86.1` or newer) with support for `--moe-cache-mib`, `--lazy-mode`, and `draft-mtp`.
* **NVIDIA CUDA 12** runtime libraries.

## How to Run
```bash
chmod +x run.sh

# Default (2688 MiB MoE cache, CUDA graphs OFF)
MODEL_PATH="/path/to/Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-00001-of-00002.gguf" ./run.sh

# Test a larger MoE cache
MODEL_PATH="/path/to/model.gguf" ./run.sh 2752

# Enable CUDA graphs with a smaller MoE cache
GRAPHS=1 MODEL_PATH="/path/to/model.gguf" ./run.sh 2368
```
## Results on Reference Hardware

    Hardware: RTX 4060 Mobile (8GB VRAM) | 16GB RAM | i7 12th Gen H

    Context Size: 128,000 (q8_0 KV cache)

    Generation Speed: ~61 tk/s
