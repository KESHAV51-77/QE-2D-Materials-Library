# 12 — Monolayer Zirconium Ditelluride (1T-ZrTe₂)

First-principles DFT (PBE) study of octahedral semimetallic monolayer 1T-ZrTe₂ using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Octahedral 1T Hexagonal (`ibrav = 4`, space group $P\bar{3}m1$), 3-atom primitive cell
- **Pseudopotentials:** PAW (`kjpaw`, PSLibrary 1.0.0)
- **Converged Cutoffs:** `ecutwfc = 60 Ry`, `ecutrho = 480 Ry`
- **Converged k-Mesh:** `18 × 18 × 1` (SCF/relaxation, Marzari-Vanderbilt smearing), `24 × 24 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `3.976 Å` (`7.5131 Bohr`)
- **Relaxed Total Energy ($E_{\text{tot}}$):** `-1032.62157040 Ry`
- **Electronic Behavior:** Semimetal (`Te 5p` hole pockets at **Γ** overlapping `Zr 4d` electron pockets at **M**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`Te 5p`, `Zr 4d`) |
| :---: | :---: |
| ![Bands](zrte2_bands.png) | ![PDOS](zrte2_pdos.png) |

