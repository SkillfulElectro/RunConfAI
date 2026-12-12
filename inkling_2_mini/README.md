# Inkling-2-Mini (UD-IQ3_XXS)

## Requirements
* **Model:** `unsloth/Inkling-2-Mini` (`Inkling-2-Mini-UD-IQ3_XXS.gguf`)
* **Backend:** Unsloth custom `llama.cpp` build (`llama.cpp-unsloth-b12588`) installed in LM Studio backends, or an equivalent build supporting Inkling-2 architecture and `-ot` regex tensor offloading.
* **NVIDIA CUDA 12** runtime libraries.

## How to Run
```bash
chmod +x run.sh
MODEL_PATH="/path/to/Inkling-2-Mini-UD-IQ3_XXS.gguf" ./run.sh
```

## Results on Reference Hardware

    Hardware: RTX 4060 Mobile (8GB VRAM) | 16GB RAM | i7 12th Gen H

    Context Size: 100,000 (q8_0 KV cache)

    Generation Speed: ~25 tk/s
