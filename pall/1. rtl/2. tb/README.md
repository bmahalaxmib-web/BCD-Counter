# BCD Counter in Verilog

A synthesizable **2-digit BCD (Binary-Coded Decimal) Counter** designed using Verilog HDL.

The counter counts from **00 to 99** in decimal format and automatically rolls over to `00` after reaching `99`.

The project includes a Verilog RTL design, simulation testbench, expected output, and GTKWave waveform support.

---

## Features

* Verilog HDL implementation
* 2-digit BCD counter
* Counts from `00` to `99`
* Automatic rollover from `99` to `00`
* Enable control
* Synchronous active-high reset
* Synthesizable RTL
* Verilog testbench
* Icarus Verilog simulation
* GTKWave waveform analysis
* Suitable for FPGA implementation

---

## What is BCD?

**BCD (Binary-Coded Decimal)** represents each decimal digit separately using four binary bits.

For example, decimal `47` is represented as:

```text id="fprv0g"
4 = 0100
7 = 0111

47 = 0100 0111
```

In this project:

```text id="9y5x9j"
bcd_count[7:4] = Tens digit
bcd_count[3:0] = Ones digit
```

Therefore:

```text id="m7o2y4"
bcd_count = 8'b0100_0111
```

represents:

```text id="1jyf6t"
47
```

---

## Counting Sequence

The counter follows the decimal sequence:

```text id="w8q48k"
00
01
02
03
04
05
06
07
08
09
10
11
12
...
19
20
21
...
89
90
91
92
93
94
95
96
97
98
99
00
```

After `99`, the counter returns to `00`.

---

## Block Diagram

```text id="f7c8x2"
                 ┌──────────────────┐
                 │                  │
        clk ────►│                  │
                 │                  │
        rst ────►│   BCD Counter    │────► bcd_count[7:0]
                 │                  │
     enable ────►│                  │
                 │                  │
                 └──────────────────┘
                         │
                         ▼
                   ┌───────────┐
                   │  2 Digit  │
                   │    BCD    │
                   │   Value   │
                   └───────────┘
```

---

## Project Structure

```text id="o4k6z9"
bcd-counter-verilog/
│
├── rtl/
│   └── bcd_counter.v
│
├── tb/
│   └── bcd_counter_tb.v
│
├── simulation/
│   └── bcd_counter.vcd
│
└── README.md
```

---

## Inputs and Outputs

| Signal      | Direction |  Width | Description          |
| ----------- | --------- | -----: | -------------------- |
| `clk`       | Input     |  1 bit | System clock         |
| `rst`       | Input     |  1 bit | Active-high reset    |
| `enable`    | Input     |  1 bit | Enables counting     |
| `bcd_count` | Output    | 8 bits | Two-digit BCD output |

---

## BCD Digit Format

The output is divided into two 4-bit digits:

```text id="jnt2l6"
bcd_count[7:4] = Tens
bcd_count[3:0] = Ones
```

For example:

| Decimal | BCD Output  |
| ------: | ----------- |
|      00 | `0000 0000` |
|      01 | `0000 0001` |
|      09 | `0000 1001` |
|      10 | `0001 0000` |
|      25 | `0010 0101` |
|      50 | `0101 0000` |
|      75 | `0111 0101` |
|      99 | `1001 1001` |

---

## How It Works

The counter increments on every rising edge of the clock when `enable` is HIGH.

### Ones Digit

The lower four bits represent the ones digit.

If the ones digit is less than 9:

```text id="30ap3c"
0 → 1 → 2 → ... → 8 → 9
```

If it reaches 9, it resets to 0 and increments the tens digit.

```text id="3zrbid"
09 → 10
```

### Tens Digit

The upper four bits represent the tens digit.

When the tens digit reaches 9 and the ones digit also reaches 9:

```text id="pgl6sh"
99 → 00
```

---

## Reset Operation

When:

```text id="1o8iwm"
rst = 1
```

the counter is cleared:

```text id="xqjjj7"
bcd_count = 00
```

