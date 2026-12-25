# 11 — Monolayer Titanium Carbide MXene (Ti₂CO₂)

First-principles DFT (PBE) study of oxygen-terminated semiconducting monolayer Ti₂CO₂ MXene (`O–Ti–C–Ti–O`) using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Hexagonal MXene (`ibrav = 4`, space group $P\bar{3}m1$), 5-atom primitive cell
- **Pseudopotentials:** PAW (`kjpaw`, PSLibrary 1.0.0)
- **Converged Cutoffs:** `ecutwfc = 70 Ry`, `ecutrho = 560 Ry`
- **Converged k-Mesh:** `12 × 12 × 1` (SCF/relaxation), `24 × 24 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `3.033 Å` (`5.7319 Bohr`)
- **Electronic Band Gap ($E_g$, PBE):** `0.26 eV` (Indirect, **Γ → M**; valence **C 2p / Ti 3d** → conduction **Ti 3d**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`Ti 3d`, `C 2p`, `O 2p`) |
| :---: | :---: |
| ![Bands](ti2co2_bands.png) | ![PDOS](ti2co2_pdos.png) |

