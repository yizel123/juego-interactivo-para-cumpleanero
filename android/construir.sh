#!/bin/bash
# Crea android/build/muerte-a-las-once.apk
# En Ubuntu: apt install aapt apksigner zipalign dalvik-exchange libandroid-23-java default-jdk python3
# LLAVE: ruta del almacén de firma (se crea si no existe). Guárdala: sin ella no se puede actualizar la app instalada.
set -euo pipefail
cd "$(dirname "$0")"
: "${LLAVE:=$HOME/muerte-a-las-once.keystore}"; : "${CLAVE:?Define CLAVE con la contraseña de la llave}"; export CLAVE
SDK=/usr/lib/android-sdk/platforms/android-23/android.jar
rm -rf build; mkdir -p build/{assets,gen,clases}
python3 - <<'P'
import base64,re
s=open('../muerte-a-las-once/index.html',encoding='utf-8').read()
f=''.join("@font-face{font-family:'%s';src:url(data:font/woff2;base64,%s) format('woff2')}"%(n,base64.b64encode(open('fuentes/'+a,'rb').read()).decode()) for n,a in(('Jersey 10','jersey-10.woff2'),('VT323','vt323.woff2')))
s,n=re.subn(r'<link rel="stylesheet" href="https://fonts\.googleapis[^>]*>',lambda m:'<style>'+f+'</style>',s); assert n==1
s=re.sub(r'<link rel="(?:apple-touch-icon|icon|manifest)"[^>]*>','',s)
open('build/assets/index.html','w',encoding='utf-8').write(s)
P
aapt package -f -m -J build/gen -M AndroidManifest.xml -S res -A build/assets -I "$SDK" -F build/base.apk
javac -nowarn --release 8 -cp "$SDK" -d build/clases $(find src build/gen -name '*.java')
dalvik-exchange --dex --min-sdk-version=23 --output=build/classes.dex build/clases
(cd build && aapt add base.apk classes.dex >/dev/null)
zipalign -f 4 build/base.apk build/alineado.apk
[ -f "$LLAVE" ] || keytool -genkeypair -keystore "$LLAVE" -storetype PKCS12 -storepass:env CLAVE -alias juego -keyalg RSA -keysize 2048 -validity 10950 -dname "CN=Muerte a las once"
apksigner sign --ks "$LLAVE" --ks-key-alias juego --ks-pass env:CLAVE --min-sdk-version 23 --out build/muerte-a-las-once.apk build/alineado.apk
apksigner verify --verbose --min-sdk-version 23 build/muerte-a-las-once.apk | head -5
