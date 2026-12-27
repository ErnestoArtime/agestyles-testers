#!/usr/bin/env bash
# APK x86_64 de Tienda o Negocio que solo conoce el laboratorio (10.0.2.2:8787). Uso: apk.sh buyer|business
set -euo pipefail
app=$1; L=http://10.0.2.2:8787
export CI=1 NODE_ENV=production EXPO_NO_DOTENV=1 EXPO_NO_TELEMETRY=1
export EXPO_PUBLIC_MEDUSA_PUBLISHABLE_API_KEY=pk_1ab0000000000000000000000000000000000000000000000000000000000001
export EXPO_PUBLIC_BUYER_MEDUSA_URL=$L EXPO_PUBLIC_ADMIN_MEDUSA_URL=$L/admin-app EXPO_PUBLIC_MEDUSA_URL=$L
[ "$app" = buyer ] || export EXPO_PUBLIC_MEDUSA_URL=$L/negocio
cd "src/apps/$app-app"
node --require ../../tools/scripts/qa-expo54-tar8.cjs ./node_modules/expo/bin/cli prebuild --platform android --no-install
m=android/app/src/main/AndroidManifest.xml
sed -i 's/<application /<application android:usesCleartextTraffic="true" /' "$m"; grep -q 'usesCleartextTraffic="true"' "$m"
(cd android && bash gradlew :app:assembleRelease -PreactNativeArchitectures=x86_64 --max-workers=3 -Dorg.gradle.jvmargs="-Xmx4096m -XX:MaxMetaspaceSize=1g" -x lintVitalRelease)
apk=android/app/build/outputs/apk/release/app-release.apk
unzip -p "$apk" assets/index.android.bundle > /tmp/bundle; grep -aq "$L" /tmp/bundle
if grep -aq 'agestyles-api.eav-labs.com' /tmp/bundle; then echo "::warning::el bundle menciona la API real; el emulador la tiene bloqueada por DNS"; fi
cp "$apk" "$GITHUB_WORKSPACE/$app.apk"
