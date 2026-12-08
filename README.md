# Digital Logic Design Challenges

Structural Verilog implementations, Boolean minimisation, and simulation verification (Icarus Verilog + GTKWave) for the Digital Logic Design level.

## Challenges Overview

| Challenge | Description | Permitted Gates | Total Gates | Max Logic Depth | Folder |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Challenge A** | BCD-to-7-Segment Decoder (Common-Cathode, Active-HIGH) | 2-input `NAND` only | **20** | **7** | [Challenge_A_BCD_to_7Seg](./Challenge_A_BCD_to_7Seg) |
| **Challenge B** | *(To be added)* | — | — | — | — |

## Tools Used
* **Simulation:** EDA Playground (Icarus Verilog)
* **Waveform Verification:** GTKWave
* **HDL:** Structural Verilog (`.v`) — strictly gate primitives, no behavioural or continuous-assignment logic in design modules.

## Repository Structure
```text
digital-logic-design-challenges/
├── README.md
├── Challenge_A_BCD_to_7Seg/
│   ├── bcd_to_7seg.v
│   ├── tb_bcd_to_7seg.v
│   ├── README.md
│   └── screenshots/
│       ├── eda_playground.png
│       └── gtkwave_waveform.png
└── Challenge_B/
