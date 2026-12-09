# On-Device Customer Support Chatbot (Llama 3.2 1B + ExecuTorch on Android)

Final project (Assessment Component 011). A customer support chatbot that runs **fully offline** on an Arm-based Android phone, using Meta's **Llama 3.2 1B Instruct** exported with **ExecuTorch** and the **XNNPACK** backend.

Based on Arm's learning path: *Build a customer support chatbot on Android with Llama and ExecuTorch*.

## Hardware
| | |
|---|---|
| Development PC | ASUS Vivobook, Windows 11 + Ubuntu (WSL2) |
| Phone | Xiaomi Redmi Note 11 (2201117TI), Snapdragon 680 (8x Arm cores, up to 2.4 GHz), 4 GB RAM, Android 13 / HyperOS 1.0.6.0 |

## Software versions
- Python 3.12
- **ExecuTorch 1.1.0** (must match the version used by the Android app)
- **PyTorch 2.10.0 (CPU)**
- Android Studio, Android SDK Platform-Tools (`adb`)
- App: `executorch-examples/llm/android/LlamaDemo` (uses `org.pytorch:executorch-android:1.1.0`)

## Steps
1. Create a Python environment and install ExecuTorch: see `setup_env.sh`
2. Download Llama 3.2 1B Instruct from Hugging Face (licence approval required)
3. Export the model to `.pte`: see `export_model.sh`
4. Copy model and tokenizer to the phone: see `push_to_phone.bat`
5. Open `LlamaDemo` in Android Studio, Build > Assemble Project, Run on phone
6. In the app: Backend = XNNPACK, Model Type = LLAMA_3, set the system prompt in `system_prompt.txt`

## Results
| Measure | Result |
|---|---|
| Original checkpoint (`consolidated.00.pth`) | 2.4 GB |
| Exported model (`llama3_1B_et11.pte`) | 784 MB (4-bit weights, 8-bit dynamic activations) |
| Model load time on phone | 0.79 to 1.03 s |
| Generation speed | 8.4 to 10.8 tokens/s |
| Memory used by app | about 2.5 to 2.6 GB |
| Network needed | None (fully on-device) |

## Problems solved
- **Qualcomm SDK download failure** during build: disabled with `-DEXECUTORCH_BUILD_QNN=OFF`
- **Export killed (out of memory)**: WSL2 memory raised to 6 GB with 32 GB swap (`.wslconfig`)
- **Error 0x12 (Invalid argument) on phone**: model exported with a newer ExecuTorch than the app; re-exported with ExecuTorch 1.1.0 + PyTorch 2.10

## Notes
Model weights and the `.pte` file are **not** included in this repository (licence terms and GitHub's 100 MB file limit).
