sed -i 's/ok("cambia el precio", .*\.s === 200); const f/const rp = await P(u, { sale: [{ variant_id: S, price: 25.5, stock: 99 }] }, moda.h); ok("cambia el precio", rp.s === 200, rp); const f/' $T/p2.mjs
SOLO=12 T=$T timeout 200 node $T/p2.mjs | grep -A1 "✖ cambia el precio"; tail -60 $T/api.log | grep -v "GET\|debug" | tail -15 | cut -c1-400
