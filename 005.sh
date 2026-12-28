tel tap "Show roots"; sleep 2; tel tap Downloads; sleep 3; tel ui | tail -8; tel tap "catalogo.csv"; sleep 4; tel ui | grep -i "archivo\|GORRA"; tel tap "Validar y previsualizar"; sleep 5; tel baja 2; tel foto a; tel ui | tail -8
curl -s https://example.com >/dev/null; python3 - <<'E'
import zipfile
z=zipfile.ZipFile('/tmp/cat.xlsx','w',zipfile.ZIP_DEFLATED)
z.writestr('xl/worksheets/sheet1.xml','<worksheet><sheetData>'+''.join('<row r="%d">'%(i+1)+''.join('<c r="%s%d" t="inlineStr"><is><t>%s</t></is></c>'%(c,i+1,v) for c,v in zip('ABCD',r))+'</row>' for i,r in enumerate([['sku','titulo','descripcion','variante'],['GORRA-2','Gorra roja','De lana','Única']]))+'</sheetData></worksheet>')
z.close()
E
adb push /tmp/cat.xlsx /sdcard/Download/catalogo.xlsx >/dev/null; tel sube 5; tel tap "Elegir archivo"; sleep 4; tel tap "catalogo.xlsx" || { tel tap "Show roots"; sleep 2; tel tap Downloads; sleep 3; tel tap "catalogo.xlsx"; }; sleep 4; tel foto b; tel ui | grep -i "archivo\|GORRA\|Excel"
hoja h.jpg a.jpg b.jpg; tel fallos
