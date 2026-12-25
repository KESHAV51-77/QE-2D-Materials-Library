# 08 — Monolayer Tungsten Diselenide (2H-WSe₂)

First-principles scalar-relativistic DFT (PBE) study of trigonal prismatic monolayer 2H-WSe₂ using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** 2H Hexagonal (`ibrav = 4`, space group $P\bar{6}m2$), 3-atom primitive cell
- **Pseudopotentials:** PAW (`kjpaw`, PSLibrary 1.0.0)
- **Converged Cutoffs:** `ecutwfc = 60 Ry`, `ecutrho = 480 Ry`
- **Converged k-Mesh:** `12 × 12 × 1` (SCF/relaxation), `24 × 24 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `3.319 Å` (`6.2727 Bohr`)
- **Electronic Band Gap ($E_g$, scalar-relativistic PBE):** `1.55 eV` (Direct at **K → K**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`W 5d`, `Se 4p`) |
| :---: | :---: |
| ![Bands](wse2_bands.png) | ![PDOS](wse2_pdos.png) |

