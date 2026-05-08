#!/bin/bash
#
# run_archx_v3_multirun_llama.sh — Submit 9 parallel SLURM jobs (runs 2-10) for ArchXBench Llama.
#
# Usage:
#   bash run_archx_v3_multirun_llama.sh
#
# START_RUN="${1:-2}"
# END_RUN="${2:-10}"

START_RUN="${1:-2}"
END_RUN="${2:-10}"

echo "============================================================"
echo "Submitting ArchXBench Llama benchmark runs $START_RUN to $END_RUN"
echo "============================================================"

cd /groups/srahman/Alex/VeriOpt/functionality/ArchXbench_Scripts

for RUN_NUM in $(seq $START_RUN $END_RUN); do
    echo "Submitting ArchXBench Llama run $RUN_NUM..."
    sbatch --job-name="archx_llama_run${RUN_NUM}" \
           --output="archx_llama_run${RUN_NUM}_%j.log" \
           run_archx_v3_single_run_llama.sh "$RUN_NUM"
done

echo ""
echo "All ArchXBench Llama jobs submitted! Check status with: squeue -u \$USER"
