# Sumator pe 16 biți cu Carry Lookahead — VHDL

Implementare structurală a unui sumator pe 16 biți cu unitate de anticipare a transportului (Carry Lookahead Adder — CLA), descrisă în VHDL.

---

## Structura proiectului

```
sumator_16biti/
├── 1bit-adder.vhd        # Sumator complet pe 1 bit
├── anticipation-unit.vhd # Unitatea de anticipare a transportului (CLA)
├── 4bit-adder.vhd        # Sumator pe 4 biți (folosind CLA)
├── 16bit-adder.vhd       # Sumator pe 16 biți (top-level)
└── 16bit-adder_tb.vhd    # Testbench pentru sumatorul pe 16 biți
```

---

## Arhitectura ierarhică

```
adder_16bit (structural)
├── adder_4bit [U1] — biții 3:0
│   ├── adder_1bit [U1..U4]
│   └── transport_anticipation [U5]
├── adder_4bit [U2] — biții 7:4
│   ├── adder_1bit [U1..U4]
│   └── transport_anticipation [U5]
├── adder_4bit [U3] — biții 11:8
│   ├── adder_1bit [U1..U4]
│   └── transport_anticipation [U5]
├── adder_4bit [U4] — biții 15:12
│   ├── adder_1bit [U1..U4]
│   └── transport_anticipation [U5]
└── transport_anticipation [U5] — CLA la nivel de grup
```

---

## Descrierea componentelor

### `adder_1bit` — Sumator complet pe 1 bit

Calculează suma, precum și semnalele de propagare (`P`) și generare (`G`) necesare unității CLA.

| Port | Direcție | Descriere          |
|------|----------|--------------------|
| `a`  | in       | Operand A          |
| `b`  | in       | Operand B          |
| `cin`| in       | Transport de intrare|
| `s`  | out      | Suma               |
| `p`  | out      | Propagare: `A XOR B`|
| `g`  | out      | Generare: `A AND B` |

---

### `transport_anticipation` — Unitatea CLA pe 4 biți

Calculează transporturile intermediare fără propagare în lanț (ripple), reducând întârzierea de calcul.

Formulele implementate:

$$C_1 = G_0 + P_0 \cdot C_{in}$$
$$C_2 = G_1 + P_1 G_0 + P_1 P_0 C_{in}$$
$$C_3 = G_2 + P_2 G_1 + P_2 P_1 G_0 + P_2 P_1 P_0 C_{in}$$
$$C_4 = G_3 + P_3 G_2 + P_3 P_2 G_1 + P_3 P_2 P_1 G_0 + P_3 P_2 P_1 P_0 C_{in}$$

De asemenea, calculează semnalele de grup:

$$P_{group} = P_3 \cdot P_2 \cdot P_1 \cdot P_0$$
$$G_{group} = G_3 + P_3 G_2 + P_3 P_2 G_1 + P_3 P_2 P_1 G_0$$

| Port   | Direcție | Descriere                        |
|--------|----------|----------------------------------|
| `p_in` | in [3:0] | Semnale de propagare per bit     |
| `g_in` | in [3:0] | Semnale de generare per bit      |
| `cin`  | in       | Transport de intrare al grupului |
| `c`    | out [3:0]| Transporturi anticipate          |
| `P`    | out      | Propagare de grup                |
| `G`    | out      | Generare de grup                 |

---

### `adder_4bit` — Sumator pe 4 biți

Conectează structural patru instanțe `adder_1bit` și o unitate `transport_anticipation`. Expune semnalele de propagare și generare de grup (`P_out`, `G_out`) pentru nivelul superior.

| Port    | Direcție | Descriere           |
|---------|----------|---------------------|
| `a`     | in [3:0] | Operand A           |
| `b`     | in [3:0] | Operand B           |
| `cin`   | in       | Transport de intrare|
| `s`     | out [3:0]| Suma                |
| `cout`  | out      | Transport de ieșire |
| `P_out` | out      | Propagare de grup   |
| `G_out` | out      | Generare de grup    |

---

### `adder_16bit` — Sumator pe 16 biți (top-level)

Conectează structural patru instanțe `adder_4bit` și o unitate `transport_anticipation` la nivel de grup, realizând un CLA pe două niveluri.

| Port   | Direcție  | Descriere            |
|--------|-----------|----------------------|
| `a`    | in [15:0] | Operand A            |
| `b`    | in [15:0] | Operand B            |
| `cin`  | in        | Transport de intrare |
| `s`    | out [15:0]| Suma                 |
| `cout` | out       | Transport de ieșire  |

---

## Testbench

`16bit-adder_tb.vhd` verifică funcționarea sumatorului pe 16 biți cu 4 cazuri de test:

| Test | A                  | B                  | Cin | Rezultat așteptat       |
|------|--------------------|--------------------|-----|-------------------------|
| 1    | `0x0003` (3)       | `0x0007` (7)       | 0   | `0x000A` (10)           |
| 2    | `0x000F` (15)      | `0x000F` (15)      | 1   | `0x001F` (31)           |
| 3    | `0x7FFF` (32767)   | `0x0001` (1)       | 0   | `0x8000` (32768)        |
| 4    | `0x8000` (32768)   | `0x8000` (32768)   | 0   | `0x0000` (0, cout=1)    |

---

## Simulare cu GHDL

```bash
# Compilare
ghdl -a 1bit-adder.vhd
ghdl -a anticipation-unit.vhd
ghdl -a 4bit-adder.vhd
ghdl -a 16bit-adder.vhd
ghdl -a 16bit-adder_tb.vhd

# Elaborare
ghdl -e tb_adder_16bit

# Rulare simulare
ghdl -r tb_adder_16bit --vcd=output.vcd

# Vizualizare forme de undă (necesită GTKWave)
gtkwave output.vcd
```

---

## Tehnologii folosite

- **Limbaj:** VHDL (IEEE 1076)
- **Biblioteci:** `IEEE.STD_LOGIC_1164`, `IEEE.NUMERIC_STD`
- **Simulator recomandat:** GHDL + GTKWave
- **Sinteză:** compatibil cu Xilinx ISE / Vivado
