# 06 — Monolayer Buckled Silicene (Si)

First-principles DFT (PBE) study of low-buckled hexagonal silicene using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Low-buckled hexagonal (`ibrav = 4`, space group $P\bar{3}m1$), 2-atom primitive cell
- **Converged Cutoffs:** `ecutwfc = 50 Ry`, `ecutrho = 400 Ry` (USPP)
- **Converged k-Mesh:** `18 × 18 × 1` (SCF/relaxation, Marzari-Vanderbilt smearing), `30 × 30 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `3.867 Å` (`7.3081 Bohr`)
- **Relaxed Buckling Height ($\Delta z$):** `0.456 Å`
- **Electronic Band Gap ($E_g$, PBE):** `0.00 eV` (Zero-gap semimetal with linear Dirac cone at **K**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`Si 3p`, `Si 3s`) |
| :---: | :---: |
| ![Bands](silicene_bands.png) | ![PDOS](silicene_pdos.png) |

