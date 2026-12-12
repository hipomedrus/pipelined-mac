#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
mkdir -p simulation/build results/waveforms
iverilog -g2012 -Wall -s tb_mac36 \
    -o simulation/build/mac36_baseline.vvp \
    rtl/mac36_baseline.v tb/tb_mac36.v
vvp simulation/build/mac36_baseline.vvp "$@"
