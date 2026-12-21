#!/bin/sh
# Check the minified output supplied by check.sh.
set -eu
root=${1:?Pass a Hugo output directory}
fail() { echo "FAIL: $*" >&2; exit 1; }
guide="$root/door-guide/index.html"
[ "$(grep -o '<img ' "$guide" | wc -l)" -ge 6 ] || fail "missing comparison photos"
for path in index.html barn-doors/index.html quote/index.html; do
  grep -Eq 'href="?/door-guide/' "$root/$path" || fail "guide missing on $path"
done
grep -q '"@type":"Service"' "$root/barn-doors/index.html" || fail "missing door service metadata"
grep -q '/doorway-worksheet/' "$guide" || fail "missing worksheet"
grep -q '/door-guide/' "$root/sitemap.xml" || fail "guide absent from sitemap"
