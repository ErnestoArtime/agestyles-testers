S=$(cat /tmp/bel)
adb shell dumpsys window | grep -m1 mCurrentFocus; tel ui | head -4
pid=$(adm GET /admin/agestyles/plans | python3 -c 'import json,sys;p=json.load(sys.stdin)["payments"];print(json.dumps(p),file=sys.stderr);print(p[0]["id"])')
adm POST /admin/agestyles/plans "{\"action\":\"decide_payment\",\"seller_id\":\"$S\",\"payment_id\":\"$pid\",\"decision\":\"approve\"}" | tail -c 150
tel cierra negocio; tel abre negocio; ir "Mi plan"; tel foto a; tel ui | sed -n 5,14p
ir "Equipo y permisos"; tel foto b; tel ui | sed -n 5,40p; tel tap Invitar; sleep 1; tel foto c; tel ui | sed -n 5,40p
hoja h.jpg a.jpg b.jpg c.jpg
