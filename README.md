# Verilog Digital Design

![simulate](https://github.com/ay-sugul/verilog-digital-design/actions/workflows/simulate.yml/badge.svg)

Combinational and sequential building blocks written in Verilog, each with its own **self-checking testbench**.
Every push is simulated automatically with Icarus Verilog on GitHub Actions, so the badge above shows whether all tests pass.

I started with [HDLBits](https://hdlbits.01xz.net/) exercises and turned them into reusable, parameterized modules with my own testbenches.

## Modules

| Module | Type | What it does | Waveform |
|---|---|---|---|
| [`adder`](modules/adder) | Combinational | Ripple-carry and carry-select adders built from full adders | <!-- TODO --> |
| [`priority_encoder`](modules/priority_encoder) | Combinational | Outputs the position of the first 1 bit | <!-- TODO --> |
| [`counter`](modules/counter) | Sequential | Up/down counter with enable, load and synchronous reset | <!-- TODO --> |
| [`shift_register`](modules/shift_register) | Sequential | Shift register with load, enable and rotate | <!-- TODO --> |
| [`lfsr`](modules/lfsr) | Sequential | 5-bit Galois LFSR (pseudo-random sequence) | <!-- TODO --> |
| `fsm` | Sequential | *Coming soon* | |

## Repository structure

```
modules/
  counter/
    counter.v        RTL
    tb_counter.v     self-checking testbench
    waveform.png     GTKWave screenshot
tb_template.v        starting point for new testbenches
.github/workflows/   CI: runs every testbench on each push
```

## Running a simulation

Requires [Icarus Verilog](https://bleyer.org/icarus/) and [GTKWave](https://gtkwave.sourceforge.net/).

```bash
cd modules/counter
iverilog -g2012 -o sim.vvp tb_counter.v counter.v
vvp sim.vvp            # prints ALL TESTS PASSED or the failing checks
gtkwave counter.vcd    # view the waveforms
```

## What I learned

- Writing synthesizable combinational and sequential logic (`always @(*)` vs `always @(posedge clk)`, blocking vs non-blocking assignments, avoiding latches)
- Module hierarchy and parameterization
- Writing self-checking testbenches instead of checking waveforms by eye
- Setting up continuous integration for hardware code

## Next steps

- Finite-state machines (sequence detector, UART receiver)
- UART transmitter/receiver tested on a Tang Nano 9K FPGA board

## License

MIT
