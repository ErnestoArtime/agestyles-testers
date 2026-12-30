cd $LAB; { sed -n '1,/^const vm = /p' agestyles/lab/procesos.mjs; cat <<'J'
const u = (id) => `${N}/vendor/agestyles/orders/${id}/collect`;
const saldo = async () => (await pide(N + "/vendor/agestyles/commissions/balance", { h: gestor.h })).d;
console.log("agentes", sql("select id,code,member_id,active,seller_id from agestyles_sales_agent"));
console.log("reglas", sql("select id,seller_id,agent_id,kind,value,active from agestyles_commission_rule") );
console.log("saldo", JSON.stringify(await saldo()));
const o = om.filter((x) => x.inventory_quantity >= 3)[0]; const x = await compra(ana, [[o, 1]], { codigo: "DEMOMODA" }); await espera(6);
const id = pedidoDe(x.grupo, moda).id; console.log("pedido", id, sql(`select metadata from "order" where id='${id}'`), sql(`select c.metadata from cart c join order_cart oc on oc.cart_id=c.id where oc.order_id='${id}'`));
console.log("venta antes", sql(`select id,agent_id,status,total from agestyles_agent_sale where order_id='${id}'`));
console.log(JSON.stringify(await P(u(id), { method: "cash" }, moda.h)).slice(0, 300)); await espera(10);
console.log("venta después", sql(`select id,agent_id,status,total,lines from agestyles_agent_sale where order_id='${id}'`));
console.log("apuntes", sql("select sale_id,agent_id,kind,amount from agestyles_commission_entry order by created_at desc limit 6"));
console.log("saldo", JSON.stringify(await saldo()));
J
} > agestyles/lab/s.mjs; node agestyles/lab/s.mjs 2>&1 | tail -40; grep -aiE "commission|agent" $T/api.log | grep -aiE "error|warn" | tail -5
