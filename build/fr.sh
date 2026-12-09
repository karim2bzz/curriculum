#!/bin/sh
# French site: everything except the English page.
set -e
rm -rf dist && mkdir dist
cp -R index.html style.css icons images ARROUJI.pdf cv_ARROUJI.pdf dist/
