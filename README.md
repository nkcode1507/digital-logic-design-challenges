Copy and paste this complete `README.md` into your root repository file on GitHub:

```markdown
# Digital Logic Design Challenges

Structural Verilog implementations, Karnaugh-map minimisation, gate-count/logic-depth analysis, and simulation verification (EDA Playground with Icarus Verilog + GTKWave) for both Digital Logic Design challenges.

## Summary of Results

| Challenge | Circuit | Permitted Primitives | Total Gates | Max Logic Depth | Verification |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **[Challenge A](./Challenge_A_BCD_to_7Seg)** | BCD-to-7-Segment Decoder (Common-Cathode, Active-HIGH) | 2-input `NAND` only | **20** | **7** | 10 / 10 BCD digits PASS (0 errors) |
| **[Challenge B](./Challenge_B_4Bit_Adder_Subtractor)** | 4-Bit Combinational Adder-Subtractor | 2-input `NAND` only | **50** | **15** | 512 / 512 combinations PASS (0 errors) |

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

# Challenge B: 4-Bit Combinational Adder-Subtractor

## 1. Problem Statement & Objective

Design and verify a single 4-bit combinational **adder-subtractor** using **only 2-input NAND gates** in structural Verilog. Mode input `SUB` selects addition (`SUB = 0`, `A + B`) or subtraction (`SUB = 1`, `A - B`), with status flags `COUT` and `BORROW` gated so the inactive flag is always LOW (`0`).

## 2. Input & Output Descriptions

| Signal | Direction | Width | Description |
| --- | --- | --- | --- |
| `A[3:0]` | Input | 4-bit | 4-bit unsigned operand A (`0`–`15`) |
| `B[3:0]` | Input | 4-bit | 4-bit unsigned operand B (`0`–`15`) |
| `SUB` | Input | 1-bit | Mode select (`0` = Addition `A + B`, `1` = Subtraction `A - B`) |
| `RESULT[3:0]` | Output | 4-bit | Lower 4 bits of `A + B` (`SUB = 0`) or `A - B` (`SUB = 1`) |
| `COUT` | Output | 1-bit | Carry-out (`1` iff `SUB = 0` and `A + B > 15`; `0` when `SUB = 1`) |
| `BORROW` | Output | 1-bit | Borrow-out (`1` iff `SUB = 1` and `A < B`; `0` when `SUB = 0`) |

## 3. Modular Karnaugh Maps & Boolean Derivation

Because a full 9-variable K-map (`A[3:0]`, `B[3:0]`, `SUB`) has 512 cells, minimisation is performed per stage using 2's-complement arithmetic (`A - B = A + (~B) + 1`, with `B'[i] = B[i] ^ SUB` and `C0 = SUB`).

### 1. Merged Bit-0 Slice (`RESULT[0]` and `C1`)

**`RESULT[0]`** (Rows = `SUB`, Columns = `A0 B0`):

| `SUB \ A0 B0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`0`** | 0 | 1 | 0 | 1 |
| **`1`** | 0 | 1 | 0 | 1 |

* **Minimised Expression:** `RESULT[0] = A0'·B0 + A0·B0' = A0 ⊕ B0` (independent of `SUB`)

**`C1`** (Rows = `SUB`, Columns = `A0 B0`):

| `SUB \ A0 B0` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`0`** | 0 | 0 | 1 | 0 |
| **`1`** | 1 | 0 | 1 | 1 |

* **Minimised SOP:** `C1 = A0·B0 + SUB·A0 + SUB·B0' = A0·B0 + SUB·(A0 + B0')`

### 2. Full Adder Slice for Bits 1–3 (`B'i = Bi ⊕ SUB`)

**`RESULT[i]`** (Rows = `Ci`, Columns = `Ai B'i`):

| `Ci \ Ai B'i` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`0`** | 0 | 1 | 0 | 1 |
| **`1`** | 1 | 0 | 1 | 0 |

* **Minimised Expression:** `RESULT[i] = Ai ⊕ B'i ⊕ Ci`

**`C[i+1]`** (Rows = `Ci`, Columns = `Ai B'i`):

| `Ci \ Ai B'i` | `00` | `01` | `11` | `10` |
| --- | --- | --- | --- | --- |
| **`0`** | 0 | 0 | 1 | 0 |
| **`1`** | 0 | 1 | 1 | 1 |

