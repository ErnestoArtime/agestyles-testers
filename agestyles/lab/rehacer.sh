#!/usr/bin/env bash
# En el laboratorio: aplica un parche a src y cambia solo el JavaScript de la APK. rehacer.sh buyer|business parche
set -euo pipefail
app=$1; L=http://10.0.2.2:8787; cd "$LAB/src"; [ -s "$2" ] && git apply "$2"
export CI=1 NODE_ENV=production EXPO_NO_DOTENV=1 EXPO_NO_TELEMETRY=1
export EXPO_PUBLIC_MEDUSA_PUBLISHABLE_API_KEY=pk_1ab0000000000000000000000000000000000000000000000000000000000001
export EXPO_PUBLIC_BUYER_MEDUSA_URL=$L EXPO_PUBLIC_ADMIN_MEDUSA_URL=$L/admin-app EXPO_PUBLIC_MEDUSA_URL=$L
[ "$app" = buyer ] || export EXPO_PUBLIC_MEDUSA_URL=$L/negocio
cd "apps/$app-app"; W=$(mktemp -d); mkdir -p "$W/res" "$W/assets"
node node_modules/expo/bin/cli export:embed --platform android --dev false --entry-file "$(node -p "require.resolve('expo-router/entry')")" --bundle-output "$W/assets/index.android.bundle" --assets-dest "$W/res" > "$W/log" 2>&1 || { tail -30 "$W/log"; exit 1; }
cp "$LAB/$app.apk" "$W/a.apk"; cd "$W"; zip -q -0 a.apk assets/index.android.bundle; zip -q -d a.apk 'META-INF/*.SF' 'META-INF/*.RSA' 'META-INF/*.MF' >/dev/null || true
BT=$(ls -d "$ANDROID_HOME"/build-tools/3[4-6]* | tail -1); "$BT/zipalign" -P 16 -f 4 a.apk b.apk
[ -f "$T/k.jks" ] || keytool -genkeypair -keystore "$T/k.jks" -storepass android -keypass android -alias lab -keyalg RSA -keysize 2048 -validity 9 -dname CN=Lab 2>/dev/null
"$BT/apksigner" sign --ks "$T/k.jks" --ks-pass pass:android b.apk
p=com.eavlabs.agestyles.${app}lab; adb install -r b.apk 2>&1 | tail -1 | grep Success || { adb uninstall $p; adb install b.apk; }
