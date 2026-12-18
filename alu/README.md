# ALU versions

| Version | What changed | Testbench result | Cells (N=8, Yosys) |
|---|---|---|---|
| v1_baseline | ALU from Harris Fig 5.15 | fails SLT on overflow (2 of 4 SLT cases, N=4) | 117 |

## Notes
- v1: first ALU, written from the spec. The testbench (alu_tb.v, N=4) shows SLT is wrong when A-B overflows: -8 vs 1 gives 0 (should be 1), and 7 vs -1 gives 1 (should be 0).