---

## Enable Operation

When:

```text id="s3rqzv"
enable = 1
```

the counter increments.

When:

```text id="cpsw6q"
enable = 0
```

the counter holds its current value.

Example:

```text id="m7h4w9"
Current count = 25

enable = 0

25 → 25 → 25 → 25
```

---

## Simulation

### Required Tools

* Icarus Verilog
* GTKWave

### Compile

From the project root:

```bash id="c5cjgz"
iverilog -o bcd_counter_sim rtl/bcd_counter.v tb/bcd_counter_tb.v
```

### Run

```bash id="5z5rhi"
vvp bcd_counter_sim
```

### View Waveform

```bash id="7xw8s5"
gtkwave bcd_counter.vcd
```

---

## Expected Simulation Output

```text id="j2k4ro"
----------------------------------------
          BCD COUNTER TEST
----------------------------------------
TIME=36 ns  | BCD = 01 | DECIMAL = 01
TIME=196 ns | BCD = 09 | DECIMAL = 09
TIME=216 ns | BCD = 10 | DECIMAL = 10
TIME=396 ns | BCD = 19 | DECIMAL = 19
TIME=416 ns | BCD = 20 | DECIMAL = 20
TIME=996 ns | BCD = 49 | DECIMAL = 49
TIME=1016 ns | BCD = 50 | DECIMAL = 50
TIME=1796 ns | BCD = 89 | DECIMAL = 89
TIME=1816 ns | BCD = 90 | DECIMAL = 90
TIME=1996 ns | BCD = 99 | DECIMAL = 99
TIME=2016 ns | BCD = 00 | ROLLOVER CHECK
----------------------------------------
       SIMULATION COMPLETE
----------------------------------------
```

---

## Waveform Verification

The following signals can be viewed in GTKWave:

```text id="6n4dyp"
clk
rst
enable
bcd_count
```

The waveform should show:

```text id="g7jvki"
01 → 02 → 03 → ... → 08 → 09
                                      ↓
10 → 11 → 12 → ... → 18 → 19
                                      ↓
20 → ...
                                      ↓
90 → 91 → ... → 98 → 99
                         ↓
                         00
```

---

## Applications

BCD counters are commonly used in:

* Digital clocks
* Digital watches
* Stopwatches
* Frequency counters
* Event counters
* Digital meters
* Electronic scoreboards
* 7-segment display systems
* FPGA projects
* Embedded systems

---

## Integration With 7-Segment Display

This BCD counter can be combined with a **7-segment display controller**.

The two BCD digits can be connected to two 7-segment decoders:

```text id="4m8zjr"
                 BCD Counter
                     │
            ┌────────┴────────┐
            │                 │
        Tens[3:0]         Ones[3:0]
            │                 │
            ▼                 ▼
       7-Segment          7-Segment
        Decoder             Decoder
            │                 │
            ▼                 ▼
          Tens              Ones
        Display            Display
```

This creates a complete:

```text id="p2t4d7"
00 → 01 → 02 → ... → 99 → 00
```

digital counter display.

---

## Learning Outcomes

This project demonstrates:

* Verilog HDL
* Sequential logic
* BCD representation
* Digital counters
* Nested counting logic
* Enable control
* Synchronous reset
* RTL design
* Testbench development
* Simulation
* GTKWave waveform analysis
* FPGA-oriented design

---

## Future Improvements

Possible extensions include:

1. 3-digit BCD counter
2. 4-digit BCD counter
3. Up/down BCD counter
4. Programmable starting value
5. Seven-segment display interface
6. Digital clock
7. Stopwatch
8. Frequency counter
9. FPGA board implementation
10. Alarm/timer functionality

---

## Tools Used

| Tool           | Purpose           |
| -------------- | ----------------- |
| Verilog HDL    | RTL Design        |
| Icarus Verilog | Simulation        |
| GTKWave        | Waveform Analysis |
| Git            | Version Control   |
| GitHub         | Project Hosting   |

--