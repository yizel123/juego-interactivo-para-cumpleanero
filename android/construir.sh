#!/bin/bash
# Uso: android/construir.sh [muerte-a-las-once | no-sueltes-la-luz | rumbo-al-mictlan]. Crea android/build/<juego>/<juego>.apk
# En Ubuntu: apt install aapt apksigner zipalign dalvik-exchange libandroid-23-java default-jdk python3
# LLAVE: ruta del almacén de firma (se crea si no existe). Guárdala: sin ella no se puede actualizar la app instalada.
set -euo pipefail
cd "$(dirname "$0")"
: "${LLAVE:=$HOME/muerte-a-las-once.keystore}"; : "${CLAVE:?Define CLAVE con la contraseña de la llave}"; export CLAVE
SDK=/usr/lib/android-sdk/platforms/android-23/android.jar
JUEGO=${1:-muerte-a-las-once}; export JUEGO
VER=
case $JUEGO in muerte-a-las-once) PAQ=muertealasonce; VER=4.0;; no-sueltes-la-luz) PAQ=nosuelteslaluz;; rumbo-al-mictlan) PAQ=abajonohaynadie;; *) echo "No conozco el juego $JUEGO"; exit 1;; esac
B=build/$JUEGO; rm -rf "$B"; mkdir -p "$B"/{assets,gen,clases,src}
sed "s/muertealasonce/$PAQ/;${VER:+s/versionName=\"[^\"]*\"/versionName=\"$VER\"/}" AndroidManifest.xml > "$B/AndroidManifest.xml"
sed "s/muertealasonce/$PAQ/" src/mx/pixel/muertealasonce/MainActivity.java > "$B/src/MainActivity.java"
python3 - <<'P'
import base64,os,re
j=os.environ['JUEGO']
s=open('../'+j+'/index.html',encoding='utf-8').read()
f=''.join("@font-face{font-family:'%s';src:url(data:font/woff2;base64,%s) format('woff2')}"%(n,base64.b64encode(open('fuentes/'+a,'rb').read()).decode()) for n,a in(('Jersey 10','jersey-10.woff2'),('VT323','vt323.woff2')))
s,n=re.subn(r'<link rel="stylesheet" href="https://fonts\.googleapis[^>]*>',lambda m:'<style>'+f+'</style>',s); assert n==1
s=re.sub(r'<link rel="(?:apple-touch-icon|icon|manifest)"[^>]*>','',s)
open('build/'+j+'/assets/index.html','w',encoding='utf-8').write(s)
import shutil
if os.path.exists('../'+j+'/sonidos.js'): shutil.copy('../'+j+'/sonidos.js','build/'+j+'/assets/')
P
aapt package -f -m -J $B/gen -M $B/AndroidManifest.xml -S $JUEGO/res -A $B/assets -I "$SDK" -F $B/base.apk
javac -nowarn --release 8 -cp "$SDK" -d $B/clases $(find $B/src $B/gen -name '*.java')
dalvik-exchange --dex --min-sdk-version=23 --output=$B/classes.dex $B/clases
(cd $B && aapt add base.apk classes.dex >/dev/null)
zipalign -f 4 $B/base.apk $B/alineado.apk
[ -f "$LLAVE" ] || keytool -genkeypair -keystore "$LLAVE" -storetype PKCS12 -storepass:env CLAVE -alias juego -keyalg RSA -keysize 2048 -validity 10950 -dname "CN=Juegos de pixeles"
apksigner sign --ks "$LLAVE" --ks-key-alias juego --ks-pass env:CLAVE --min-sdk-version 23 --out $B/$JUEGO.apk $B/alineado.apk
apksigner verify --verbose --min-sdk-version 23 $B/$JUEGO.apk | head -5
