D=$(dirname $(which tel))
cat > $D/pon <<'E'
#!/usr/bin/env bash
# pon N TEXTO : sustituye el contenido del campo visible N y cierra teclado
tel campo $1 ""; tel borra ${3:-30}; tel escribe "$2"; adb shell dumpsys input_method | grep -q mInputShown=true && tel atras; sleep .7
E
chmod +x $D/pon
tel ui | grep '^.F'
n=$(tel ui | grep '^.F' | grep -n 1042 | tail -1 | cut -d: -f1); echo n=$n
pon $((n-1)) 2500; tel foto a; tel ui | grep -E '^.F|vería'
pon $((n-1)) 0300;  tel ui | grep -E '^.F|vería'
tel tap "domingo: abierto"; tel foto b; tel ui | grep -E '^.F|vería|Cerrado'
hoja h.jpg a.jpg b.jpg
