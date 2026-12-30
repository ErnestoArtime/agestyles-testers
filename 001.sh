cd $LAB; SOLO=45,46,47 node agestyles/lab/procesos.mjs 2>&1 | tail -260; tail -c 2500 $T/api.log | grep -aiE 'error' | tail -8
