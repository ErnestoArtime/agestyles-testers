sed -i 's/ok("cambia el precio", \([^)]*)\)/ok("cambia el precio", \1/' $T/p2.mjs
SOLO=12 T=$T timeout 200 node $T/p2.mjs; grep -iE "error|rate|lock" $T/api.log | tail -8 | cut -c1-300
SOLO=15,16,17,18,19 T=$T timeout 200 node $T/p2.mjs | grep -v "✔"
