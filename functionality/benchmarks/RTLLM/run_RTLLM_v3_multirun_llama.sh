#!/bin/bash
#
# run_RTLLM_v3_multirun_llama.sh — Submit 9 parallel SLURM jobs (runs 2-10) for RTLLM Llama.
#
# Usage:
#   bash run_RTLLM_v3_multirun_llama.sh
#
#   # Or specify a custom range:
#   bash run_RTLLM_v3_multirun_llama.sh 2 10

START_RUN="${1:-2}"
END_RUN="${2:-10}"

echo "============================================================"
echo "Submitting RTLLM Llama benchmark runs $START_RUN to $END_RUN"
echo "============================================================"

cd /groups/srahman/Alex/VeriOpt/functionality

for RUN_NUM in $(seq $START_RUN $END_RUN); do
    echo "Submitting RTLLM Llama run $RUN_NUM..."
    sbatch --job-name="rtllm_llama_run${RUN_NUM}" \
           --output="rtllm_llama_run${RUN_NUM}_%j.log" \
           run_RTLLM_v3_single_run_llama.sh "$RUN_NUM"
done

echo ""
echo "All RTLLM Llama jobs submitted! Check status with: squeue -u \$USER"
