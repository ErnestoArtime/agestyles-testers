#!/usr/bin/env bash
# Instala la APK anterior, la abre, instala encima la nueva y la vuelve a abrir. Sin iniciar sesión.
set -uo pipefail
. agestyles/actualizar.env
mkdir -p salida; adb wait-for-device
estado() { adb shell dumpsys package "$PAQUETE" | tr -d '\r' | grep -E 'versionName|versionCode|firstInstallTime|primaryCpuAbi' | sed 's/^ *//' ; }
abrir() {
  adb logcat -c; adb shell am force-stop "$PAQUETE"
  adb shell monkey -p "$PAQUETE" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep "$2"
  adb exec-out screencap -p > "salida/$1.png"
  adb logcat -d | grep -E "FATAL EXCEPTION|Fatal signal|ANR in $PAQUETE" | head -5 > "salida/$1-fallos.txt"
  adb logcat -d | grep -E -A45 "FATAL EXCEPTION|Fatal signal|ANR in" | cut -c1-400 | head -160 > "salida/$1-traza.txt"
  echo "$1: proceso $(adb shell pidof "$PAQUETE" | tr -d '\r' || true) · fallos $(wc -l < "salida/$1-fallos.txt")"
  adb shell uiautomator dump /sdcard/u.xml >/dev/null 2>&1; adb shell cat /sdcard/u.xml | grep -oE 'text="[^"]+"' | head -12 | tr '\n' ' '; echo
}
{
  adb shell getprop ro.build.version.release; adb shell getprop ro.product.cpu.abilist
  echo "== anterior"; adb install -r anterior.apk; estado; abrir 1-anterior 60
  echo "== nueva encima"; adb install -r nueva.apk; estado; abrir 2-nueva 60; abrir 3-segundo-arranque 30
} 2>&1 | tee salida/informe.txt
