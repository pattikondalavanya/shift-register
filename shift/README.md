# 4-Bit SISO Shift Register Using Verilog

## 📌 Project Overview

This project implements a **4-bit Serial-In Serial-Out (SISO) Shift Register** using Verilog HDL.

A shift register is a sequential digital circuit used to store and shift binary data. In this project, data is entered serially and shifted by one position on every positive edge of the clock.

## 🎯 Objectives

* Design a 4-bit SISO shift register.
* Implement the design using Verilog HDL.
* Add a reset operation.
* Create a Verilog testbench.
* Simulate and verify the design.
* Observe the output waveform using GTKWave.

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## 📂 Project Structure

```text
shift-register/
│
├── README.md
├── shift_register.v
├── shift_register_tb.v
└── simulation/
    └── waveform.png
```

## 🔧 Inputs and Outputs

| Signal       | Direction | Description               |
| ------------ | --------- | ------------------------- |
| `clk`        | Input     | Clock signal              |
| `reset`      | Input     | Resets register to `0000` |
| `serial_in`  | Input     | Serial data input         |
| `q[3:0]`     | Output    | 4-bit register output     |
| `serial_out` | Output    | Serial data output        |

## ⚙️ Working Principle

The shift register consists of four storage bits.

```text
Serial In
    |
    ↓
+----+----+----+----+
| Q0 | Q1 | Q2 | Q3 |
+----+----+----+----+
                    |
                    ↓
               Serial Out
```

At every positive edge of the clock, the input data is shifted into the register.

The main shifting operation is:

```verilog
q <= {q[2:0], serial_in};
```

When `reset = 1`, the register is cleared to:

```text
Q = 0000
```

## 💻 Design

The Verilog module is implemented in `shift_register.v`.

The design uses a positive-edge-triggered clock. The register shifts only when a rising clock edge occurs.

## 🧪 Testbench

The testbench is implemented in `shift_register_tb.v`.

It generates:

* Clock signal
* Reset signal
* Serial input data
* VCD waveform file
* Simulation output

The test input sequence is:

```text
1 → 0 → 1 → 1
```

## 📊 Simulation Results

| Clock | Serial In | Register Q | Serial Out |
| ----: | --------: | :--------: | ---------: |
| Reset |         0 |   `0000`   |          0 |
|     1 |         1 |   `0001`   |          0 |
|     2 |         0 |   `0010`   |          0 |
|     3 |         1 |   `0101`   |          0 |
|     4 |         1 |   `1011`   |          1 |

### Final Output

```text
Register Q  = 1011
Serial Out  = 1
```

## ▶️ Simulation

### Compile

```bash
iverilog -o shift_register_sim shift_register.v shift_register_tb.v
```

### Run

```bash
vvp shift_register_sim
```

### View Waveform

```bash
gtkwave shift_register.vcd
```

## 📈 Waveform

After simulation, open the generated `shift_register.vcd` file in GTKWave.

Add the following signals:

```text
clk
reset
serial_in
q
serial_out
```

Save a screenshot of the waveform as:

```text
simulation/waveform.png
```

The waveform demonstrates that the register shifts the serial input data on every positive clock edge.

## 🌐 Applications

Shift registers are used in:

* Serial-to-parallel data conversion
* Parallel-to-serial data conversion
* Data storage
* Digital communication
* Microprocessors
* Data transfer systems
* Digital electronics

## ✅ Conclusion

A **4-bit Serial-In Serial-Out Shift Register** was successfully designed using Verilog HDL.

The testbench verifies the shifting operation, reset operation, and serial output. Simulation results confirm that the design works as expected.

## 👩‍💻 Author

**Lavanya Pattikonda**
