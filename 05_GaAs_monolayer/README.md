# 05 — Monolayer Buckled Gallium Arsenide (GaAs)

First-principles DFT (PBE) study of low-buckled hexagonal monolayer GaAs using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Low-buckled hexagonal (`ibrav = 4`, space group $P3m1$), 2-atom primitive cell
- **Converged Cutoffs:** `ecutwfc = 70 Ry`, `ecutrho = 560 Ry` (USPP with Ga $3d$ semi-core states)
- **Converged k-Mesh:** `12 × 12 × 1` (SCF/relaxation), `18 × 18 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `4.043 Å` (`7.6399 Bohr`)
- **Relaxed Buckling Height ($\Delta z$):** `0.594 Å`
- **Electronic Band Gap ($E_g$, PBE):** `~1.05 eV` (Semiconductor; VBM dominated by **As 4p**, CBM by **Ga 4s / 4p**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`As 4p`, `Ga 4p`, `Ga 4s`) |
| :---: | :---: |
| ![Bands](gaas_bands.png) | ![PDOS](gaas_pdos.png) |

## Technical Note on Vacuum-Slab Diagonalization
- Because the Ga pseudopotential includes semi-core $3d$ electrons ($18$ valence electrons = $9$ occupied bands) inside an $18\text{ Å}$ vacuum box, setting excessively high `nbnd` values with default Davidson diagonalization can fail to converge high-lying vacuum plane-wave states (`c_bands: too many bands are not converged`). Setting `nbnd = 14` with Conjugate Gradient diagonalization (`diagonalization = 'cg'`) resolves both the conduction band edge and PDOS cleanly.

