#!/bin/env bash

# 2. Clear old data and write a clean column header
printf "%-10s %-18s\n" "#K-grid"  "Total_Energy(Ry)" > kcut_convergence.dat

# 3. Start the loop to run through each cutoff value
for k in {2..18..2}; do
    echo "Processing ecutwfc = ${k}x${k}x1..."

    # 4. Replace placeholders in template
    sed -e "s/_s_/${k}/g"  scfk.template > input_tmp.in

    # 5. Execute Quantum ESPRESSO (capturing both stdout and stderr)
    mpirun -np 4 pw.x < input_tmp.in > output_tmp.out 2>&1

    # 6. Verify the calculation finished cleanly before extracting energy
    if ! grep -q "JOB DONE." output_tmp.out; then
        echo "ERROR: pw.x failed at K-val = ${k}! Check output_tmp.out for details."
        exit 1
    fi

    # 7. Extract the final total energy
    ENERGY=$(grep '!    total energy' output_tmp.out | tail -n 1 | awk '{print $5}')

    # 8. Append the data row to the convergence tracker file
    printf "%-10s %-18s\n" "${k}x${k}x1"  "${ENERGY}" >> kcut_convergence.dat
done

# 9. Clean up working files only after all runs succeed
rm -f input_tmp.in output_tmp.out
echo "Convergence test complete! Data saved to kcut_convergence.dat"

