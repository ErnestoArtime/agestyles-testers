#!/usr/bin/env bash
# entra.sh <tienda>: inicia sesión en Negocio con la cuenta ficticia de esa tienda
P=$(grep "demo-$1@" "$T/cuentas.txt" | grep -oE '"password":"[^"]+' | cut -d'"' -f4)
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null
tel abre negocio; tel campo 0 "agestylesdevelop+demo-$1@gmail.com"; tel campo 1 "$P"; tel tap Continuar; sleep 7
