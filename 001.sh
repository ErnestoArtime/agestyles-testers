cat > $T/abrir.sh <<'S'
declare -A K=([Blusa]=BLUSA [Guayabera]=GUAYABERA [Pantal]=PANTALON [Sombrero]=SOMBRERO)
bien=0; mal=0; nada=0; fin=$(( $(date +%s) + ${1:-330} ))
while [ $(date +%s) -lt $fin ]; do for p in Blusa Guayabera Pantal; do [ $(date +%s) -lt $fin ] || break
 adb shell am force-stop com.eavlabs.agestyles.businesslab; adb shell monkey -p com.eavlabs.agestyles.businesslab -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
 for i in 1 2 3 4 5 6 7 8; do tel ui > /tmp/u; grep -q "^\*.*Productos \[" /tmp/u && break; sleep 1; done
 tel tap Productos >/dev/null; for i in 1 2 3 4 5 6; do tel ui > /tmp/u; grep -q "$p" /tmp/u && break; sleep 1; done
 tel tap "$p" >/dev/null || { nada=$((nada+1)); cp /tmp/u nada-$nada.txt; continue; }
 sleep 3; tel ui > /tmp/u; s=$(grep -oE "DEMO-MODA-MALECON-[A-Z]+" /tmp/u | head -1); t=$(grep -oE "[0-9] de 5" /tmp/u | head -1)
 case "$s" in *${K[$p]}*) bien=$((bien+1));; "") nada=$((nada+1)); cp /tmp/u nada-$nada.txt;; *) mal=$((mal+1)); echo "MAL: $p ($t) enseña $s"; tel foto mal-$mal;; esac
done; done; echo "bien $bien · mal $mal · sin medir $nada"
S
P=$(grep "demo-moda-malecon@" "$T/cuentas.txt" | grep -oE '"password":"[^"]+' | cut -d'"' -f4)
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel tap "Mantener mi sesión"; tel campo 0 "agestylesdevelop+demo-moda-malecon@gmail.com"; tel campo 1 "$P"; tel tap Continuar; sleep 8; tel foto s1; tel ui | head -12
adb shell am force-stop com.eavlabs.agestyles.businesslab; tel abre negocio; tel foto s2; tel ui | head -8
bash $T/abrir.sh 200
