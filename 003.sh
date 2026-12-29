curl -s -X POST http://127.0.0.1:19081/auth/customer/emailpass/register -H 'content-type: application/json' -d '{"email":"yane@lab.example","password":"Laboratorio-2026"}' > r.json
tk=$(python3 -c "import json;print(json.load(open('r.json'))['token'])")
curl -s -X POST http://127.0.0.1:8787/store/customers -H "authorization: Bearer $tk" -H 'x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001' -H 'content-type: application/json' -d '{"email":"yane@lab.example","first_name":"Yane","last_name":"Lab"}' | head -c 200; rm r.json
tel abre tienda; tel foto a; tel ui | head -60; 
tel tap Cuenta; sleep 3; tel foto b; tel ui | head -40
hoja s1.jpg a.jpg b.jpg
