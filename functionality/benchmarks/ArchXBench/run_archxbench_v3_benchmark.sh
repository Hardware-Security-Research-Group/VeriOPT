#!/bin/bash
#SBATCH --time=48:00:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --job-name=archx_v3
#SBATCH --output=archxbench_v3_%j.log
#
# run_archxbench_v3_benchmark.sh
# Run the full ArchXBench benchmark using veriopt_archx_v3.py
#
# Usage:
#   sbatch run_archxbench_v3_benchmark.sh
#
#   # Or to resume from a specific design:
#   sbatch run_archxbench_v3_benchmark.sh level-2/alu

# --- Setup environment ---
module load anaconda || true
eval "$(conda shell.bash hook)" 2>/dev/null || true
conda activate myenv || source activate myenv || true
export PATH=$HOME/local/bin:$PATH

# --- Configuration ---
cd /groups/srahman/Alex/VeriOpt/functionality/ArchXbench_Scripts

BENCHMARK_DIR="../ArchXBench"
SCRIPT="veriopt_archx_v3.py"
OUTPUT_DIR="outputs_archx_v3"
RESULTS_CSV="archxbench_v3_results.csv"
MAX_ITER=5
START_FROM="${1:-}"  # Optional: first argument is "level-X/design_name" to start from

# --- Discover designs ---
# Build a list of all designs: "level-0/barrel_shifter" etc.
DESIGNS=()
for level_dir in $(ls -d "$BENCHMARK_DIR"/level-* 2>/dev/null | sort); do
    level_name=$(basename "$level_dir")
    for design_dir in $(ls -d "$level_dir"/*/ 2>/dev/null | sort); do
        design_name=$(basename "$design_dir")
        # Must have problem-description.txt and a tb*.v file
        if [ -f "$design_dir/problem-description.txt" ] && ls "$design_dir"/tb*.v 1>/dev/null 2>&1; then
            DESIGNS+=("$level_name/$design_name")
        fi
    done
done

TOTAL=${#DESIGNS[@]}
COUNT=0
PASSED=0
FAILED=0

STARTED=false
if [ -z "$START_FROM" ]; then
    STARTED=true
fi

echo "============================================================"
echo "ArchXBench V3 Benchmark"
echo "Script:  $SCRIPT"
echo "Output:  $OUTPUT_DIR"
echo "Results: $RESULTS_CSV"
echo "Max iterations: $MAX_ITER"
echo "Total designs found: $TOTAL"
if [ -n "$START_FROM" ]; then
    echo "Starting from: $START_FROM"
fi
echo "============================================================"

# Write CSV header (only if starting fresh)
if [ -z "$START_FROM" ]; then
    echo "Level,Design,Passed,Iterations" > "$RESULTS_CSV"
fi

for entry in "${DESIGNS[@]}"; do
    level_name=$(dirname "$entry")
    design_name=$(basename "$entry")
    design_path="$BENCHMARK_DIR/$entry"

    # Skip until we reach start_from
    if [ "$STARTED" = false ]; then
        if [ "$entry" = "$START_FROM" ]; then
            STARTED=true
        else
            continue
        fi
    fi

    COUNT=$((COUNT + 1))
    echo ""
    echo "============================================================"
    echo "[$COUNT/$TOTAL] Running: [$level_name] $design_name"
    echo "============================================================"

    # Run with timeout (10 minutes per design)
    if timeout 600 python "$SCRIPT" \
        --design "$design_path" \
        --max_iter "$MAX_ITER" \
        --output_dir "$OUTPUT_DIR" 2>&1 | tee /tmp/archx_v3_last.log; then

        # Check if it passed
        if grep -q "passed" /tmp/archx_v3_last.log; then
            ITER=$(grep -o "passed.*iteration [0-9]*" /tmp/archx_v3_last.log | grep -o "[0-9]*$" | tail -1)
            echo "$level_name,$design_name,Yes,${ITER:-0}" >> "$RESULTS_CSV"
            PASSED=$((PASSED + 1))
        else
            echo "$level_name,$design_name,No,$MAX_ITER" >> "$RESULTS_CSV"
            FAILED=$((FAILED + 1))
        fi
    else
        echo "Timeout or error for $design_name"
        echo "$level_name,$design_name,No,timeout" >> "$RESULTS_CSV"
        FAILED=$((FAILED + 1))
    fi

    echo "Progress: $COUNT/$TOTAL designs | $PASSED passed | $FAILED failed"

done

echo ""
echo "============================================================"
echo "Benchmark complete: $PASSED/$COUNT designs passed"
echo "Results written to $RESULTS_CSV"
echo "============================================================"

