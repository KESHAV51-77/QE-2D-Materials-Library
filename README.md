# QE-2D-Materials-Library

A curated library of **Quantum ESPRESSO** DFT workflows—covering cutoff/k-point convergence, 2D `vc-relax` structural optimization, electronic band structures, and orbital-projected DOS—across 2D materials.

> **Note:** Full convergence plotting workflows and reference data are maintained in [QE-2D-Convergence_test](https://github.com).

## Materials Summary

| # | Material | Phase / Lattice | Relaxed $a_0$ (Å) | Band Gap (PBE) | Type |
| :-: | :--- | :--- | :---: | :---: | :--- |
| 01 | [Monolayer MoS₂](01_MoS2_monolayer/) | 2H Hexagonal | 3.185 | 1.68 eV (Direct, K) | Semiconductor |
| 02 | [Monolayer Graphene](02_Graphene/) | Hexagonal ($P6/mmm$) | 2.465 | 0.00 eV (Dirac cone, K) | Semimetal |
| 03 | [Monolayer h-BN](03_hBN_monolayer/) | Hexagonal | 2.514 | 4.65 eV (Direct, K) | Insulator |