* **Minimised SOP:** `C[i+1] = Ai·B'i + Ai·Ci + B'i·Ci`
* **NAND2-Shared Form:** `C[i+1] = Ai·B'i + (Ai ⊕ B'i)·Ci`

### 3. Status-Flag Gating (`COUT` and `BORROW`)

**`COUT`** (Rows = `C4`, Columns = `SUB`):

| `C4 \ SUB` | `0` | `1` |
| --- | --- | --- |
| **`0`** | 0 | 0 |
| **`1`** | 1 | 0 |

* **Minimised Expression:** `COUT = C4 · SUB'`

**`BORROW`** (Rows = `C4`, Columns = `SUB`):

| `C4 \ SUB` | `0` | `1` |
| --- | --- | --- |
| **`0`** | 0 | 1 |
| **`1`** | 0 | 0 |

* **Minimised Expression:** `BORROW = C4' · SUB`

### Optimisation Approach & Shared Intermediate Logic

Three structural optimisations reduce the gate count from 58 (naive ripple-carry) to **50 NAND2 gates**:

1. **Merged Bit-0 Slice (6 gates instead of 13):** Reusing internal XOR nodes `x0_1 = ~(A[0] & B[0])` and `x0_3 = ~(~A[0] & B[0])`, the carry out of Bit 0 takes just 2 extra gates: `u0 = ~(x0_3 & SUB)` and `C1 = ~(x0_1 & u0)`.
2. **Minimal 9-Gate NAND2 Full Adders for Bits 1–3 (13 gates per bit):** `B'[i] = B[i] ^ SUB` (4 gates) feeds a 9-gate NAND2 full adder that reuses the internal half-adder NAND terms to generate `C[i+1]` in one extra gate.
3. **Shared Status-Flag Gating (5 gates instead of 6):** `COUT = C4 & ~SUB` and `BORROW = ~C4 & SUB` share `s_t = ~(C4 & SUB)`: `COUT = ~(~(C4 & s_t))` and `BORROW = ~(~(SUB & s_t))`, eliminating a separate `~SUB` inverter.

## 4. Gate Count & Logic Depth (Challenge B)

* **Gate Type Breakdown:** 50 × 2-input `nand` primitives (0 other gates, 0 `assign`, 0 `always`)
* **Final Gate Count:** **50**
* **Maximum Logic Depth:** **15**

| Stage | Gate Instances | Gate Type | Count | Output Depth |
| --- | --- | --- | --- | --- |
| Bit 0 (Merged LSB) | `G01`–`G06` | `nand` (2-in) | 6 | `RESULT[0]`: 3, `C1`: 4 |
| Bit 1 (`B1^SUB` + FA1) | `G07`–`G19` | `nand` (2-in) | 13 | `RESULT[1]`: 9, `C2`: 8 |
| Bit 2 (`B2^SUB` + FA2) | `G20`–`G32` | `nand` (2-in) | 13 | `RESULT[2]`: 11, `C3`: 10 |
| Bit 3 (`B3^SUB` + FA3) | `G33`–`G45` | `nand` (2-in) | 13 | `RESULT[3]`: 13, `C4`: 12 |
| Status Gating (`COUT`, `BORROW`) | `G46`–`G50` | `nand` (2-in) | 5 | `COUT`: 15, `BORROW`: 15 |
| **Total** | **`G01`–`G50**` | **2-input `nand**` | **50** | **Max Logic Depth: 15** |

**Critical Path (Depth = 15):**

* `B[1]/SUB → bx1_1 (1) → bx1_2 (2) → be1 (3) → f1_1 (4) → f1_2 (5) → p1 (6) → f1_5 (7) → C2 (8) → f2_5 (9) → C3 (10) → f3_5 (11) → C4 (12) → s_t (13) → ncout/nbor (14) → COUT/BORROW (15)`

## 5. Simulation & Verification (Challenge B)

```bash
iverilog -Wall -o addsub4.vvp Challenge_B_4Bit_Adder_Subtractor/adder_subtractor_4bit.v Challenge_B_4Bit_Adder_Subtractor/tb_adder_subtractor_4bit.v
vvp addsub4.vvp
gtkwave dump.vcd

```

* **Result:** `EXHAUSTIVE VERIFICATION PASSED: 512 / 512 combinations, 0 ERRORS.` (`BORROW = 0` throughout addition, `COUT = 0` throughout subtraction).

```

```
