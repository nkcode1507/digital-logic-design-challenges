# Digital Logic Design Challenges

Structural Verilog implementations, Karnaugh-map minimisation, gate-count/logic-depth analysis, and simulation verification (EDA Playground with Icarus Verilog + GTKWave) for both Digital Logic Design challenges.

## Summary of Results

| Challenge | Circuit | Permitted Primitives | Total Gates | Max Logic Depth | Verification |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **[Challenge A](./Challenge_A_BCD_to_7Seg)** | BCD-to-7-Segment Decoder (Common-Cathode, Active-HIGH) | 2-input `NAND` only | **20** | **7** | 10 / 10 BCD digits PASS (0 errors) |




## Repository Structure

```text
digital-logic-design-challenges/
├── README.md
├── Challenge_A_BCD_to_7Seg/
│   ├── bcd_to_7seg.v
│   ├── tb_bcd_to_7seg.v
│   └── screenshots/
│       ├── eda_playground.png
│       └── gtkwave_waveform.png
└── Challenge_B_4Bit_Adder_Subtractor/
    ├── adder_subtractor_4bit.v
    ├── tb_adder_subtractor_4bit.v
    └── screenshots/
        ├── eda_playground.png
        ├── gtkwave_overview.png
        └── gtkwave_zoomed.png

```

---

# Challenge A: BCD-to-7-Segment Decoder

## 1. Problem Statement & Objective

Design and verify a combinational **BCD-to-7-segment decoder** that converts a 4-bit BCD input (`0`–`9`) into active-HIGH control signals for a **common-cathode** 7-segment display using **only 2-input NAND gates** in structural Verilog. Inputs `1010`–`1111` (10–15) are treated as don't-care (`X`) conditions to minimise total gate count and logic depth.

## 2. Input & Output Descriptions

| Signal | Direction | Width | Description |
| --- | --- | --- | --- |
| `D[3:0]` | Input | 4-bit | BCD input (`D[3]` = MSB, `D[0]` = LSB; valid digits `0000`–`1001`) |
| `a, b, c, d, e, f, g` | Output | 1-bit each | Active-HIGH segment outputs (`1` = ON, `0` = OFF) for common-cathode display |

### Truth Table

| Decimal | `D3` | `D2` | `D1` | `D0` | `a` | `b` | `c` | `d` | `e` | `f` | `g` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **0** | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| **1** | 0 | 0 | 0 | 1 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| **2** | 0 | 0 | 1 | 0 | 1 | 1 | 0 | 1 | 1 | 0 | 1 |
| **3** | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 0 | 0 | 1 |
| **4** | 0 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 |
| **5** | 0 | 1 | 0 | 1 | 1 | 0 | 1 | 1 | 0 | 1 | 1 |
| **6** | 0 | 1 | 1 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 1 |
| **7** | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| **8** | 1 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **9** | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 | 1 | 1 |
| **10–15** | 1 | 0/1 | 1/0 | 0/1 | X | X | X | X | X | X | X |

## 3. Karnaugh Maps & Boolean Derivation

Rows = `D3 D2`, Columns = `D1 D0` (Gray code order: `00`, `01`, `11`, `10`). Minterms `10`–`15` are don't-cares (`X`).

### Segment `a`

| `D3 D2 \ D1 D0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`00`** | 1 | 0 | 1 | 1 |
| **`01`** | 0 | 1 | 1 | 1 |
| **`11`** | X | X | X | X |
| **`10`** | 1 | 1 | X | X |

* **Minimised SOP:** `a = D3 + D1 + D2·D0 + D2'·D0'`

### Segment `b`

| `D3 D2 \ D1 D0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`00`** | 1 | 1 | 1 | 1 |
| **`01`** | 1 | 0 | 1 | 0 |
| **`11`** | X | X | X | X |
| **`10`** | 1 | 1 | X | X |

* **Minimised SOP:** `b = D2' + D1'·D0' + D1·D0`

### Segment `c`

| `D3 D2 \ D1 D0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`00`** | 1 | 1 | 1 | 0 |
| **`01`** | 1 | 1 | 1 | 1 |
| **`11`** | X | X | X | X |
| **`10`** | 1 | 1 | X | X |

* **Minimised SOP:** `c = D2 + D1' + D0`

### Segment `d`

| `D3 D2 \ D1 D0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`00`** | 1 | 0 | 1 | 1 |
| **`01`** | 0 | 1 | 0 | 1 |
| **`11`** | X | X | X | X |
| **`10`** | 1 | 1 | X | X |

* **Minimised SOP:** `d = D3 + D2'·D0' + D2'·D1 + D1·D0' + D2·D1'·D0`

### Segment `e`

| `D3 D2 \ D1 D0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`00`** | 1 | 0 | 0 | 1 |
| **`01`** | 0 | 0 | 0 | 1 |
| **`11`** | X | X | X | X |
| **`10`** | 1 | 0 | X | X |

* **Minimised SOP:** `e = D2'·D0' + D1·D0'`

### Segment `f`

