#!/bin/bash
#SBATCH --time=24:00:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=128G
#SBATCH --job-name=archx_llama_run
#SBATCH --output=archx_llama_run%a_%j.log
#
# run_archx_v3_single_run_llama.sh — Run one full ArchXBench pass with Llama.
#
# Usage:
#   sbatch run_archx_v3_single_run_llama.sh 2        # Run number 2
#   sbatch run_archx_v3_single_run_llama.sh 5        # Run number 5

# --- Configuration ---
SCRIPT_NAME="veriopt_archx_v3.py"
OUTPUT_PREFIX="outputs_archx_v3_llama"
CSV_PREFIX="archxbench_v3_llama_results"
PROVIDER="openrouter"
MODEL="meta-llama/llama-3.3-70b-instruct"

# --- Get run number ---
RUN_NUM="${1:-1}"
echo "Starting ArchXBench Llama run $RUN_NUM"

# --- Setup environment ---
module load anaconda || true
module load synopsys || true
eval "$(conda shell.bash hook)" 2>/dev/null || true
conda activate myenv || source activate myenv || true
export PATH=$HOME/local/bin:$PATH

# --- Run benchmark ---
# Execute from the ArchXbench_Scripts directory
cd /groups/srahman/Alex/VeriOpt/functionality/ArchXbench_Scripts

python run_ArchXBench_benchmark.py \
  --script "$SCRIPT_NAME" \
  --output_dir "${OUTPUT_PREFIX}_run${RUN_NUM}" \
  --output_csv "${CSV_PREFIX}_run${RUN_NUM}.csv" \
  --provider "$PROVIDER" \
  --model "$MODEL" \
  --max_iter 5

echo "ArchXBench Llama Run $RUN_NUM complete!"
