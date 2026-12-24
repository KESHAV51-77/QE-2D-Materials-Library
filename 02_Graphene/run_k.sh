#!/usr/bin/env bash

# Even k-point meshes (multiples of 6 include the K-point directly)
KGRIDS="6 12 18 24 30 36"

printf "%-10s %-18s\n" "#K-grid" "Total_Energy(Ry)" > kcut_convergence.dat

for k in $KGRIDS; do
    echo "Processing k-grid = ${k}x${k}x1..."

    sed -e "s/_s_/${k}/g" scfk.template > input_tmp.in

    mpirun -np 4 pw.x < input_tmp.in > output_tmp.out 2>&1

    if ! grep -q "JOB DONE." output_tmp.out; then
        echo "ERROR: pw.x failed at k-grid = ${k}x${k}x1! Check output_tmp.out."
        exit 1
    fi

    ENERGY=$(grep '!    total energy' output_tmp.out | tail -n 1 | awk '{print $5}')
    printf "%-10s %-18s\n" "${k}x${k}x1" "${ENERGY}" >> kcut_convergence.dat
done

rm -f input_tmp.in output_tmp.out
echo "Convergence test complete! Data saved to kcut_convergence.dat"

