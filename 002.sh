cd $LAB; { sed -n '1,/^const vm = /p' agestyles/lab/procesos.mjs; cat <<'J'
const u = N + "/vendor/agestyles/home-delivery";
console.log(JSON.stringify((await pide(u, { h: belleza.h })).d).slice(0, 400));
const q = await P(u, { offered: false }, belleza.h); console.log(JSON.stringify(q).slice(0, 500));
console.log(JSON.stringify((await pide(N + "/vendor/agestyles/store-info", { h: belleza.h })).d).slice(0, 700));
J
} > agestyles/lab/s.mjs; node agestyles/lab/s.mjs 2>&1 | tail -12