| `D3 D2 \ D1 D0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`00`** | 1 | 0 | 0 | 0 |
| **`01`** | 1 | 1 | 0 | 1 |
| **`11`** | X | X | X | X |
| **`10`** | 1 | 1 | X | X |

* **Minimised SOP:** `f = D3 + D1'·D0' + D2·D1' + D2·D0'`

### Segment `g`

| `D3 D2 \ D1 D0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`00`** | 0 | 0 | 1 | 1 |
| **`01`** | 1 | 1 | 0 | 1 |
| **`11`** | X | X | X | X |
| **`10`** | 1 | 1 | X | X |

* **Minimised SOP:** `g = D3 + D2'·D1 + D2·D1' + D1·D0'`

### Optimisation Approach & Shared Intermediate Logic

Implementing the seven SOP equations independently requires ~45–55 NAND2 gates. By factoring the OFF-sets and sharing intermediate nodes across outputs, the total drops to **20 NAND2 gates**:

1. **Shared Core `W = {0, 1, 2, 3, 7}`:** `W = (D3'·D2') + (D1·D0)` is built in 3 gates. Masking `W` with `s1 = D1 + D0` yields `f`, and masking `W` with `m23 = (D2'·D1)'` yields `g`.
2. **Shared Minterm-4 Mask `m4` and `t_a = {1, 2, 3, 4, 7}`:** Combining `f` with `m4 = (D2·D1'·D0')'` gives `t_a = (f · m4)'`, which drives three outputs:
* `a = (t_a · D1')'` (OFF at `{1, 4}`)
* `d = (t_a · m23)'` (OFF at `{1, 4, 7}`)
* `c = (e · t_a)'` (OFF at `{2}`)


3. **Output Reuse:** `b = (D2 · d)'` reuses `d` in 1 gate, and `e = ((D0' · m4)')'` reuses `m4` in 2 gates.

## 4. Gate Count & Logic Depth (Challenge A)

* **Gate Type Breakdown:** 20 × 2-input `nand` primitives (0 other gates, 0 `assign`, 0 `always`)
* **Final Gate Count:** **20**
* **Maximum Logic Depth:** **7**

| Gate Instance | Output Wire | NAND2 Expression | Function (on BCD 0–9) | Gate Depth |
| --- | --- | --- | --- | --- |
| `G01`–`G04` | `nD3..nD0` | `nand(D[i], D[i])` | `D3', D2', D1', D0'` | 1 |
| `G05` | `w1` | `nand(nD3, nD2)` | `D3 + D2` | 2 |
| `G06` | `w2` | `nand(D[1], D[0])` | `(D1·D0)'` | 1 |
| `G07` | `W` | `nand(w1, w2)` | `{0, 1, 2, 3, 7}` | 3 |
| `G08` | `s1` | `nand(nD1, nD0)` | `D1 + D0` | 2 |
| **`G09`** | **`f`** | **`nand(W, s1)`** | **Segment `f` (OFF: 1, 2, 3, 7)** | **4** |
| `G10` | `m23` | `nand(nD2, D[1])` | OFF: `{2, 3}` | 2 |
| **`G11`** | **`g`** | **`nand(W, m23)`** | **Segment `g` (OFF: 0, 1, 7)** | **4** |
| `G12` | `ns1` | `nand(s1, s1)` | `D1'·D0'` (`{0, 4, 8}`) | 3 |
| `G13` | `m4` | `nand(D[2], ns1)` | OFF: `{4}` | 4 |
| `G14` | `t_a` | `nand(f, m4)` | `{1, 2, 3, 4, 7}` | 5 |
| **`G15`** | **`a`** | **`nand(t_a, nD1)`** | **Segment `a` (OFF: 1, 4)** | **6** |
| **`G16`** | **`d`** | **`nand(t_a, m23)`** | **Segment `d` (OFF: 1, 4, 7)** | **6** |
| **`G17`** | **`b`** | **`nand(D[2], d)`** | **Segment `b` (OFF: 5, 6)** | **7** |
| `G18` | `ne` | `nand(nD0, m4)` | `e'` | 5 |
| **`G19`** | **`e`** | **`nand(ne, ne)`** | **Segment `e` (ON: 0, 2, 6, 8)** | **6** |
| **`G20`** | **`c`** | **`nand(e, t_a)`** | **Segment `c` (OFF: 2)** | **7** |

**Critical Paths (Depth = 7):**

* `D[3]/D[2] → nD3/nD2 (1) → w1 (2) → W (3) → f (4) → t_a (5) → d (6) → b (7)`
* `D[1]/D[0] → nD1/nD0 (1) → s1 (2) → ns1 (3) → m4 (4) → ne (5) → e (6) → c (7)`

## 5. Simulation & Verification (Challenge A)

```bash
iverilog -Wall -o bcd7.vvp Challenge_A_BCD_to_7Seg/bcd_to_7seg.v Challenge_A_BCD_to_7Seg/tb_bcd_to_7seg.v
vvp bcd7.vvp
gtkwave dump.vcd

```

* **Result:** `ALL 10 BCD DIGITS (0-9) PASSED WITH 0 ERRORS.` (inputs `10`–`15` verified as don't-care).

---

