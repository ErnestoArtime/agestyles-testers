cd $LAB; SOLO=48,49,50 node agestyles/lab/procesos.mjs 2>&1 | tail -260; tail -c 2500 $T/api.log | grep -aiE 'error' | tail -8
