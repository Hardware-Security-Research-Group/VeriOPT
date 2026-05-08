#!/usr/bin/env python3

import os
import subprocess
import csv
import argparse
import re
import sys
from pathlib import Path

def find_design_directories(root_dir):
    """Recursively find directories containing design_description.txt, testbench.v, and verified_*.v"""
    design_dirs = []
    for root, dirs, files in os.walk(root_dir):
        if 'design_description.txt' in files and 'testbench.v' in files:
            # Check for verified_*.v
            has_verified = any(f.startswith('verified_') and f.endswith('.v') for f in files)
            if has_verified:
                design_dirs.append(Path(root))
    return design_dirs

def run_veriopt_on_design(design_path, max_iter=10, output_dir="outputs_RTLLM",
                          script="veriopt_main_v3.py", provider=None, model=None):
    """Run the VeriOpt script on a single design and return (passed, iterations)"""
    cmd = [
        'python3', script,
        '--design', str(design_path),
        '--max_iter', str(max_iter),
        '--output_dir', output_dir
    ]
    if provider:
        cmd.extend(['--provider', provider])
    if model:
        cmd.extend(['--model', model])

    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=3600)  # 1 hour timeout per design
        output = result.stdout + result.stderr
        print(f"Output for {design_path.name}:\n{output}\n")

        # Parse for success (handling both v2 and v3 output patterns)
        if "passed" in output.lower():
            # Check for "passed on first attempt" (v3)
            if "passed on first attempt" in output:
                return True, 0
            
            # Check for "passed at [fix] iteration X"
            pattern = r"passed at (?:fix )?iteration (\d+)"
            m = re.search(pattern, output)
            if m:
                return True, int(m.group(1))

            return True, max_iter  # Fallback if "passed" is present but can't parse iteration
        else:
            return False, max_iter
    except subprocess.TimeoutExpired:
        print(f"Timeout for {design_path}")
        return False, max_iter
    except Exception as e:
        print(f"Error running {design_path}: {e}")
        return False, max_iter

def main():
    parser = argparse.ArgumentParser(description="Run RTLLM benchmark on all designs")
    parser.add_argument("--max_iter", type=int, default=5, help="Max iterations per design")
    parser.add_argument("--output_dir", type=str, default="outputs_RTLLM", help="Output directory")
    parser.add_argument("--results_csv", type=str, default="benchmark_results.csv", help="Results CSV file")
    parser.add_argument("--script", type=str, default="veriopt_main_v3.py", help="VeriOpt script to run")
    parser.add_argument("--provider", type=str, default=None, help="LLM provider")
    parser.add_argument("--model", type=str, default=None, help="LLM model")
    args = parser.parse_args()

    allowed_designs = {
        'accu', 'adder_8bit', 'adder_16bit', 'adder_32bit', 'adder_pipe_64bit',
        'multi_8bit', 'multi_16bit', 'multi_pipe_4bit', 'multi_pipe_8bit',
        'radix2_div', 'div_16bit', 'JC_counter', 'right_shifter', 'counter_12',
        'freq_div', 'signal_generator', 'serial2parallel', 'parallel2serial',
        'pulse_detect', 'edge_detect', 'fsm', 'width_8to16', 'traffic_light',
        'calendar', 'RAM', 'asyn_fifo', 'alu', 'pe'
    }
    benchmark_root = Path('RTLLM')
    designs = find_design_directories(benchmark_root)
    designs = [d for d in designs if d.name in allowed_designs]
    print(f"Found {len(designs)} design directories")
    print(f"Output directory: {args.output_dir}")

    results = []
    for design in designs:
        print(f"Running on {design}")
        passed, iterations = run_veriopt_on_design(
            design, 
            max_iter=args.max_iter, 
            output_dir=args.output_dir,
            script=args.script,
            provider=args.provider,
            model=args.model
        )
        results.append({
            'Design Path': str(design),
            'Passed': 'Yes' if passed else 'No',
            'Iterations': iterations
        })

    # Write to CSV
    with open(args.results_csv, 'w', newline='') as csvfile:
        fieldnames = ['Design Path', 'Passed', 'Iterations']
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(results)

    print("Benchmark complete. Results written to benchmark_results.csv")

if __name__ == "__main__":
    main()

