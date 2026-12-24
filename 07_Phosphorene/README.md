# 07 — Monolayer Phosphorene (Black Phosphorus)

First-principles DFT (PBE) study of puckered orthorhombic monolayer phosphorene using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Puckered orthorhombic (`ibrav = 8`, space group $Pmna$), 4-atom primitive cell
- **Converged Cutoffs:** `ecutwfc = 50 Ry`, `ecutrho = 400 Ry` (USPP)
- **Converged k-Mesh:** `14 × 10 × 1` (SCF/relaxation), `21 × 15 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constants ($a_0, b_0$):** `3.302 Å` (zigzag), `4.618 Å` (armchair)
- **Electronic Band Gap ($E_g$, PBE):** `0.91 eV` (Direct at **Γ → Γ**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → X → S → Y → Γ`) | Total DOS & PDOS (`P 3p`, `P 3s`) |
| :---: | :---: |
| ![Bands](phosphorene_bands.png) | ![PDOS](phosphorene_pdos.png) |

