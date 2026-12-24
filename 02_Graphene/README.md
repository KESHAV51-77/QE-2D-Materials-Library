# 02 — Monolayer Graphene

First-principles DFT (PBE) study of freestanding monolayer graphene using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Hexagonal (`ibrav = 4`, space group $P6/mmm$), 2-atom primitive cell
- **Converged Cutoffs:** `ecutwfc = 70 Ry`, `ecutrho = 560 Ry` (USPP)
- **Converged k-Mesh:** `24 × 24 × 1` (SCF/relaxation, Marzari-Vanderbilt smearing), `36 × 36 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `2.465 Å` (`4.6585 Bohr`, $d_{\text{C–C}} = 1.423\text{ Å}$)
- **Electronic Band Gap ($E_g$):** `0.00 eV` (Zero-gap semimetal with linear Dirac cone at **K**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`C 2p`, `C 2s`) |
| :---: | :---: |
| ![Bands](graphene_bands.png) | ![PDOS](graphene_pdos.png) |

