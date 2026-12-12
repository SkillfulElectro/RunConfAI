# Local LLM Run Configurations (8GB VRAM / 16GB RAM)

Optimized `llama-server` bash scripts for running large quantized models with **100k–128k context windows** on modest laptop hardware.

## Reference Hardware
* **GPU:** NVIDIA GeForce RTX 4060 Mobile (8 GB VRAM)
* **RAM:** 16 GB System RAM
* **CPU:** Intel Core i7 12th Gen H
* **OS:** Arch Linux (x86_64)

## Benchmark Summary

| Model | Quantization | Context Size | Speed | Config |
| :--- | :--- | :--- | :--- | :--- |
| **Qwen4-35B-A3B** | `IQ3_XXS` | 128,000 | **61 tk/s** | [qwen4_35B_A3B](./qwen4_35B_A3B) |
| **Inkling-2-Mini** | `UD-IQ3_XXS` | 100,000 | **25 tk/s** | [inkling_2_mini](./inkling_2_mini) |
| **Ternary-Bonsai-2.5-27B** | `Q2_0-mtp` | 102,400 | **15 tk/s** | [bonsai_2.5_27B](./bonsai_2.5_27B) |

## General Requirements
1. **Linux** with NVIDIA CUDA 12 drivers installed.
2. **LM Studio** (used here to manage pre-built `llama.cpp` CUDA 12 backends) **or** a standalone `llama.cpp` build that supports the flags used in each folder.
3. The `.gguf` model files downloaded locally.

## Quick Start
Every script supports overriding paths via environment variables:

```bash
chmod +x qwen4_35B_A3B/run.sh
MODEL_PATH="/path/to/your/model.gguf" ./qwen4_35B_A3B/run.sh
```
