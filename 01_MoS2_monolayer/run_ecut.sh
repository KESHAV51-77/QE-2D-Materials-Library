#!/bin/bash

# 1. Define the testing range (in Rydbergs)
CUTOFFS="30 40 50 60 70 80 90" #change according to material

# 2. Clear old data and write a clean column header
printf "%-10s %-12s %-18s\n" "#Ecut(Ry)" "Ecutrho(Ry)" "Total_Energy(Ry)" > ecut_convergence.dat

# 3. Start the loop to run through each cutoff value
for cut in $CUTOFFS; do
    rho=$((cut * 8))
    echo "Processing ecutwfc = ${cut} Ry, ecutrho = ${rho} Ry..."

    # 4. Replace placeholders in template
    sed -e "s/__ECUT__/${cut}/g" -e "s/__ECUTRHO__/${rho}/g" scf.template > input_tmp.in

    # 5. Execute Quantum ESPRESSO (capturing both stdout and stderr)
    mpirun -np 4 pw.x < input_tmp.in > output_tmp.out 2>&1

    # 6. Verify the calculation finished cleanly before extracting energy
    if ! grep -q "JOB DONE." output_tmp.out; then
        echo "ERROR: pw.x failed at ecutwfc = ${cut} Ry! Check output_tmp.out for details."
        exit 1
    fi

    # 7. Extract the final total energy
    ENERGY=$(grep '!    total energy' output_tmp.out | tail -n 1 | awk '{print $5}')

    # 8. Append the data row to the convergence tracker file
    printf "%-10s %-12s %-18s\n" "${cut}" "${rho}" "${ENERGY}" >> ecut_convergence.dat
done

# 9. Clean up working files only after all runs succeed
rm -f input_tmp.in output_tmp.out
echo "Convergence test complete! Data saved to ecut_convergence.dat"

