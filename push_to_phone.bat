@echo off
REM Copy the model and tokenizer to the phone (Windows Command Prompt, phone connected with USB debugging)
cd /d "%USERPROFILE%\llama-chatbot"
set PATH=%PATH%;%LOCALAPPDATA%\Android\Sdk\platform-tools
adb devices
adb shell mkdir -p /data/local/tmp/llama
adb push llama3_1B_et11.pte /data/local/tmp/llama/
adb push tokenizer.model /data/local/tmp/llama/
adb shell ls -la /data/local/tmp/llama/
