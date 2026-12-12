#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
mkdir -p simulation/build results/waveforms
iverilog -g2012 -Wall -s tb_mac36 \
    -DMAC_DUT=mac36_custom \
    -o simulation/build/mac36_custom.vvp \
    rtl/half_adder.v \
    rtl/compressor_3_2.v \
    rtl/compressor_4_2_optimized.v \
    rtl/pp_generator_16x16.v \
    rtl/reduction_tree_16x16.v \
    rtl/prefix_black.v \
    rtl/prefix_gray.v \
    rtl/kogge_stone_32.v \
    rtl/multiplier_16x16.v \
    rtl/accumulator_adder_36.v \
    rtl/mac36_custom.v \
    tb/tb_mac36.v
vvp simulation/build/mac36_custom.vvp "$@"
