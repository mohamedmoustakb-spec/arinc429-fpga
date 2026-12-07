# ARINC 429 Transceiver in VHDL

**Status:** work in progress (started December 2026)

A transmitter and receiver for **ARINC 429**, the serial data bus used by most commercial aircraft to connect avionics (air data computers, flight management systems, displays). The design is written in VHDL, verified in simulation with self-checking testbenches, and will be deployed on a Tang Nano 9K FPGA.

## Features

- [ ] **Word packing** (`a429_pack`): label bit reversal and odd parity generation
- [ ] **Transmitter** (`a429_tx`): 12.5 / 100 kbit/s, bipolar return-to-zero encoding on two lines, minimum 4-bit-time inter-word gap
- [ ] **Receiver** (`a429_rx`): word reassembly, parity and gap error detection
- [ ] **Self-checking loopback testbench**: 100+ random words, transmitted and received unchanged
- [ ] **Hardware**: Tang Nano 9K, output captured on a logic analyzer

## ARINC 429 word format

| Bits  | Field  | Role |
|-------|--------|------|
| 1–8   | Label  | Identifies the data (e.g. 203 octal = altitude). Transmitted MSB first. |
| 9–10  | SDI    | Source/Destination Identifier |
| 11–29 | Data   | Value (BNR or BCD), transmitted LSB first |
| 30–31 | SSM    | Sign/Status Matrix (normal, failure, test...) |
| 32    | Parity | Odd parity over the whole word |

Bit 1 is transmitted first. Each bit is sent as a high or low pulse for the first half of the bit time, followed by a null level for the second half.

> **Physical layer note:** the FPGA drives two logic-level lines (`line_a` = HI, `line_b` = LO). A real ARINC 429 bus requires a line driver to produce the ±10 V differential signal.

## Architecture

_Block diagram and state machine: coming soon (`docs/img/`)._

## Repository layout

```
rtl/    synthesizable VHDL (design)
tb/     testbenches (simulation only)
docs/   design notes, development journal, images
```

## How to run

Requirements: [NVC](https://github.com/nickg/nvc) (VHDL simulator) and [Surfer](https://surfer-project.org/) (waveform viewer). On macOS: `brew install nvc surfer`.

```bash
./run.sh <testbench>          # e.g. ./run.sh a429_pack_tb
./run.sh <testbench> view     # also opens the waveform in Surfer
```

## Verification results

_To be completed as each module is verified._

| Module | Testbench | Result |
|--------|-----------|--------|
| `a429_pack` | `a429_pack_tb` | — |
| `a429_tx`   | `a429_tx_tb`   | — |
| `a429_rx`   | loopback       | — |

## Development journal

Design decisions, bugs and lessons learned: [`docs/journal.md`](docs/journal.md).

## Author

Mohamed Amine Moustakbal, B.Eng. Electrical Engineering, McGill University
