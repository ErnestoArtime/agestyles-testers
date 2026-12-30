ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
adb shell settings put system font_scale 1.15; adb shell cmd uimode night yes; tel fallos >/dev/null
entra.sh moda-malecon; tel tap "Demo · Moda"; sleep 6
i=0; for p in "" products product-new inventory orders analytics agent-sale commissions store-customers store-delivery store-payment store-closure size-guides my-account settings store-setup team more; do i=$((i+1)); ir "$p"; tel foto $(printf p%02d $i); done
tel tap "Abrir menú"; sleep 2; tel foto p19; tel tap "Tu cuenta"; sleep 1; tel foto p20
for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do a="$a $(printf p%02d $((k*5+j))).jpg"; done; hoja h$k.jpg $a; done; tel fallos
