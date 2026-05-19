# RTL-to-GDSII Design: 8-Bit Synchronous Counter
**Tool:** Cadence Virtuoso &nbsp;|&nbsp; **HDL:** Verilog  
**University:** Prairie View A&M University &nbsp;|&nbsp; **Author:** Esiri Angel Ediri

---

## Overview
Full physical design flow for an 8-bit synchronous up-counter, taken from RTL specification through synthesis, place-and-route, and GDSII layout generation using Cadence Virtuoso. The design counts from 0 to 255 and rolls over, with synchronous reset and count-enable control.

---

## Design Specs

| Parameter | Value |
|-----------|-------|
| Counter width | 8 bits |
| Count range | 0 – 255 (rollover) |
| Clock edge | Rising edge |
| Reset type | Synchronous, active-low |
| Enable | Active-high |

---

## Files

| File | Description |
|------|-------------|
| `counter_8bit.v` | RTL source + testbench |

> **Note:** GDSII layout and Cadence database files are tool-specific and not included in this repo. The Verilog RTL and testbench fully represent the design intent.

---

## How to Simulate (Icarus Verilog)

```bash
iverilog -o counter_tb counter_8bit.v
vvp counter_tb
# View waveform:
gtkwave counter_tb.vcd
```

---

## Design Flow (Cadence)
1. **RTL Entry** — Verilog source written and verified via simulation
2. **Synthesis** — Mapped to standard cell library using Cadence Genus
3. **Place & Route** — Floorplan, placement, and routing in Cadence Innovus
4. **Verification** — DRC (Design Rule Check) and LVS (Layout vs. Schematic)
5. **GDSII Export** — Final layout exported for fabrication

---

## Concepts Demonstrated
- Synchronous digital design (RTL level)
- Verilog `always @(posedge clk)` sequential logic
- Testbench construction with `$monitor`, `$dumpvars`, rollover testing
- Full ASIC design flow: RTL → Synthesis → P&R → GDSII
