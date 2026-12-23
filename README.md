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
├── wumpus-fol/              # Wumpus World in First-Order Logic (Vampire)
│   ├── kb-wumpus.p          # Universal FOL axioms defining world physics
│   ├── facts-wumpus.p       # Instance-specific world configuration and observations
│   └── queries-wumpus.p     # Conjectures testing pit, Wumpus, gold, and safe cells
│
├── nephews-fol/           # Nephews Logic Puzzle in First-Order Logic (Vampire)
│   ├── kb-nephews.p         # FOL axioms modeling puzzle clues
│   └── queries-nephews.p    # Conjectures including kb-nephews.p
│
├── circuit-fol/           # Circuit Verification in First-Order Logic (Vampire)
│   ├── kb-circuit.p         # FOL axioms modeling the circuit components
│   └── queries-circuit.p    # Conjectures including kb-circuit.p
│
├── wumpus-asp/            # Wumpus World in Answer Set Programming (Clingo)
│   ├── kb-wumpus.lp         # Grid rules, cell adjacency, and percept facts
│   └── facts-wumpus.lp    # Instance-specific world configuration and observations
│
├── nephews-asp/           # Nephews Logic Puzzle in ASP (Clingo)
│   └── kb-nephews.lp        # ASP rules and constraints for the nephews puzzle
│
├── circuit-asp/           # Circuit Verification in ASP (Clingo)
│   └── kb-circuit.lp      # ASP model of the arithmetic circuit
└── logs/
    └── output.log           # Raw solver execution logs and proof outputs
```

## Engineering Context

Unlike statistical machine learning, formal reasoning engines provide **mathematical certainty** that a system strictly satisfies all specification rules or provably violates them:

* **Hardware & Circuit Verification (`*-circuit.*`):** Models arithmetic logic gates (multipliers and adders) to formally verify computed outputs against expected specifications—the same paradigm used in silicon design (CPU/GPU verification) to catch hardware bugs before fabrication.
* **Autonomous Planning Under Uncertainty (`*-wumpus.*`):** Deduces safe vs. hazardous states on a 4×4 grid from partial sensor readings (`Breeze`, `Stench`, `Glitter`), mirroring fault diagnosis and safety-critical navigation in robotics.
* **Constraint Satisfaction & Scheduling (`*-nephews.*`):** Solves discrete resource-assignment puzzles using cardinality choice rules (`1 { ... } 1`) and integrity constraints, applicable to timetabling, cloud resource allocation, and dependency resolution.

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
clingo  wumpus-asp/facts-wumpus.lp
clingo  nephews-asp/kb-nephews.lp
clingo  circuit-asp/kb-circuit.lp
```

### Run First-Order Theorem Proving (Vampire)
```bash
vampire wumpus-fol/queries-wumpus.p
vampire nephews-fol/queries-nephews.p
vampire circuit-fol/queries-circuit.p

```

---

## Solver Verification Summary

 | Problem | Solver | Status | Outcome |
 | :--- | :--- | :--- | :--- |
 | Wumpus World (FOL) | Vampire | `Queries` | Evaluates pit, Wumpus, and safe-cell conjectures against grid percepts |
 | Nephews Puzzle (FOL) | Vampire | `CounterSatisfiable` | Identifies countermodels where under-constrained axioms allow multiple assignments |
 | Circuit Verification (FOL) | Vampire | `Theorem` | Refutation proof confirms outputs match specification (`a1 = 12, a2 = 12`) |
 | Wumpus World (ASP) | Clingo | `SATISFIABLE` | Evaluates visited coordinates and sensor percept facts |
 | Nephews Puzzle (ASP) | Clingo | `SATISFIABLE` | Generates valid color and shirt-design answer sets |
 | Circuit Verification (ASP) | Clingo | `UNSATISFIABLE` | Detects mismatch between expected `f = 10` and computed `a1 = 12` |
