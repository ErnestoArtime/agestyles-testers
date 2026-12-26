#!/usr/bin/env bash
# APK de Tienda para el emulador (x86_64). Solo conoce el filtro de solo lectura (guard.mjs).
# Se ejecuta en src/apps/buyer-app del código de AgeStyles.
set -euo pipefail
export CI=1 NODE_ENV=production EXPO_NO_DOTENV=1 EXPO_NO_TELEMETRY=1
export EXPO_PUBLIC_MEDUSA_URL=http://10.0.2.2:8787
# Clave publicable: es pública por diseño y viaja en la web de Tienda.
tienda=https://tienda.eav-labs.com
entrada=$(curl -fsS --retry 3 "$tienda/" | grep -oE '/_expo/static/js/web/entry-[a-f0-9]+\.js' | sed -n 1p)
EXPO_PUBLIC_MEDUSA_PUBLISHABLE_API_KEY=$(curl -fsS --compressed --retry 3 "$tienda$entrada" | grep -oE 'pk_[a-z0-9]{28,}' | sort -u | sed -n 1p)
export EXPO_PUBLIC_MEDUSA_PUBLISHABLE_API_KEY
[[ "$EXPO_PUBLIC_MEDUSA_PUBLISHABLE_API_KEY" == pk_* ]]
npm install -g --silent pnpm@10.34.9
(cd ../.. && pnpm install --frozen-lockfile --prod=false --filter @agestyles/buyer-app... --filter monorepo-agestyles)
node --require ../../tools/scripts/qa-expo54-tar8.cjs ./node_modules/expo/bin/cli prebuild --platform android --no-install
manifest=android/app/src/main/AndroidManifest.xml
sed -i 's/<application /<application android:usesCleartextTraffic="true" /' "$manifest"
[ "$(grep -c 'usesCleartextTraffic="true"' "$manifest")" = 1 ]
(cd android && bash gradlew :app:assembleRelease -PreactNativeArchitectures=x86_64 --max-workers=3 -Dorg.gradle.jvmargs="-Xmx4096m -XX:MaxMetaspaceSize=1g" -x lintVitalRelease)
apk=android/app/build/outputs/apk/release/app-release.apk
unzip -p "$apk" assets/index.android.bundle > /tmp/bundle
grep -aq 'http://10.0.2.2:8787' /tmp/bundle
if grep -aq 'agestyles-api.eav-labs.com' /tmp/bundle; then echo "La APK conoce la API real: se detiene"; exit 1; fi
