#!/bin/bash
#SBATCH --time=12:00:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --job-name=rtllm_openai_run
#SBATCH --output=rtllm_openai_run%j.log
#
# run_RTLLM_v3_single_run_openai.sh — Run one full RTLLM benchmark pass with OpenAI (GPT-4o).
#
# Usage:
#   sbatch run_RTLLM_v3_single_run_openai.sh 2        # Run number 2
#   sbatch run_RTLLM_v3_single_run_openai.sh 5        # Run number 5

# --- Configuration ---
SCRIPT_NAME="veriopt_main_v3.py"
OUTPUT_PREFIX="RTLLM_openai_v3/outputs"
CSV_PREFIX="RTLLM_openai_v3/results"
PROVIDER="openai"
MODEL="gpt-4o"

# --- Get run number ---
RUN_NUM="${1:-1}"
echo "Starting RTLLM OpenAI run $RUN_NUM with $MODEL"

# --- Setup environment ---
module load anaconda || true
module load synopsys || true
eval "$(conda shell.bash hook)" 2>/dev/null || true
conda activate myenv || source activate myenv || true
export PATH=$HOME/local/bin:$PATH

# --- Run benchmark ---
cd /groups/srahman/Alex/VeriOpt/functionality
mkdir -p RTLLM_openai_v3

python run_RTLLM_benchmark.py \
  --script "$SCRIPT_NAME" \
  --output_dir "${OUTPUT_PREFIX}_run${RUN_NUM}" \
  --results_csv "${CSV_PREFIX}_run${RUN_NUM}.csv" \
  --provider "$PROVIDER" \
  --model "$MODEL" \
  --max_iter 5

echo "RTLLM OpenAI Run $RUN_NUM complete!"

