# Weekly Logbook

Project: On-device customer support chatbot (Llama 3.2 1B + ExecuTorch on Android)
Student: Navya Tati (2463845) - MOD009764 Professional Experience Computing Project 1

| Date | Methodology stage | Activity | Outcome / evidence |
|---|---|---|---|
| 6-9 Dec 2026 | Literature review | Keyword search (Google Scholar, arXiv, ACM DL); read Arm learning path | Keyword list and summaries of 13 sources |
| 6 Dec 2026 | 1. Environment | Set up WSL2 (Ubuntu), Python 3.12, Git, Android Studio, Android SDK and NDK | Working toolchain |
| 6 Dec 2026 | 1. Environment | Built ExecuTorch; disabled unneeded Qualcomm backend; fixed build errors | ExecuTorch installed |
| 6 Dec 2026 | 2. Model export | Obtained Llama 3.2 1B Instruct access on Hugging Face; first export killed (out of memory); raised WSL2 memory to 6 GB + 32 GB swap | `.pte` model exported |
| 6 Dec 2026 | 3. Build & deploy | Built LlamaDemo app in Android Studio; installed on Redmi Note 11; copied model with adb | App installed on phone |
| 6 Dec 2026 | 3. Build & deploy | Model failed to load (ExecuTorch Error 0x12); found version mismatch; re-exported with ExecuTorch 1.1.0 + PyTorch 2.10 | `llama3_1B_et11.pte` (784 MB) loads in under 1 s |
| 9 Dec 2026 | 4. Configure & test | Set customer-support system prompt; tested 6 support queries; recorded speed, time and memory | Results tables and screenshots |
| 9 Dec 2026 | Reporting | Published repository; wrote final report | This repository; final report |
| 10 Dec 2026 | Reporting | Added Android Studio app, logbook and run instructions to GitHub; published model release v1.0 | Complete repository; release v1.0 |
