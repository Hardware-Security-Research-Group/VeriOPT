#!/usr/bin/env python3
"""
aggregate_archx_results.py — Aggregate results from multiple ArchXBench runs
and compute pass@k metrics.

Reads per-run CSVs (archxbench_v3_results.csv, _run2.csv, ..., _run10.csv)
and produces:
  1. A summary CSV with per-design pass counts
  2. pass@k metrics for k=1,5,10 (overall and per-level)

Usage:
  python aggregate_archx_results.py
  python aggregate_archx_results.py --num_runs 10 --csv_prefix archxbench_v3_results
"""

import argparse
import csv
import sys
from pathlib import Path
from math import comb
from fractions import Fraction


def pass_at_k(n: int, c: int, k: int) -> float:
    """Return pass@k as a float in [0, 1]."""
    if k > n:
        raise ValueError(f"k ({k}) cannot be greater than n ({n})")
    if n - c < k:
        return 1.0
    numerator = comb(n - c, k)
    denominator = comb(n, k)
    frac = Fraction(denominator - numerator, denominator)
    return float(frac)


def main():
    parser = argparse.ArgumentParser(description="Aggregate ArchXBench multi-run results")
    parser.add_argument("--num_runs", type=int, default=10, help="Total number of runs (default: 10)")
    parser.add_argument("--csv_prefix", type=str, default="archxbench_v3_results",
                        help="CSV file prefix (default: archxbench_v3_results)")
    parser.add_argument("--output", type=str, default="archx_pass_summary.csv",
                        help="Output summary CSV (default: archx_pass_summary.csv)")
    args = parser.parse_args()

    num_runs = args.num_runs
    prefix = args.csv_prefix

    # Build list of CSV files to read
    # Run 1 = {prefix}.csv, Run N = {prefix}_runN.csv
    csv_files = {}
    for run in range(1, num_runs + 1):
        path = Path(f"{prefix}_run{run}.csv")
        if run == 1 and not path.exists():
            path = Path(f"{prefix}.csv")

        if path.exists():
            csv_files[run] = path
        else:
            print(f"Warning: {path} not found, skipping run {run}")

    if not csv_files:
        print("Error: No CSV files found!")
        sys.exit(1)

    print(f"Found {len(csv_files)} run CSVs out of {num_runs} expected")

    # Read all CSVs: design -> {run_num: passed_bool, level: str}
    design_results = {}  # design_name -> {run_num: "Yes"/"No"}
    design_levels = {}   # design_name -> level
    all_designs = []     # preserve order from first CSV

    for run_num, path in sorted(csv_files.items()):
        with open(path, newline='') as f:
            reader = csv.DictReader(f)
            for row in reader:
                design = row['Design']
                passed = row['Passed']
                level = row.get('Level', 'unknown')

                if design not in design_results:
                    design_results[design] = {}
                    design_levels[design] = level
                    all_designs.append(design)

                design_results[design][run_num] = passed

    # Write summary CSV
    with open(args.output, 'w', newline='') as f:
        run_cols = [f"run_{r}" for r in range(1, num_runs + 1)]
        fieldnames = ['Level', 'Design'] + run_cols + ['total_passes', f'pass_rate_of_{len(csv_files)}']
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()

        for design in all_designs:
            row = {'Level': design_levels[design], 'Design': design}
            passes = 0
            for run in range(1, num_runs + 1):
                result = design_results.get(design, {}).get(run, "N/A")
                row[f"run_{run}"] = result
                if result == "Yes":
                    passes += 1
            row['total_passes'] = passes
            row[f'pass_rate_of_{len(csv_files)}'] = f"{passes}/{len(csv_files)}"
            writer.writerow(row)

    print(f"Summary written to {args.output}")

    # Compute pass@k metrics
    n = len(csv_files)  # number of runs available
    total_designs = len(all_designs)

    print(f"\n{'='*60}")
    print(f"Overall Pass@k Results (N={n} runs, {total_designs} designs)")
    print(f"{'='*60}")

    for k in [1, 5, 10]:
        if k > n:
            print(f"pass@{k}: N/A (k > n={n})")
            continue

        total_pass_at_k = 0.0
        for design in all_designs:
            c = sum(1 for run in range(1, num_runs + 1)
                    if design_results.get(design, {}).get(run) == "Yes")
            total_pass_at_k += pass_at_k(n, c, k)

        avg_pass_at_k = total_pass_at_k / total_designs
        print(f"pass@{k}: {avg_pass_at_k:.4f} ({avg_pass_at_k*100:.2f}%)")

    # Per-level pass@k
    levels = sorted(set(design_levels.values()))
    if len(levels) > 1:
        print(f"\n{'='*60}")
        print("Per-Level Pass@k Breakdown")
        print(f"{'='*60}")

        for level in levels:
            level_designs = [d for d in all_designs if design_levels[d] == level]
            print(f"\n{level} ({len(level_designs)} designs):")
            for k in [1, 5, 10]:
                if k > n:
                    print(f"  pass@{k}: N/A")
                    continue
                total = 0.0
                for design in level_designs:
                    c = sum(1 for run in range(1, num_runs + 1)
                            if design_results.get(design, {}).get(run) == "Yes")
                    total += pass_at_k(n, c, k)
                avg = total / len(level_designs) if level_designs else 0
                print(f"  pass@{k}: {avg:.4f} ({avg*100:.2f}%)")

    # Simple pass rate
    total_passes_all = sum(
        1 for design in all_designs
        for run in range(1, num_runs + 1)
        if design_results.get(design, {}).get(run) == "Yes"
    )
    total_attempts = total_designs * n
    print(f"\nSimple pass rate: {total_passes_all}/{total_attempts} "
          f"({total_passes_all/total_attempts*100:.2f}%)")


if __name__ == "__main__":
    main()

