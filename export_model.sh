#!/usr/bin/env bash
# Export Llama 3.2 1B Instruct to an ExecuTorch .pte file (XNNPACK, 4-bit).
set -e
source ~/llama-chatbot/venv-et11/bin/activate
cd ~
python -m executorch.extension.llm.export.export_llm \
  base.model_class="llama3_2" \
  base.checkpoint="$HOME/llama-chatbot/Llama-3.2-1B-Instruct/original/consolidated.00.pth" \
  base.params="$HOME/llama-chatbot/Llama-3.2-1B-Instruct/original/params.json" \
  model.use_kv_cache=True \
  model.use_sdpa_with_kv_cache=True \
  model.dtype_override="fp32" \
  backend.xnnpack.enabled=True \
  backend.xnnpack.extended_ops=True \
  quantization.qmode="8da4w" \
  quantization.group_size=64 \
  quantization.embedding_quantize=\'4,32\' \
  export.max_seq_length=1024 \
  export.max_context_length=1024 \
  base.metadata='"{\"get_bos_id\":128000, \"get_eos_ids\":[128009, 128001]}"' \
  export.output_name="llama3_1B_et11.pte"
ls -lh ~/llama3_1B_et11.pte
