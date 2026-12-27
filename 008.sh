base64 -d > $T/u.sh <<'ZZ'
IyEvdXNyL2Jpbi9lbnYgYmFzaAojIHUuc2ggOiBpbnRlcmZheiByZXN1bWlkYQp0ZWwgdWkgfCBn
cmVwIC12ICJBYnJpciBtZW7Dulx8XiAgKlswLTldKiBcW1x8Tm90aWZpY2FjaW9uZXMgXFs5NDki
IHwgYXdrICd7bD0kMDsgc3ViKC8gXFtbMC05LC1dKiBbMC05eF0qXF0kLywiIixsKTsgaWYobCE9
cCkgcHJpbnQgJDA7IHA9bH0nIHwgc2VkICdzLyBcW1woWzAtOS1dKlwpLFwoWzAtOS1dKlwpIFsw
LTl4XSpcXSQvIEBcMSxcMi8nIHwgaGVhZCAtJHsxOi00MH0K
ZZ
chmod +x $T/u.sh; $T/e2.sh admin@lab.example Laboratorio-2026; tel foto r0; $T/u.sh 60
tel xy 74 206; sleep 2; tel foto r1; $T/u.sh 50; tel tap Tiendas; sleep 5; tel foto t0; $T/u.sh 30
tel tap "Demo · Bodega La Esquina, Abierta"; sleep 4; tel foto t1; $T/u.sh 45
tel tap "Cerrar definitivamente"; sleep 2; tel foto t2; $T/u.sh 20; 
hoja h.jpg r0.jpg r1.jpg t1.jpg t2.jpg
