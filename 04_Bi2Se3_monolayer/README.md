# 04 — Monolayer Bismuth Selenide (Bi₂Se₃, 1 Quintuple Layer)

First-principles scalar-relativistic DFT (PBE) study of 1-quintuple-layer (`Se–Bi–Se–Bi–Se`) monolayer Bi₂Se₃ using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Hexagonal (`ibrav = 4`, derived from $R\bar{3}m$ `mp-541837`), 5-atom quintuple-layer primitive cell
- **Converged Cutoffs:** `ecutwfc = 60 Ry`, `ecutrho = 480 Ry` (USPP)
- **Converged k-Mesh:** `12 × 12 × 1` (SCF/relaxation), `24 × 24 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `4.152 Å` (`7.8464 Bohr`)
- **Electronic Band Gap ($E_g$, scalar-relativistic PBE):** `0.85 eV` (Indirect, camel-back VBM near **Γ** → CBM at **Γ**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`Se 4p`, `Bi 6p`) |
| :---: | :---: |
| ![Bands](bi2se3_bands.png) | ![PDOS](bi2se3_pdos.png) |

