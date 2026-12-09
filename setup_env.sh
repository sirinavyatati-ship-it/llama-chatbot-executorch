#!/usr/bin/env bash
# Run in Ubuntu (WSL2). Creates a Python 3.12 environment with ExecuTorch 1.1.0.
set -e
cd ~/llama-chatbot
python3 -m venv venv-et11
source venv-et11/bin/activate
pip install executorch==1.1.0 --extra-index-url https://download.pytorch.org/whl/cpu
pip install "torch==2.10.0" --index-url https://download.pytorch.org/whl/cpu
python -c "import torch, executorch; print('OK', torch.__version__)"
