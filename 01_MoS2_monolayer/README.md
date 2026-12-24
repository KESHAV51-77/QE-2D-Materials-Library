# 01 — Monolayer MoS₂ (2H Phase)

First-principles DFT (PBE) study of monolayer 2H-MoS₂ using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Hexagonal (`ibrav = 4`), 3-atom primitive cell
- **Converged Cutoffs:** `ecutwfc = 70 Ry`, `ecutrho = 560 Ry` (USPP)
- **Converged k-Mesh:** `12 × 12 × 1` (SCF/relaxation), `24 × 24 × 1` (DOS/PDOS)
- **Relaxed Lattice Constant ($a_0$):** `3.185 Å` (`6.0193 Bohr`)
- **Electronic Band Gap ($E_g$):** `1.68 eV` (Direct at **K → K**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`Mo 4d`, `S 3p`) |
| :---: | :---: |
| ![Bands](mos2_bands.png) | ![PDOS](mos2_pdos.png) |

