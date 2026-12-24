#!/usr/bin/env bash

# Cutoff range for B and N USPPs (Ry)
CUTOFFS="30 40 50 60 70 80 90"

printf "%-10s %-12s %-18s\n" "#Ecut(Ry)" "Ecutrho(Ry)" "Total_Energy(Ry)" > ecut_convergence.dat

for ecut in $CUTOFFS; do
    ecutrho=$((ecut * 8))
    echo "Processing ecutwfc = ${ecut} Ry (ecutrho = ${ecutrho} Ry)..."

    sed -e "s/__ECUT__/${ecut}/g" \
        -e "s/__ECUTRHO__/${ecutrho}/g" scf.template > input_tmp.in

    mpirun -np 4 pw.x < input_tmp.in > output_tmp.out 2>&1

    if ! grep -q "JOB DONE." output_tmp.out; then
        echo "ERROR: pw.x failed at ecutwfc = ${ecut} Ry! Check output_tmp.out."
        exit 1
    fi

    ENERGY=$(grep '!    total energy' output_tmp.out | tail -n 1 | awk '{print $5}')
    printf "%-10s %-12s %-18s\n" "${ecut}" "${ecutrho}" "${ENERGY}" >> ecut_convergence.dat
done

rm -f input_tmp.in output_tmp.out
echo "Convergence test complete! Data saved to ecut_convergence.dat"

