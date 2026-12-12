# Pipelined MAC

An unsigned 16×16 multiply–accumulate unit with a 36-bit accumulator. It accepts one operand pair per clock and adds the product two rising edges after capture. The accumulator wraps modulo 2³⁶. An active-high synchronous reset clears the pipeline and accumulator.

## Datapath

| RTL module | Multiplier | Accumulator adder |
| --- | --- | --- |
| `mac36_baseline` | Inferred `*` | Inferred `+` |
| `mac36_custom_mult` | Compressor tree and Kogge–Stone adder | Inferred `+` |
| `mac36_custom` | Compressor tree and Kogge–Stone adder | 32-bit Kogge–Stone adder with a four-bit carry extension |

The custom multiplier generates 256 partial products and reduces them to two rows with half adders and 3:2 and 4:2 compressors. A 32-bit Kogge–Stone adder produces the final product.

## Simulation

Install Icarus Verilog and run the shared MAC testbench against all three implementations:

```bash
bash simulation/run_mac_baseline.sh
bash simulation/run_mac_custom_mult.sh
bash simulation/run_mac_custom.sh +vcd
```

Each run checks 1,051 cycles covering latency, back-to-back inputs, reset with work in flight, carry into the upper accumulator bits, wraparound, and 1,000 pseudorandom operand pairs. `+vcd` writes `results/waveforms/mac36.vcd`.

Run the standalone compressor and multiplier tests from the repository root:

```bash
mkdir -p tmp
iverilog -g2012 -s tb_compressors -o tmp/compressors.vvp rtl/*.v tb/tb_compressors.v
vvp tmp/compressors.vvp
iverilog -g2012 -s tb_multiplier_16x16 -o tmp/multiplier.vvp rtl/*.v tb/tb_multiplier_16x16.v
vvp tmp/multiplier.vvp
```

## Synthesis

In one pre-layout 65 nm synthesis run, `mac36_custom` met a 1.60 ns clock constraint. The reported setup and hold margins were 0.0007 ns and 0.0107 ns. The simulation commands above use only the RTL and testbenches.
