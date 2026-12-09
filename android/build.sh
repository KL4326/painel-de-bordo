#!/usr/bin/env bash
# Gera o app Android (PainelDeBordo.apk) a partir do index.html da raiz.
# Requisitos (Debian/Ubuntu): apt install android-sdk-platform-23 aapt apksigner zipalign dalvik-exchange default-jdk
# Uso: KS_PASS=senha ./build.sh      (a chave painel.jks precisa estar nesta pasta; ela NÃO vai pro GitHub)
set -euo pipefail
cd "$(dirname "$0")"
KS="${KEYSTORE:-painel.jks}"
PASS="${KS_PASS:?Defina KS_PASS com a senha da chave}"
AJ="${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}"
[ -f "$KS" ] || { echo "Chave $KS não encontrada. Sem ela, o app não atualiza por cima da versão instalada."; exit 1; }

rm -rf build && mkdir -p build/classes build/assets/fonts
cp ../index.html build/assets/
cp ../fonts/*.woff2 build/assets/fonts/

javac --release 8 -nowarn -cp "$AJ" -d build/classes src/java/br/painel/bordo/*.java
dalvik-exchange --dex --output=build/classes.dex build/classes
aapt package -f -0 arsc -M src/AndroidManifest.xml -S src/res -A build/assets -I "$AJ" -F build/unaligned.apk
(cd build && aapt add unaligned.apk classes.dex >/dev/null)
zipalign -f -p 4 build/unaligned.apk build/aligned.apk
apksigner sign --ks "$KS" --ks-pass "pass:$PASS" --key-pass "pass:$PASS" --out build/PainelDeBordo.apk build/aligned.apk
apksigner verify build/PainelDeBordo.apk
echo "Pronto: android/build/PainelDeBordo.apk"
