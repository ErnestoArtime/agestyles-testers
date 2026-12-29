ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
adb shell settings put system font_scale 1.3; adb shell cmd uimode night yes; tel cierra negocio; tel abre negocio; tel foto s0; tel ui | head -8
entra.sh moda-malecon; tel tap "Demo · Moda"; sleep 6
i=0; for p in "" products inventory orders more agent-sale store-customers movements store-restock analytics commissions store-coupons store-info store-delivery store-setup store-template store-share team; do i=$((i+1)); ir "$p"; tel foto $(printf p%02d $i); done
tel tap "Abrir menú"; sleep 2; tel foto p19; tel atras
for k in 0 1 2; do a=""; for j in 1 2 3 4 5 6; do a="$a $(printf p%02d $((k*6+j))).jpg"; done; hoja h$k.jpg $a; done; hoja h3.jpg s0.jpg p19.jpg; tel fallos
