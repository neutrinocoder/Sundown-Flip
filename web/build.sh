#!/bin/sh
# Builds the upload folder dist/ from src/.
# The fonts are embedded inside index.html, so the game is one self-contained file.
# (To bring online races back, also bundle src/fb.js to dist/firebase.js with esbuild and copy src/firebase-config.js.)
set -e
cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist
python3 - <<'PY'
import base64
s=open('src/game.html').read()
fonts={'fonts/bungee.woff2':'node_modules/@fontsource/bungee/files/bungee-latin-400-normal.woff2',
       'fonts/rubik-400.woff2':'node_modules/@fontsource/rubik/files/rubik-latin-400-normal.woff2',
       'fonts/rubik-600.woff2':'node_modules/@fontsource/rubik/files/rubik-latin-600-normal.woff2'}
for ref,path in fonts.items():
    a='url('+ref+')'
    assert s.count(a)==1,ref
    s=s.replace(a,'url(data:font/woff2;base64,'+base64.b64encode(open(path,'rb').read()).decode()+')')
assert 'fonts/' not in s
open('dist/index.html','w').write(s)
PY
