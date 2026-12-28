tel cierra tienda; adb shell am force-stop com.eavlabs.agestyles.buyerlab; curl -s "http://127.0.0.1:8787/_lab?ms=2500" >/dev/null; tel abre tienda; sleep 3; tel foto a; sleep 3; tel foto b; curl -s "http://127.0.0.1:8787/_lab?ms=0" >/dev/null; sleep 6; tel foto c; tel ui | head -30
curl -s "http://127.0.0.1:8787/_lab?ms=3000" >/dev/null; tel tap "Moda"; sleep 1; tel foto d; curl -s "http://127.0.0.1:8787/_lab?ms=0" >/dev/null; sleep 6; tel foto e
hoja h.jpg a.jpg b.jpg c.jpg d.jpg e.jpg; tel fallos
