#!/bin/sh
# Copies the built game (../web/dist/index.html) into the Android app, without the CrazyGames SDK.
# Run ../web/build.sh first if you changed the game. Then open android/ in Android Studio and press Run.
set -e
cd "$(dirname "$0")"
python3 - <<'PY'
s=open('../web/dist/index.html').read()
tag='<script src="https://sdk.crazygames.com/crazygames-sdk-v3.js"></script>\n'
assert s.count(tag)==1, 'CrazyGames SDK tag not found'
s=s.replace(tag,'')
open('www/index.html','w').write(s)
open('android/app/src/main/assets/public/index.html','w').write(s)
PY
echo "Game copied into the Android app."
