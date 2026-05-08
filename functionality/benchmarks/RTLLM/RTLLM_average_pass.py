#!/usr/bin/env python3
"""
Batch calculate pass@k metrics for multiple RTLLM designs.

Usage:
  python batchCalculatePass.py

Outputs pass@1 and pass@5 for each design, plus the overall average.
"""
from calculatePass import pass_at_k

# Data from your spreadsheet: (design_name, n, c)
# n = total samples, c = number that passed
DESIGNS = [
    ("accu", 10, 7),
    ("adder 8bit", 10, 10),
    ("adder 16bit", 10, 10),
    ("adder 32bit", 10, 10),
    ("adder 64bit", 10, 3),  # 3? from your sheet
    ("multi 8bit", 10, 9),
    ("multi 16bit", 10, 9),
    ("multi pipe 4bit", 10, 10),
    ("multi pipe 8bit", 10, 0),
    ("div 8bit", 10, 0),  # blank in sheet, assuming 0
    ("div 16bit", 10, 4),
    ("JC counter", 10, 10),
    ("right shifter", 10, 10),
    ("mux", 10, 0),  # blank in sheet, assuming 0
    ("counter 12", 10, 9),
    ("freq div", 10, 10),
    ("signal generator", 10, 9),
    ("serial2parallel", 10, 5),
    ("parallel2serial", 10, 4),
    ("pulse detect", 10, 0),
    ("edge detect", 10, 10),
    ("FSM", 10, 0),
    ("width 8to16", 10, 10),
    ("traffic light", 10, 2),
    ("calendar", 10, 10),
    ("RAM", 10, 10),
    ("asyn fifo", 10, 0),
    ("ALU", 10, 4),
    ("PE", 10, 10),
]


def main():
    print(f"{'Design':<20} {'N':>4} {'C':>4} {'pass@1':>10} {'pass@5':>10}")
    print("-" * 54)
    
    pass1_values = []
    pass5_values = []
    
    for design, n, c in DESIGNS:
        p1 = pass_at_k(n, c, 1)
        p5 = pass_at_k(n, c, 5)
        
        pass1_values.append(p1)
        pass5_values.append(p5)
        
        print(f"{design:<20} {n:>4} {c:>4} {p1:>10.4f} {p5:>10.4f}")
    
    print("-" * 54)
    avg_pass1 = sum(pass1_values) / len(pass1_values)
    avg_pass5 = sum(pass5_values) / len(pass5_values)
    
    print(f"{'AVERAGE':<20} {'':>4} {'':>4} {avg_pass1:>10.4f} {avg_pass5:>10.4f}")
    print()
    print(f"Final pass@1: {avg_pass1:.4f} ({avg_pass1*100:.2f}%)")
    print(f"Final pass@5: {avg_pass5:.4f} ({avg_pass5*100:.2f}%)")


if __name__ == "__main__":
    main()

