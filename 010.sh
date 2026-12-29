ver(){ tel ui | grep -E " de 5|Variantes \(|SKU|DEMO-MODA" | head -4 | tr '\n' '|'; tel ui | sed -n 2p; }
tel tap Cerrar 1; sleep 1
for v in 1 2 3; do for p in "Blusa de algodón" "Guayabera" "Vestido de lino"; do echo "== $v abre $p"; tel tap "$p"; sleep 3; ver; tel foto "r$v-${p%% *}"; tel tap Cerrar 1; sleep 1; done; done
for v in 1 2; do echo "== entrada nueva $v"; entra.sh moda-malecon; tel tap Productos; sleep 5; tel tap "Blusa de algodón"; sleep 3; ver; tel foto n$v; sleep 5; ver; done
