# On-Device Customer Support Chatbot (Llama 3.2 1B + ExecuTorch on Android)

Final project for MOD009764 Professional Experience Computing Project 1 (Assessment Component 011).
A customer support chatbot that runs **fully offline** on an Arm-based Android phone, using Meta's
**Llama 3.2 1B Instruct** exported with **ExecuTorch 1.1.0** and the **XNNPACK** CPU backend.

Based on Arm's learning path: *Build a customer support chatbot on Android with Llama and ExecuTorch*.

## Repository contents
| Path | Purpose |
|---|---|
| `LlamaDemo/` | Android chat app (Android Studio project). Adapted from the ExecuTorch Llama Demo in [meta-pytorch/executorch-examples](https://github.com/meta-pytorch/executorch-examples) (`llm/android/LlamaDemo`), used under its original licence. |
| `setup_env.sh` | Creates the Python 3.12 environment with ExecuTorch 1.1.0 and PyTorch 2.10 (Ubuntu / WSL2) |
| `export_model.sh` | Exports Llama 3.2 1B Instruct to `llama3_1B_et11.pte` (8da4w, XNNPACK) |
| `push_to_phone.bat` | Copies the model and tokenizer to the phone with adb (Windows) |
| `system_prompt.txt` | Customer-support system prompt used in the app |
| `wslconfig_example.txt` | WSL2 memory settings needed for the export |
| `LOGBOOK.md` | Weekly logbook |

## Hardware
- Development PC: ASUS Vivobook, Windows 11 + Ubuntu (WSL2)
- Phone: Xiaomi Redmi Note 11 (2201117TI), Snapdragon 680 (8 Arm cores, up to 2.4 GHz), 4 GB RAM, Android 13

## Quick test (no export needed)
Ready-made model files are in the **v1.0 release**:
https://github.com/sirinavyatati-ship-it/llama-chatbot-executorch/releases/tag/v1.0
1. Download `llama3_1B_et11.pte` and `tokenizer.model` from the release.
2. Enable USB debugging on an Arm Android phone and connect it.
3. `adb shell mkdir -p /data/local/tmp/llama`, then `adb push llama3_1B_et11.pte /data/local/tmp/llama/` and `adb push tokenizer.model /data/local/tmp/llama/`
4. Open `LlamaDemo` in Android Studio, wait for Gradle sync, click **Run**.
5. In the app: Load local model -> select both files, Backend XNNPACK, Model Type LLAMA_3 -> paste `system_prompt.txt` into System Prompt -> Load Model.

Built with Llama. Llama 3.2 is licensed under the Llama 3.2 Community License, Copyright (c) Meta Platforms, Inc. All Rights Reserved (see `LICENSE.txt` and `USE_POLICY.md` in the release).

## How to run (full pipeline, recreating the model)
1. **Environment:** in Ubuntu (WSL2), run `bash setup_env.sh`.
   If the export is killed, copy `wslconfig_example.txt` to `C:\Users\<you>\.wslconfig` and run `wsl --shutdown`.
2. **Model:** request access to `meta-llama/Llama-3.2-1B-Instruct` on Hugging Face, then
   `hf download meta-llama/Llama-3.2-1B-Instruct --include "original/*" --local-dir ~/llama-chatbot/Llama-3.2-1B-Instruct`
3. **Export:** run `bash export_model.sh` (about 24 minutes) to create `llama3_1B_et11.pte`.
4. **Phone:** enable USB debugging, connect the phone, then run `push_to_phone.bat` in Command Prompt.
5. **App:** open the `LlamaDemo` folder in Android Studio, wait for Gradle sync, then click **Run**.
6. **In the app:** Load local model -> Model `llama3_1B_et11.pte`, Tokenizer `tokenizer.model`,
   Backend XNNPACK, Model Type LLAMA_3 -> paste `system_prompt.txt` into System Prompt -> Load Model.

> The export (ExecuTorch 1.1.0) must match the app's runtime (`org.pytorch:executorch-android:1.1.0`).
> A model exported with a different version fails with ExecuTorch Error 0x12.

## Results
| Measure | Result |
|---|---|
| Original checkpoint | 2.4 GB |
| Exported model (`llama3_1B_et11.pte`) | 784 MB |
| Model load time on phone | 0.79-1.03 s |
| Generation speed | 8.4-10.8 tokens/s |
| Memory used by app | about 2.5-2.6 GB of 4 GB |
| Network needed | None |

## Notes
Model files are too large for the repository itself (GitHub's 100 MB file limit), so the exported `.pte` model, tokenizer and Llama licence files are attached to the v1.0 release instead. The original Llama checkpoint is not redistributed.
