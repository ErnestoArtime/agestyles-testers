. $T/f.sh
sed -i 's/const id = .*at(-1)?.id;/const id = p.payable?.at(-1)?.id; console.log(JSON.stringify(p.payable));/; s/period: "month"/period: "monthly"/; s/jug, "PL-1"\], \[bodega, "PL-2"/jug, "PL-1"], [bodega, "PL-2"/' $T/pl.mjs; node $T/pl.mjs
sed -i 's/"monthly"/"month"/' $T/pl.mjs;  node $T/pl.mjs
sed -i 's/"month"/"1m"/' $T/pl.mjs;  node $T/pl.mjs
