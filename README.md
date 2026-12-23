# Automated Reasoning & Formal Verification (Clingo & Vampire)

Declarative logic modeling and automated theorem proving across three benchmark domains—**hardware circuit verification**, **autonomous spatial planning**, and **combinatorial constraint satisfaction**—implemented in **Answer Set Programming (ASP / Clingo)** and **Typed First-Order Logic (TPTP / Vampire)**.

---
## Overview

This repository explores two declarative reasoning paradigms across three problem domains:

1. **Wumpus World:** Deductive spatial reasoning on a 4×4 grid to infer the locations of pits, the Wumpus, and gold from sensor percepts (breezes, stenches, and glitter).
<img width="125" height="121" alt="Screenshot 2026-12-22 at 20 07 56" src="https://github.com/user-attachments/assets/3d00788c-91a8-4468-9f15-1c0426a813d8" />
<img width="115" height="115" alt="Screenshot 2026-12-22 at 20 08 03" src="https://github.com/user-attachments/assets/216663b2-9ad7-4fae-a217-1a29d9e6d9eb" />

2. **Arithmetic Logic Circuit Verification:** Formal verification of a digital circuit consisting of three multipliers (`m1`, `m2`, `m3`) and two adders (`a1`, `a2`) against expected output values.
<img width="255" height="125" alt="Screenshot 2026-12-22 at 20 08 10" src="https://github.com/user-attachments/assets/ee51418d-4ebf-40fc-ba2b-98d15ccf730e" />

3. **The Nephews Logic Grid Puzzle:** Constraint satisfaction matching Huey, Dewey, and Louie to their ages, shirt colors, and shirt designs.
<img width="275" height="100" alt="Screenshot 2026-12-22 at 20 08 18" src="https://github.com/user-attachments/assets/79423da3-c78b-4f36-a4f4-ff8ac3ee14ac" />

---

## Repository Structure

```text
├── circuit/
│   ├── kb-circuit.lp        # ASP circuit specification and integrity constraints
│   ├── kb-circuit.p         # TPTP typed first-order logic circuit specification
│   └── queries-circuit.p    # TPTP conjecture verifying circuit outputs
├── nephews/
│   ├── kb-nephews.lp        # ASP choice rules and puzzle constraints
│   └── kb-nephews.p         # TPTP axioms for the nephews puzzle
├── wumpus/
│   ├── kb-wumpus.lp         # ASP grid rules, adjacency, and percept facts
│   ├── queries-wumpus.lp    # ASP queries for safe/hazardous cells
│   ├── kb-wumpus.p          # TPTP axioms for Wumpus World physics
│   └── percepts-wumpus.p    # TPTP axioms for visited cells and percepts
└── logs/
    └── execution-output.txt # Raw solver execution logs
```
```text
├── wumpus-fol/              # Wumpus World in First-Order Logic (Vampire)
│   ├── kb-wumpus.p          # Universal FOL axioms defining world physics
│   ├── facts-wumpus.p       # Ground axioms for visited cells and percepts
│   └── queries-wumpus.p     # Conjectures testing pit, Wumpus, gold, and safe cells
│
├── nephews-fol/           # Nephews Logic Puzzle in First-Order Logic (Vampire)
│   ├── kb-nephews.p         # Typed FOL axioms modeling puzzle clues
│   └── queries-nephews.p    # Conjecture testing puzzle deductions
│
├── circuit-fol/           # Circuit Verification in First-Order Logic (Vampire)
│   ├── kb-circuit.p         # TPTP circuit equations (product, sum)
│   └── queries-circuit.p    # Conjecture verifying output equivalence
│
├── wumpus-asp/            # Wumpus World in Answer Set Programming (Clingo)
│   ├── kb-wumpus.lp         # Grid rules, cell adjacency, and percept facts
│   └── queries-wumpus.lp    # Queries evaluating cell safety and hazards
│
├── nephews-asp/           # Nephews Logic Puzzle in ASP (Clingo)
│   └── kb-nephews.lp        # Cardinality choice rules and integrity constraints
│
├── circuit-asp/           # Circuit Verification in ASP (Clingo)
│   └── kb-circuit.lp      # Arithmetic rules and output integrity constraints
└── logs/
    └── output.log           # Raw solver execution logs and proof outputs
```

