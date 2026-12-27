base64 -d > $T/ve.mjs <<'ZZ'
aW1wb3J0ICogYXMgbCBmcm9tICIuL2xpYi5tanMiOyBjb25zdCB7IEEsIE4sIEwsIFAsIHBpZGUs
IGFkbWluLCBzcWwsIGNvcnRvLCBtb2RhLCBjb21wcmFkb3IsIGNvbXByYSwgb2ZlcnRhcywgZXNw
ZXJhIH0gPSBsOyBjb25zdCBhbmEgPSBhd2FpdCBjb21wcmFkb3IoImFuYSIpOyBhd2FpdCBQKEEg
KyAiL2FkbWluL2FnZXN0eWxlcy9kZWxpdmVyeS9vcHRpb25zIiwgeyBhY3Rpb246ICJyZXN0b3Jl
IiB9LCBhZG1pbik7IGF3YWl0IFAoQSArICIvYWRtaW4vYWdlc3R5bGVzL2RlbGl2ZXJ5IiwgeyBt
b2RlOiAiZml4ZWQiIH0sIGFkbWluKTsKY29uc3QgbyA9IChhd2FpdCBvZmVydGFzKG1vZGEuaWQp
KS5maWx0ZXIoKHgpID0+IHguaW52ZW50b3J5X3F1YW50aXR5ID49IDMpWzBdOyBjb25zdCBjID0g
YXdhaXQgY29tcHJhKGFuYSwgW1tvLCAxXV0sIHsgY29kaWdvOiAiVkVSQTIwMjYiIH0pOyBjb25z
dCBpZCA9IGMuZ3J1cG8ub3JkZXJzWzBdLmlkOyBhd2FpdCBlc3BlcmEoNCk7IGNvbnN0IHRvdCA9
IChhd2FpdCBwaWRlKGAke059L3ZlbmRvci9vcmRlcnMvJHtpZH0/ZmllbGRzPWlkLHRvdGFsYCwg
eyBoOiBtb2RhLmggfSkpLmQub3JkZXIudG90YWw7IGNvbnN0IHAgPSBhd2FpdCBQKGAke0x9L3N0
b3JlL29yZGVycy8ke2lkfS9tYW51YWwtcGF5bWVudHNgLCB7IGFtb3VudDogdG90LCBjdXJyZW5j
eV9jb2RlOiAidXNkIiwgbWV0aG9kOiAiY2FzaCIsIHJlZmVyZW5jZTogIlZFIiwgc2VsbGVyX2lk
OiBtb2RhLmlkIH0sIGFuYS5oKTsgY29uc29sZS5sb2coY29ydG8oYXdhaXQgUChgJHtBfS9hZG1p
bi9tYW51YWwtcGF5bWVudHMvJHtwLmQubWFudWFsX3BheW1lbnQuaWR9L3ZlcmlmeWAsIHt9LCBh
ZG1pbikpKTsgYXdhaXQgZXNwZXJhKDcpOwpjb25zb2xlLmxvZygiY29taXNpw7NuIGRlIGxhIHBl
cnNvbmEgeWEgcXVpdGFkYToiLCBzcWwoYHNlbGVjdCBzLnN0YXR1cyxzLnRvdGFsLChzZWxlY3Qg
c3VtKGFtb3VudCkgZnJvbSBhZ2VzdHlsZXNfY29tbWlzc2lvbl9lbnRyeSBlIHdoZXJlIGUuc2Fs
ZV9pZD1zLmlkKSBmcm9tIGFnZXN0eWxlc19hZ2VudF9zYWxlIHMgd2hlcmUgcy5vcmRlcl9pZD0n
JHtpZH0nYCksICJ8IG1pZW1icm86Iiwgc3FsKGBzZWxlY3QgY291bnQoKikgZnJvbSBzZWxsZXJf
bWVtYmVyIHNtIGpvaW4gbWVtYmVyIG0gb24gbS5pZD1zbS5tZW1iZXJfaWQgd2hlcmUgbS5lbWFp
bD0ndmVuZGVAbGFiLmV4YW1wbGUnIGFuZCBzbS5kZWxldGVkX2F0IGlzIG51bGxgKSk7Cg==
ZZ
. $T/ir.sh; cd $T; node ve.mjs; cd - >/dev/null
tel xy 74 206; sleep 2; tel foto D0; tel atras
ir "Solicitudes de categoría"; tel tap Decidir; sleep 2; tel foto D1; $T/u.sh 25; tel atras
ir "Pedidos del marketplace"; tel tap "Ver Pedido #7"; sleep 5; tel baja 4
for i in 1 2 3; do tel tap "Avanzar entrega"; sleep 2; tel tap "Avanzar" 1 >/dev/null || tel tap Avanzar; sleep 6; tel baja 4; done
tel tap Devoluciones; sleep 4; tel baja 2; $T/u.sh 40 | tail -8; tel ui | grep "^\*.*disponibles" ; tel tap "1 disponibles"; sleep 1; tel baja 2; tel campo 1 "Llego roto"; tel atras; tel tap "Registrar devolución"; sleep 2; tel foto D2; tel tap Confirmar; sleep 6; tel foto D3; $T/u.sh 14
hoja h.jpg D0.jpg D1.jpg D2.jpg D3.jpg
