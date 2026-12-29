cd "$LAB"; SOLO=1,2,3,23,35,40,41 timeout 400 node agestyles/lab/procesos.mjs 2>&1 | grep -vE "^  ✔" | tail -40