## Engineering Context

Unlike statistical machine learning, formal reasoning engines provide **mathematical certainty** that a system strictly satisfies all specification rules or provably violates them:

* **Hardware & Circuit Verification (`*-circuit.*`):** Models arithmetic logic gates (multipliers and adders) to formally verify computed outputs against expected specifications—the same paradigm used in silicon design (CPU/GPU verification) to catch hardware bugs before fabrication.
* **Autonomous Planning Under Uncertainty (`*-wumpus.*`):** Deduces safe vs. hazardous states on a 4×4 grid from partial sensor readings (`Breeze`, `Stench`, `Glitter`), mirroring fault diagnosis and safety-critical navigation in robotics.
* **Constraint Satisfaction & Scheduling (`*-nephews.*`):** Solves discrete resource-assignment puzzles using cardinality choice rules (`1 { ... } 1`) and integrity constraints, applicable to timetabling, cloud resource allocation, and dependency resolution.

---

## Repository Contents

All files reside in the root directory so relative `include(...)` directives execute out of the box:

| File | Engine / Format | Role |
| :--- | :--- | :--- |
| `kb-circuit.lp` | Clingo (ASP) | Arithmetic circuit rules and output integrity constraints |
| `kb-circuit.p` | Vampire (TPTP) | Typed First-Order Logic (`tff`) circuit equations (`$product`, `$sum`) |
| `queries-circuit.p` | Vampire (TPTP) | Conjecture verifying circuit output equivalence (`f = a1 & g = a2`) |
| `kb-wumpus.lp` | Clingo (ASP) | 4×4 grid rules, cell adjacency, sensor rules, and percept facts |
| `queries-wumpus.lp` | Clingo (ASP) | Queries evaluating cell safety, pits, Wumpus, and gold locations |
| `kb-wumpus.p` | Vampire (TPTP) | Universal FOL axioms (`! [X, Y]`) defining Wumpus World physics |
| `percepts-wumpus.p` | Vampire (TPTP) | FOL axioms recording visited coordinates and sensor percepts |
| `kb-nephews.lp` | Clingo (ASP) | Choice rules and constraints for the logic grid puzzle |
| `kb-nephews.p` | Vampire (TPTP) | Typed FOL axioms modeling the nephews puzzle clues |
| `output.log` | Plain Text | Raw solver execution logs, refutation proofs, and model outputs |

---

## Prerequisites

* **[Clingo](https://potassco.org)** (v5.7+) — Answer Set Programming grounder and solver
* **[Vampire](https://github.io)** (v4.7+) — Automated First-Order Logic theorem prover

---

## Quick Start

Clone the repository and run the solvers directly from the project root:

```bash
git clone https://github.com/codecyrax/automated-reasoning-clingo-vampire.git
cd automated-reasoning-clingo-vampire
```

### Run Answer Set Programming (Clingo)
```bash
clingo kb-circuit.lp
clingo kb-nephews.lp
clingo kb-wumpus.lp
clingo queries-wumpus.lp
```

### Run First-Order Theorem Proving (Vampire)
```bash
vampire queries-circuit.p
vampire kb-nephews.p
```

---

## Solver Verification Summary

| Problem | Solver | Command | Status | Outcome |
| :--- | :--- | :--- | :--- | :--- |
| **Circuit** | Vampire | `vampire queries-circuit.p` | `Theorem` | Refutation proof confirms outputs match specification (`a1 = 12, a2 = 12`) |
| **Circuit** | Clingo | `clingo kb-circuit.lp` | `UNSATISFIABLE` | Detects mismatch between expected `f = 10` and computed `a1 = 12` |
| **Nephews** | Clingo | `clingo kb-nephews.lp` | `SATISFIABLE` | Generates valid color and shirt-design answer sets |
| **Nephews** | Vampire | `vampire kb-nephews.p` | `CounterSatisfiable` | Identifies countermodels where under-constrained axioms allow multiple assignments |
| **Wumpus** | Clingo | `clingo kb-wumpus.lp` | `SATISFIABLE` | Evaluates visited coordinates and sensor percept facts |
