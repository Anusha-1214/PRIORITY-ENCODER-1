# 4-to-2 Priority Encoder in Verilog

A 4-to-2 priority encoder designed using Verilog HDL.

The encoder checks four input signals and generates a 2-bit binary
output corresponding to the highest-priority active input.

## Priority

The priority order is:

```text
I[3] > I[2] > I[1] > I[0]
