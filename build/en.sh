#!/bin/sh
# English site: the English page at the root, shared assets, no French CV.
set -e
rm -rf dist && mkdir dist
cp -R style.css icons images ARROUJI.pdf dist/
[ -f cv_ARROUJI_EN.pdf ] && cp cv_ARROUJI_EN.pdf dist/
sed 's#\.\./##g' en/index.html > dist/index.html
