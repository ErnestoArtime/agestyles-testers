export SOLO=42,43,44,45
cd $GITHUB_WORKSPACE 2>/dev/null; pwd; ls agestyles/lab | head -20; tail -5 $T/api.log
node agestyles/lab/procesos.mjs 2>&1 | tail -250
