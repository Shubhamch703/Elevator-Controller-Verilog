# Synchronous Elevator Controller (RTL Design & Verification)

A synthesizable Verilog implementation of a single-car elevator controller driven by a Finite State Machine (FSM). This project demonstrates synchronous sequential logic design, circular queue-based request scheduling, and modular hardware verification.

---

## Design Architecture

The core system is structured around an internal controller that manages request tracking, direction handling, and door operations across a 5-state synchronous FSM.

### Finite State Machine (FSM) States:
- **IDLE**: Evaluates outstanding floor requests when stationary.
- **UP**: Controls upward acceleration and increments the floor counter synchronously.
- **DOWN**: Controls downward acceleration and decrements the floor counter.
- **OPEN**: Coordinates door timeouts using an internal clock cycle counter.
- **EMERGENCY**: Overrides active paths, stops motion instantly, and forces doors open.

---

## Key Features
- **Circular Queue Buffer**: Implements a dedicated memory array with `front` and `rear` pointers to accurately manage a FIFO queue of floor requests without deadlocks.
- **Synchronous Edge Tracking**: Operates purely on `posedge clk` logic, establishing a predictable, race-condition-free register-transfer level (RTL) pipeline.
- **Safety Critical Interlocks**: Integrates a robust `emergency` input that takes total system priority mid-travel, forcing a transition to a safe state.

---

## Repository Structure & Source Files

The source files can be referenced directly through the links below:
- **Design Core**: [`src/elevator.v`](./src/elevator.v) — Contains the primary structural layout and FSM behavior logic.
- **Verification Testbench**: [`tb/elevator_tb.v`](./tb/elevator_tb.v) — Contains the clock generator and sequential simulation stimuli.

---

## Simulation & Verification
The design was functionally verified using a comprehensive testbench covering the following corner cases:
1. **Basic Travel**: Seamless movement from Ground Floor (0) to Floor 3.
2. **FIFO Scheduling**: Multi-target queuing (Floor 5 followed by Floor 1) to verify correct pointer memory manipulation.
3. **Queue Wrap-Around**: Testing pointer rollover boundary limits (moving from Floor 7 back to Floor 2 across index 0).
4. **Emergency Braking**: Simulating active transit disruption to verify the instantaneous safety override mechanisms.

### Waveform Analysis
Below is the functional verification waveform showing correct clock cycle propagation, state transitions, and the expected 2-cycle movement delay:

![Elevator Simulation Waveform](./sim/waveform.png)

---

## How to Run

### Prerequisites
- Any IEEE 1364-2001 compliant Verilog simulator (Vivado, ModelSim, Icarus Verilog, EDA Playground).

### Steps
1. Clone the repository: `git clone https://github.com/Shubhamch703/Elevator-Controller-Verilog.git`
2. Add the design files from the `/src` and `/tb` directories into your simulator workspace.
3. Compile and execute the testbench to verify console logs and timing traces.
