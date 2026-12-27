. $T/f.sh
cd $T; cat > s10.mjs <<'E'
export default async ({ L,N,A,P,pide,moda,bodega,belleza,of,om,sql }) => {
 const a=await P(N+"/vendor/agestyles/currency",{follow_platform:false,cup_per_usd:1000,rounding:10,adjust_pct:0},bodega.h); console.log(a.s,JSON.stringify(a.d).slice(0,250));
 const b=await P(N+"/vendor/agestyles/cup-prices",{offer_id:of(om,"SOMBRERO-YAREY-1").id,cup_price:15555},moda.h); console.log(b.s);
 console.log(JSON.stringify(sql("select metadata from seller where handle in ('demo-belleza','demo-moda-malecon')")).slice(0,900));
 const v=await P(N+"/vendor/agestyles/sales-mode",{sales_mode:"catalog_whatsapp",mode:"catalog_whatsapp"},belleza.h); console.log(v.s,JSON.stringify(v.d).slice(0,300)); };
E
node lab.mjs ./s10.mjs; cd - >/dev/null
tel tap Filtros; sleep 2; tel tap Restablecer; sleep 2; tel ui | grep "F \|Ver .* prod"; tel tap "Bajar máximo"; sleep 2;  tel ui | grep "F \|Ver .* prod"; tel tap "Subir máximo"; sleep 3; tel foto h0; tel ui | grep "F \|Ver .* prod"; tel tap Restablecer; tel tap "Cerrar filtros" 1; sleep 1
tel cierra tienda; tel abre tienda; sleep 3; tel campo 0 "sombrero"; kb; sleep 4; tel foto h1; tel tap "Sombrero de"; sleep 4; tel foto h2; tel tap Cerrar 1; tel tap "Borrar búsqueda"; tel campo 0 "cafe"; kb; sleep 4; tel foto h3; tel tap "Café molido"; sleep 4;tel tap "250 g"; sleep 3; tel foto h4
hoja h.jpg h0.jpg h1.jpg h2.jpg h3.jpg h4.jpg
