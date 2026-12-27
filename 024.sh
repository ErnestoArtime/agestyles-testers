D=$(dirname $(which tel))
cat > $D/adm <<'E'
#!/usr/bin/env bash
# adm GET|POST ruta [json]
[ -s /tmp/tok ] || curl -s -XPOST http://127.0.0.1:19081/auth/user/emailpass -H 'content-type: application/json' -d '{"email":"admin@lab.example","password":"Laboratorio-2026"}' | python3 -c 'import json,sys;print(json.load(sys.stdin)["token"])' >/tmp/tok
curl -s -X$1 "http://127.0.0.1:8787/admin-app$2" -H "authorization: Bearer $(cat /tmp/tok)" -H 'content-type: application/json' ${3:+-d "$3"}; echo
E
chmod +x $D/adm
adm GET /admin/agestyles/delivery; adm GET /admin/agestyles/plans | head -c 3500
tel abre negocio; ir "Entrega a domicilio"; tel foto a; tel ui
