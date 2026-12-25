# QE-2D-Materials-Library

A curated library of **Quantum ESPRESSO** DFT workflows—covering cutoff/k-point convergence, 2D `vc-relax` structural optimization, electronic band structures, and orbital-projected DOS—across 2D materials.

> **Note:** Full convergence plotting workflows and reference data are maintained in [QE-2D-Convergence_test](https://github.com).

## Materials Summary

| # | Material | Phase / Lattice | Relaxed $a_0$ (Å) | Band Gap (PBE) | Type |
| :-: | :--- | :--- | :---: | :---: | :--- |
| 01 | [Monolayer MoS₂](01_MoS2_monolayer/) | 2H Hexagonal | 3.185 | 1.68 eV (Direct, K) | Semiconductor |
| 02 | [Monolayer Graphene](02_Graphene/) | Hexagonal ($P6/mmm$) | 2.465 | 0.00 eV (Dirac cone, K) | Semimetal |
| 03 | [Monolayer h-BN](03_hBN_monolayer/) | Hexagonal | 2.514 | 4.65 eV (Direct, K) | Insulator |
| 04 | [Monolayer Bi₂Se₃ (1 QL)](04_Bi2Se3_monolayer/) | Hexagonal ($R\bar{3}m$ slab) | 4.152 | 0.85 eV (Indirect, near Γ) | Semiconductor |
| 05 | [Monolayer GaAs](05_GaAs_monolayer/) | Buckled Hexagonal ($P3m1$) | 4.043 | ~1.05 eV | Semiconductor |
| 06 | [Monolayer Silicene](06_Silicene/) | Buckled Hexagonal ($P\bar{3}m1$) | 3.867 | 0.00 eV (Dirac cone, K) | Semimetal |
| 07 | [Monolayer Phosphorene](07_Phosphorene/) | Orthorhombic ($Pmna$) | 3.302 / 4.618 | 0.91 eV (Direct, Γ) | Semiconductor |
| 08 | [Monolayer 2H-WSe₂](08_WSe2_monolayer/) | 2H Hexagonal ($P\bar{6}m2$) | 3.319 | 1.55 eV (Direct, K) | Semiconductor |
| 09 | [Monolayer 1T-ZrS₂](09_ZrS2_monolayer/) | 1T Hexagonal ($P\bar{3}m1$) | 3.684 | 1.19 eV (Indirect, Γ → M) | Semiconductor |
| 10 | [Monolayer α-InSe](10_InSe_monolayer/) | Hexagonal ($P\bar{6}m2$) | 4.073 | 1.41 eV (Indirect, near Γ) | Semiconductor |
| 11 | [Monolayer Ti₂CO₂ MXene](11_Ti2CO2_MXene/) | Hexagonal ($P\bar{3}m1$) | 3.033 | 0.26 eV (Indirect, Γ → M) | Semiconductor |
| 12 | [Monolayer 1T-ZrTe₂](12_ZrTe2_monolayer/) | 1T Hexagonal ($P\bar{3}m1$) | 3.976 | 0.00 eV (Semimetal, Γ/M) | Semimetal |

