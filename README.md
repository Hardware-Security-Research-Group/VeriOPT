# VeriOpt
RTL tool to generate functional code and optimize PPA using LLM


## RTLLM Benchmark Outputs (GPT-4o and Llama-70B)

This repository includes RTLLM benchmark artifacts organized by model family under:

- `functionality/benchmarks/RTLLM/openai_v3/RTLLM_openai_v3/`
- `functionality/benchmarks/RTLLM/llama70b/`

### OpenAI (GPT-4o) artifacts

Path: `functionality/benchmarks/RTLLM/openai_v3/RTLLM_openai_v3/`

Contains:
- Per-run output directories: `outputs_run1` ... `outputs_run10`
- Per-run CSV summaries: `results_run1.csv` ... `results_run10.csv`

### Llama-70B artifacts

Path: `functionality/benchmarks/RTLLM/llama70b/`

Contains:
- Per-run output directories: `outputs_RTLLM_Llama_run1` ... `outputs_RTLLM_Llama_run10`
- Per-run CSV summaries: `outputs_RTLLM_Llama_results_run1.csv` ... `outputs_RTLLM_Llama_results_run10.csv`

### Notes

- Run directories store detailed generation/evaluation outputs for each benchmark run.
- CSV files store per-run aggregate results and are intended for post-processing and comparison.
- Naming convention:
  - `runN` = benchmark run index `N` (1 to 10)
  - `openai_v3` = GPT-4o/OpenAI run set
  - `llama70b` = Llama-70B run set


## ArchXBench Benchmark Outputs (GPT-4o and Llama-70B)

This repository includes ArchXBench v3 benchmark artifacts organized by model family under:

- `functionality/benchmarks/ArchXBench/gpt4o/`
- `functionality/benchmarks/ArchXBench/llama70b/`

### GPT-4o artifacts

Path: `functionality/benchmarks/ArchXBench/gpt4o/`

Contains:
- Per-run output directories:
  - `outputs_archx_v3`
  - `outputs_archx_v3_run2` ... `outputs_archx_v3_run10`
- Per-run CSV summaries:
  - `archxbench_v3_results.csv`
  - `archxbench_v3_results_run2.csv` ... `archxbench_v3_results_run10.csv`

### Llama-70B artifacts

Path: `functionality/benchmarks/ArchXBench/llama70b/`

Contains:
- Per-run output directories:
  - `outputs_archx_v3_llama_run1` ... `outputs_archx_v3_llama_run10`
- Per-run CSV summaries:
  - `archxbench_v3_llama_results_run1.csv` ... `archxbench_v3_llama_results_run10.csv`

### Notes

- Output directories store detailed benchmark outputs for each run.
- CSV files store run-level aggregate metrics for analysis and comparison.
- Naming convention:
  - `runN` = benchmark run index `N` (1 to 10)
  - `gpt4o` = GPT-4o run set
  - `llama70b` = Llama-70B run set


## VerilogEval Benchmark Outputs (GPT-4o and Llama-70B)

This repository includes VerilogEval v3 benchmark artifacts organized by model family under:

- `functionality/benchmarks/VerilogEval/gpt4o/`
- `functionality/benchmarks/VerilogEval/llama70b/`

### GPT-4o artifacts

Path: `functionality/benchmarks/VerilogEval/gpt4o/`

Contains:
- Per-run output directories: `outputs_verilogeval_v3_run1` ... `outputs_verilogeval_v3_run10`
- Per-run CSV summaries:
  - `verilogeval_v3_benchmark_results.csv`
  - `verilogeval_v3_benchmark_results_run1.csv` ... `verilogeval_v3_benchmark_results_run10.csv`

### Llama-70B artifacts

Path: `functionality/benchmarks/VerilogEval/llama70b/`

Contains:
- Per-run output directories: `outputs_verilogeval_v3_llama_run1` ... `outputs_verilogeval_v3_llama_run10`
- Per-run CSV summaries:
  - `verilogeval_v3_llama_results.csv`
  - `verilogeval_v3_llama_results_run1.csv` ... `verilogeval_v3_llama_results_run10.csv`

### Notes

- Output directories store detailed benchmark outputs for each run.
- CSV files store run-level aggregate metrics for analysis and comparison.
- Naming convention:
  - `runN` = benchmark run index `N` (1 to 10)
  - `gpt4o` = GPT-4o run set
  - `llama70b` = Llama-70B run set
