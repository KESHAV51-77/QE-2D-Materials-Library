# 10 — Monolayer Indium Selenide (α-InSe)

First-principles DFT (PBE) study of quadruple-layer (`Se–In–In–Se`) monolayer α-InSe using Quantum ESPRESSO (`pw.x`).

## Computed Properties
- **Crystal Structure:** Hexagonal quadruple layer (`ibrav = 4`, space group $P\bar{6}m2$), 4-atom primitive cell
- **Pseudopotentials:** PAW (`kjpaw`, PSLibrary 1.0.0)
- **Converged Cutoffs:** `ecutwfc = 60 Ry`, `ecutrho = 480 Ry`
- **Converged k-Mesh:** `12 × 12 × 1` (SCF/relaxation), `24 × 24 × 1` (DOS/PDOS, tetrahedra)
- **Relaxed Lattice Constant ($a_0$):** `4.073 Å` (`7.6965 Bohr`)
- **Electronic Band Gap ($E_g$, PBE):** `1.41 eV` (Indirect, Mexican-hat VBM near **Γ** → sharp CBM at **Γ**)

## Electronic Band Structure & PDOS

| Band Structure (`Γ → M → K → Γ`) | Total DOS & PDOS (`Se 4p`, `In 5s`, `In 5p`) |
| :---: | :---: |
| ![Bands](inse_bands.png) | ![PDOS](inse_pdos.png) |

