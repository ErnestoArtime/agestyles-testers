export PATH="$LAB/agestyles/lab:$PATH"
mal=0; tot=0
prueba(){ # nombre, texto del SKU esperado
  tel tap "$1" || return; sleep 2; u=$(tel ui); tot=$((tot+1)); t=$(echo "$u" | sed -n 2p); s=$(echo "$u" | grep -m1 -o "DEMO-MODA-MALECON-[A-Z-]*"); p=$(echo "$u" | grep -o "[0-9] de 5")
  if [[ "$s" == *"$2"* ]]; then echo "bien $3 | $p | $s"; else mal=$((mal+1)); echo "MAL  $3 | $p | $t | $s"; tel foto "mal$tot"; fi
  tel tap Cerrar 1; sleep .5; }
for v in 1 2 3; do tel cierra negocio; entra.sh moda-malecon; tel tap Productos; [ $v = 1 ] && sleep 5; prueba "Blusa de algodón" BLUSA "frio$v"; prueba "Guayabera" GUAYABERA "luego$v"; done
echo "-- con la CPU ocupada"; for i in $(seq $(nproc)); do timeout 200 sh -c 'while :; do :; done' & done
for v in 4 5 6; do tel cierra negocio; entra.sh moda-malecon; tel tap Productos; sleep 4; prueba "Blusa de algodón" BLUSA "carga$v"; prueba "Guayabera" GUAYABERA "carga$v"; done
echo "mal $mal de $tot"
