# 03 — Monolayer Hexagonal Boron Nitride (h-BN)

First-principles DFT (PBE) study of monolayer hexagonal Boron Nitride using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Hexagonal (`ibrav = 4`, derived from `mp-984`), 2-atom primitive cell
- **Converged Cutoffs:** `ecutwfc = 70 Ry`, `ecutrho = 560 Ry` (USPP)
- **Converged k-Mesh:** `14 × 14 × 1` (SCF/relaxation), `28 × 28 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `2.514 Å` (`4.7512 Bohr`, $d_{\text{B–N}} = 1.451\text{ Å}$)
- **Electronic Band Gap ($E_g$):** `4.65 eV` (Direct at **K → K**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`N 2p`, `B 2p`, `N 2s`, `B 2s`) |
| :---: | :---: |
| ![Bands](hbn_bands.png) | ![PDOS](hbn_pdos.png) |

