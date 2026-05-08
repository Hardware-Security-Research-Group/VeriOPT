#!/usr/bin/env python3

import os
import subprocess
import csv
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

def run_veriopt_on_design(design_path, max_iter=10, output_dir="outputs_RTLLM_Llama"):
    """Run veriopt_main_v2.py on a single design and return (passed, iterations)"""
    cmd = [
        'python3', 'veriopt_main_v2.py',
        '--design', str(design_path),
        '--max_iter', str(max_iter),
        '--output_dir', output_dir
    ]
    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=3600)  # 1 hour timeout per design
        output = result.stdout + result.stderr
        print(f"Output for {design_path.name}:\n{output}\n")

        # Parse for success
        if "passed at iteration" in output:
            # Find the last occurrence
            lines = output.split('\n')
            for line in reversed(lines):
                if "passed at iteration" in line:
                    # Extract iteration number
                    parts = line.split("passed at iteration")
                    if len(parts) > 1:
                        try:
                            iteration = int(parts[1].strip().split()[0])
                            return True, iteration
                        except ValueError:
                            pass
            return True, max_iter  # If can't parse, assume passed at max
        else:
            return False, max_iter
    except subprocess.TimeoutExpired:
        print(f"Timeout for {design_path}")
        return False, max_iter
    except Exception as e:
        print(f"Error running {design_path}: {e}")
        return False, max_iter

def main():
    allowed_designs = {
        'multi_16bit', 'right_shifter', 'serial2parallel', 'parallel2serial',
        'pulse_detect', 'fsm', 'width_8to16', 'traffic_light',
        'calendar', 'RAM', 'alu', 'pe'
    }
    output_dir = "outputs_RTLLM_Llama"
    benchmark_root = Path('RTLLM')
    designs = find_design_directories(benchmark_root)
    designs = [d for d in designs if d.name in allowed_designs]
    print(f"Found {len(designs)} design directories")
    print(f"Output directory: {output_dir}")

    results = []
    for design in designs:
        print(f"Running on {design}")
        passed, iterations = run_veriopt_on_design(design, max_iter=5, output_dir=output_dir)
        results.append({
            'Design Path': str(design),
            'Passed': 'Yes' if passed else 'No',
            'Iterations': iterations
        })

    # Write to CSV
    csv_file = f'{output_dir}_results.csv'
    with open(csv_file, 'w', newline='') as csvfile:
        fieldnames = ['Design Path', 'Passed', 'Iterations']
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(results)

    print(f"Benchmark complete. Results written to {csv_file}")

if __name__ == "__main__":
    main()

