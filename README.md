# Serial Adder Using Finite State Machines (FSM) in Verilog HDL

## Author

**Name:** Viknesh Vijayakumar

**Department:** Electronics and Communication Engineering

**Institution:** PSG College of Technology

**GitHub:** https://github.com/VIKNESH79

---

## Project Overview

This project implements a **Serial Adder** using Finite State Machines (FSMs) in Verilog HDL.

A Serial Adder performs binary addition one bit at a time using a single full adder and a carry storage element. The carry generated during one clock cycle is stored and used in the next clock cycle.

Two FSM architectures are implemented and compared:

1. Mealy Serial Adder
2. Moore Serial Adder

The project demonstrates FSM-based sequential circuit design, state transitions, carry propagation, and functional verification through simulation.

---

## Objectives

* Design a Serial Adder using FSM methodology.
* Implement both Mealy and Moore architectures.
* Understand carry propagation in serial addition.
* Compare Mealy and Moore FSM behavior.
* Verify functionality using testbenches and simulation waveforms.
* Develop synthesizable Verilog HDL code.

---

## Theory of Operation

A Serial Adder adds two binary numbers one bit at a time. Unlike a parallel adder, only one full adder is required.

The carry generated from each addition is stored and used during the next clock cycle.

### FSM States

The FSM consists of two states:

#### State S0

Carry = 0

#### State S1

Carry = 1

State transitions occur based on:

* Input bit A
* Input bit B
* Current carry

The generated sum and next carry determine the transition to the next state.

---

## Mealy Serial Adder

In a Mealy Serial Adder:

* Output depends on present state and current inputs.
* Sum is generated immediately when inputs change.
* Requires fewer states.
* Faster response.

### Features

* Two-state FSM
* Carry stored as FSM state
* Lower hardware complexity

---

## Moore Serial Adder

In a Moore Serial Adder:

* Output depends only on the present state.
* Outputs are more stable.
* Easier timing analysis.
* Usually requires additional states.

### Features

* State-based output generation
* Stable outputs
* Suitable for synchronous designs

---

## Project Structure

```text
Serial_Adder
│
├── DOC
│
├── Mealy
│   ├── rtl
│   ├── tb
│   └── vcd
│
├── Moore
│   ├── rtl
│   ├── tb
│   └── vcd
│
└── README.md
```

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Visual Studio Code
* Git
* GitHub

---

## Simulation and Verification

The design is verified using dedicated Verilog testbenches.

Simulation confirms:

* Correct sum generation
* Proper carry propagation
* Accurate FSM state transitions
* Mealy and Moore FSM operation

Waveforms are analyzed using GTKWave.

---

## Results

The Serial Adder successfully performs binary addition on serial input streams.

Simulation results verify:

* Correct addition operation
* Expected carry generation
* Proper state transitions
* Functional correctness of both FSM architectures

---

## Applications

Serial Adders are used in:

* Digital Signal Processing
* Embedded Systems
* Arithmetic Logic Units (ALUs)
* Microprocessors
* Communication Systems
* Resource-Constrained Hardware Designs

---

## Conclusion

This project successfully implements Mealy and Moore Serial Adders using Finite State Machines in Verilog HDL. The implementation demonstrates FSM-based arithmetic circuit design, carry management, sequential logic design, and functional verification using simulation tools.
