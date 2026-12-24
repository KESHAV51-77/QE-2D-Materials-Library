#!/usr/bin/env bash

# Anisotropic k-grids matching b/a = 1.40
KPAIRS=("6 4" "10 7" "14 10" "18 13")

printf "%-12s %-18s\n" "#K-grid" "Total_Energy(Ry)" > kcut_convergence.dat

for pair in "${KPAIRS[@]}"; do
    kx=$(echo "$pair" | awk '{print $1}')
    ky=$(echo "$pair" | awk '{print $2}')
    echo "Processing k-grid = ${kx}x${ky}x1..."

    sed -e "s/_kx_/${kx}/g" -e "s/_ky_/${ky}/g" scfk.template > input_tmp.in

    mpirun -np 4 pw.x < input_tmp.in > output_tmp.out 2>&1

    if ! grep -q "JOB DONE." output_tmp.out; then
        echo "ERROR: pw.x failed at k-grid = ${kx}x${ky}x1! Check output_tmp.out."
        exit 1
    fi

    ENERGY=$(grep '!    total energy' output_tmp.out | tail -n 1 | awk '{print $5}')
    printf "%-12s %-18s\n" "${kx}x${ky}x1" "${ENERGY}" >> kcut_convergence.dat
done

rm -f input_tmp.in output_tmp.out
echo "Convergence test complete! Data saved to kcut_convergence.dat"

