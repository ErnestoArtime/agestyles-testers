cd "$LAB"; timeout 400 node agestyles/lab/procesos.mjs 2>&1 | grep -E "^[0-9]+\.|✖|límite|total|bien|Resultado" | tail -80
