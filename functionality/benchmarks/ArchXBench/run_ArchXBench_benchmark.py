#!/usr/bin/env python3
"""
run_ArchXBench_benchmark.py

Benchmark runner for ArchXBench designs using the VeriOpt multi-role LLM flow.
Analogous to run_RTLLM_benchmark.py but adapted for ArchXBench's directory
layout and file-naming conventions.

Usage:
    python run_ArchXBench_benchmark.py                        # run all levels
    python run_ArchXBench_benchmark.py --levels 0 1a 1b       # run specific levels
    python run_ArchXBench_benchmark.py --max_iter 5           # set max iterations
    python run_ArchXBench_benchmark.py --designs barrel_shifter mux2to1  # specific designs only
"""

import os
import subprocess
import sys
import csv
import argparse
import re
from pathlib import Path


def find_design_directories(root_dir, levels=None):
    """Find ArchXBench design directories containing problem-description.txt and a tb*.v file.

    Args:
        root_dir: Root of the ArchXBench benchmark (e.g. 'ArchXBench/')
        levels: Optional list of level strings to include (e.g. ['0', '1a', '2']).
                If None, all levels are included.

    Returns:
        List of (level_name, design_path) tuples.
    """
    design_dirs = []
    root = Path(root_dir)

    for level_dir in sorted(root.iterdir()):
        if not level_dir.is_dir() or not level_dir.name.startswith("level-"):
            continue

        # Extract the level identifier (e.g. '0', '1a', '1b', '2', ...)
        level_id = level_dir.name.replace("level-", "")
        if levels is not None and level_id not in levels:
            continue

        for design_dir in sorted(level_dir.iterdir()):
            if not design_dir.is_dir():
                continue
            # Must have problem-description.txt
            if not (design_dir / "problem-description.txt").exists():
                continue
            # Must have at least one tb*.v file
            has_tb = any(
                f.suffix == ".v" and f.stem.startswith("tb")
                for f in design_dir.iterdir()
                if f.is_file()
            )
            if has_tb:
                design_dirs.append((level_dir.name, design_dir))

    return design_dirs


def run_veriopt_on_design(design_path, max_iter=10, script='veriopt_archx_v3.py', 
                          output_dir='outputs_archx', provider=None, model=None):
    """Run the ArchXBench script on a single design and return (passed, iterations)."""
    cmd = [
        sys.executable, script, 
        '--design', str(design_path), 
        '--max_iter', str(max_iter), 
        '--output_dir', output_dir
    ]
    if provider:
        cmd.extend(['--provider', provider])
    if model:
        cmd.extend(['--model', model])

    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=600)  # 10 min timeout per design
        output = result.stdout + result.stderr
        print("Output for " + design_path.name + ":\n" + output + "\n")

        # Parse for success (handling both v2 and v3 output patterns)
        if "passed" in output.lower():
            # Check for "passed at iteration 0" or "passed on first attempt" (v3)
            if "passed at iteration 0" in output or "passed on first attempt" in output:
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


def load_existing_results(csv_path: str) -> list[dict]:
    """Load previously saved results from CSV, if it exists."""
    results = []
    path = Path(csv_path)
    if path.exists():
        with open(path, newline='') as f:
            reader = csv.DictReader(f)
            for row in reader:
                results.append(row)
    return results


def main():
    parser = argparse.ArgumentParser(
        description="Run VeriOpt on the ArchXBench benchmark suite"
    )
    parser.add_argument(
        "--levels", nargs="*", default=None,
        help="Specific levels to run (e.g. 0 1a 1b 2 3 4 5 6). Default: all levels."
    )
    parser.add_argument(
        "--designs", nargs="*", default=None,
        help="Specific design directory names to run (e.g. barrel_shifter mux2to1). Default: all designs."
    )
    parser.add_argument(
        "--max_iter", type=int, default=5,
        help="Max iterations per design (default: 5)"
    )
    parser.add_argument(
        "--script", default="veriopt_archx_v3.py",
        help="Which veriopt script to run (default: veriopt_archx_v3.py)"
    )
    parser.add_argument(
        "--output_csv", default="archxbench_results.csv",
        help="Output CSV file name (default: archxbench_results.csv)"
    )
    parser.add_argument(
        "--output_dir", default="outputs_archx",
        help="Output directory for design files (default: outputs_archx)"
    )
    parser.add_argument("--provider", type=str, default=None, help="LLM provider")
    parser.add_argument("--model", type=str, default=None, help="LLM model")
    args = parser.parse_args()

    benchmark_root = Path('../ArchXBench')
    if not benchmark_root.exists():
        # Also try current directory
        benchmark_root = Path('ArchXBench')
    if not benchmark_root.exists():
        print(f"Error: ArchXBench directory not found at ../ArchXBench or ./ArchXBench")
        print("Make sure you run this script from the 'ArchXbench_Scripts' or 'functionality' directory.")
        return

    design_entries = find_design_directories(benchmark_root, levels=args.levels)

    # Optionally filter by specific design names
    if args.designs:
        allowed = set(args.designs)
        design_entries = [(lvl, d) for lvl, d in design_entries if d.name in allowed]

    print(f"Found {len(design_entries)} design directories")
    if args.levels:
        print(f"  Levels filter: {args.levels}")
    if args.designs:
        print(f"  Designs filter: {args.designs}")

    # Load any existing results from a previous (crashed) run
    existing_results = load_existing_results(args.output_csv)
    completed_designs = {r['Design'] for r in existing_results}
    results = list(existing_results)

    if completed_designs:
        print(f"Loaded {len(completed_designs)} existing results from {args.output_csv}")

    # Filter out already-completed designs
    remaining = [(lvl, d) for lvl, d in design_entries if d.name not in completed_designs]
    print(f"Total designs: {len(design_entries)} | Already done: {len(completed_designs)} | Remaining: {len(remaining)}")

    for level_name, design_path in remaining:
        print("\n" + "="*60)
        print("Running: [" + level_name + "] " + design_path.name)
        print("="*60)
        passed, iterations = run_veriopt_on_design(
            design_path, 
            max_iter=args.max_iter, 
            script=args.script, 
            output_dir=args.output_dir,
            provider=args.provider,
            model=args.model
        )
        results.append({
            'Level': level_name,
            'Design': design_path.name,
            'Design Path': str(design_path),
            'Passed': 'Yes' if passed else 'No',
            'Iterations': iterations
        })

        # Write CSV after each design (crash-resilient)
        with open(args.output_csv, 'w', newline='') as csvfile:
            fieldnames = ['Level', 'Design', 'Design Path', 'Passed', 'Iterations']
            writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(results)

    # Print summary
    total = len(results)
    passed_count = sum(1 for r in results if r['Passed'] == 'Yes')
    print("\n" + "="*60)
    print(f"Benchmark complete: {passed_count}/{total} designs passed")
    print(f"Results written to {args.output_csv}")

    # Per-level summary
    level_stats = {}
    for r in results:
        lvl = r['Level']
        if lvl not in level_stats:
            level_stats[lvl] = {'total': 0, 'passed': 0}
        level_stats[lvl]['total'] += 1
        if r['Passed'] == 'Yes':
            level_stats[lvl]['passed'] += 1

    print("\nPer-level breakdown:")
    for lvl in sorted(level_stats.keys()):
        s = level_stats[lvl]
        print(f"  {lvl}: {s['passed']}/{s['total']} passed")


if __name__ == "__main__":
    main()

