# 09 — Monolayer Zirconium Disulfide (1T-ZrS₂)

First-principles DFT (PBE) study of octahedral monolayer 1T-ZrS₂ using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Octahedral 1T Hexagonal (`ibrav = 4`, space group $P\bar{3}m1$), 3-atom primitive cell
- **Pseudopotentials:** PAW (`kjpaw`, PSLibrary 1.0.0)
- **Converged Cutoffs:** `ecutwfc = 60 Ry`, `ecutrho = 480 Ry`
- **Converged k-Mesh:** `12 × 12 × 1` (SCF/relaxation), `24 × 24 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `3.684 Å` (`6.9621 Bohr`)
- **Electronic Band Gap ($E_g$, PBE):** `1.19 eV` (Indirect, **Γ → M**; $d^0$ valence **S 3p** → conduction **Zr 4d**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`S 3p`, `Zr 4d`) |
| :---: | :---: |
| ![Bands](zrs2_bands.png) | ![PDOS](zrs2_pdos.png) |

