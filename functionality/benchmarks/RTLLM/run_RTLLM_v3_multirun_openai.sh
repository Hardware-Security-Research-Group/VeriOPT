#!/bin/bash
#
# run_RTLLM_v3_multirun_openai.sh — Submit 9 parallel SLURM jobs (runs 2-10) for OpenAI.
#
# Usage:
#   bash run_RTLLM_v3_multirun_openai.sh
#
#   # Or specify a custom range:
#   bash run_RTLLM_v3_multirun_openai.sh 2 10

START_RUN="${1:-2}"
END_RUN="${2:-10}"

echo "============================================================"
echo "Submitting RTLLM OpenAI benchmark runs $START_RUN to $END_RUN"
echo "============================================================"

cd /groups/srahman/Alex/VeriOpt/functionality

for RUN_NUM in $(seq $START_RUN $END_RUN); do
    echo "Submitting OpenAI run $RUN_NUM..."
    sbatch --job-name="rtllm_openai_run${RUN_NUM}" \
           --output="rtllm_openai_run${RUN_NUM}_%j.log" \
           run_RTLLM_v3_single_run_openai.sh "$RUN_NUM"
done

echo ""
echo "All OpenAI jobs submitted! Check status with: squeue -u \$USER"
echo "After all jobs complete, run: python aggregate_rtllm_results.py --csv_prefix RTLLM_openai_v3/results"

