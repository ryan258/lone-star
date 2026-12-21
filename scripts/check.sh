#!/bin/sh
# Build the site and assert what matters for launch. Usage: sh scripts/check.sh
set -eu
cd "$(dirname "$0")/.."
fail() { echo "FAIL: $*"; exit 1; }
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT

# 1. Default build (no form endpoint): no dead form, warning, Messenger fallback.
log=$(HUGO_PARAMS_FORMACTION= hugo --minify --logLevel warn -d "$out/a" 2>&1) || { echo "$log"; fail "build"; }
f="$out/a/index.html"
echo "$log" | grep -qi 'formAction' || fail "no warning when formAction is empty"
grep -q '<form' "$f" && fail "form rendered without formAction"
grep -q 'm.me/LSRUSTICDESIGNS' "$f" || fail "no Messenger link"
grep -q 'application/ld+json' "$f" || fail "no LocalBusiness JSON-LD"
grep -q 'og:title' "$f" || fail "no Open Graph tags"
[ -f "$out/a/sitemap.xml" ] || fail "no sitemap"
[ -f "$out/a/robots.txt" ] || fail "no robots.txt"
grep -q '^Sitemap: ' "$out/a/robots.txt" || fail "robots.txt missing Sitemap"
grep -Eq 'og:url|rel="?canonical' "$out/a/404.html" && fail "404.html has canonical or og:url"
grep -Eq 'href="?/work/"?[^>]*aria-current="?true' "$out/a/work/split-x/index.html" || fail "nested /work/ page missing aria-current on Work nav"
[ "$(grep -o 'fetchpriority=' "$f" | wc -l | tr -d ' ')" = 1 ] || fail "home should have exactly one eager image"
grep -Eq 'href="?/css/worksheet\.min\.[a-f0-9]+\.css"?[^>]*integrity=' "$out/a/doorway-worksheet/index.html" || fail "worksheet CSS not fingerprinted"
if ! grep -Eq '^phone *= *"[^"]+"' hugo.toml; then
  grep -Eq 'href="?(tel|sms):("|>| )' "$f" && fail "empty tel/sms link"
fi
if [ -f assets/img/hero.webp ]; then grep -q 'og:image' "$f" || fail "no og:image"; fi

# 2. Every image has alt text and nothing ships wider than 1600px.
html=$(find "$out/a" -name '*.html')
grep -oh '<img[^>]*>' $html | grep -vE ' alt(=|[ >])' && fail "img without alt"
find "$out/a" \( -name '*.webp' -o -name '*.jpg' -o -name '*.png' \) | while IFS= read -r i; do
  w=$(sips -g pixelWidth "$i" | awk '/pixelWidth/{print $2}')
  [ "$w" -le 1600 ] || fail "$i is ${w}px wide"
done || exit 1

# 2b. Every indexable page: one h1, title, description, canonical; titles unique.
titles=""
for f in $(find "$out/a" -name index.html ! -path '*/thanks/*'); do
  p=${f#"$out/a"}
  [ "$(grep -o '<h1' "$f" | wc -l | tr -d ' ')" = 1 ] || fail "$p: needs exactly one h1"
  grep -Eq 'name="?description' "$f" || fail "$p: no meta description"
  grep -Eq 'rel="?canonical' "$f" || fail "$p: no canonical"
  titles="$titles$(grep -o '<title>[^<]*' "$f")
"
done
d=$(printf '%s' "$titles" | sort | uniq -d); [ -z "$d" ] || fail "duplicate titles: $d"
for p in quote thanks; do [ -f "$out/a/$p/index.html" ] || fail "no /$p/ page"; done
[ -f "$out/a/404.html" ] || fail "no 404 page"
for p in barn-doors signs pet-silhouettes crosses measure about; do [ -f "$out/a/$p/index.html" ] || fail "no /$p/ page"; done
for p in barn-doors signs pet-silhouettes crosses; do grep -Eq "href=\"?/$p/" "$out/a/index.html" || fail "home doesn't link to /$p/"; done
grep -q noindex "$out/a/thanks/index.html" || fail "/thanks/ is not noindex"
grep -q '/thanks/' "$out/a/sitemap.xml" && fail "/thanks/ is in the sitemap"
grep -Eq '<details' "$out/a/index.html" || fail "no mobile nav menu"
for l in $(grep -ohE 'href="?/[^" >#]*' $html | sed -E 's/href="?//' | sort -u); do
  case "$l" in *.*) t="$out/a$l" ;; *) t="$out/a${l%/}/index.html" ;; esac
  [ -f "$t" ] || fail "dead internal link $l"
done
grep -rEq 'class="?jeff-todo' "$out/a" && fail "Jeff placeholder markup in production build"
echo "$(echo "$log" | grep -c 'Jeff placeholder' || true) Jeff placeholders open"

sh scripts/check-guide.sh "$out/a"
[ -f "$out/a/work/index.html" ] || fail "no portfolio"
for project in "$out/a"/work/*/index.html; do
  grep -q '<img ' "$project" || fail "no photo in $project"
done

# 3. With a form endpoint and phone: real form, required name + phone, tel/sms links.
HUGO_PARAMS_FORMACTION=https://formspree.io/f/test HUGO_PARAMS_PHONE="479-555-0100" hugo --minify --quiet -d "$out/b" || fail "build with formAction"
f="$out/b/index.html"
grep -Eq 'action="?https://formspree.io/f/test' "$f" || fail "form action not set"
grep -Eq '<input[^>]*name="?name"?[^>]*required' "$f" || fail "name not required"
grep -Eq '<input[^>]*name="?phone"?[^>]*required' "$f" || fail "phone not required"
grep -q '<form' "$out/b/barn-doors/index.html" || fail "/barn-doors/ has no quote form"
grep -q 'href=tel:4795550100\|href="tel:4795550100"' "$f" || fail "tel link missing when phone is set"
grep -q 'href=sms:4795550100\|href="sms:4795550100"' "$f" || fail "sms link missing when phone is set"

# 4. Real photo drops: Finder junk and a sideways phone photo (EXIF orientation 6) must still work.
src="$out/src"; mkdir "$src"; cp -R hugo.toml layouts assets static content "$src"/
touch "$src/content/work/pine/.DS_Store"; echo x > "$src/content/work/pine/notes.txt"
cp scripts/fixtures/sideways-120x60-exif6.jpg "$src/content/work/pine/zz-sideways.jpg"
(cd "$src" && hugo --quiet -d "$out/c") || fail "stray file in gallery breaks the build"
r=$(ls "$out"/c/work/pine/zz-sideways_*.webp | head -1)
[ "$(sips -g pixelHeight "$r" | awk '/pixelHeight/{print $2}')" -gt 60 ] || fail "EXIF orientation ignored (photo comes out sideways)"

# 5. Subpath staging build: noindex, Disallow robots, prose and nav links keep the prefix.
HUGO_PARAMS_STAGING=true hugo --minify --quiet --baseURL https://ryan258.github.io/lone-star/ -d "$out/d" || fail "staging subpath build"
grep -q 'Disallow: /' "$out/d/robots.txt" || fail "staging robots.txt should disallow indexing"
grep -q 'Sitemap:' "$out/d/robots.txt" && fail "staging robots.txt should omit Sitemap"
grep -Eq 'name="?robots"?[^>]*noindex' "$out/d/index.html" || fail "staging home missing noindex"
grep -Eq 'href="?/lone-star/door-guide/' "$out/d/barn-doors/index.html" || fail "staging prose link lost subpath prefix"
grep -Eq 'href="?/lone-star/"?' "$out/d/thanks/index.html" || fail "staging home prose link lost subpath prefix"
grep -q '"@type":"Service"' "$out/d/barn-doors/index.html" || fail "staging barn-doors missing Service JSON-LD"
if grep -ohE 'href="?/[^ >"]*' $(find "$out/d" -name '*.html') | grep -vE '^href="?/lone-star/' | head -1 | grep -q .; then
  fail "unprefixed root-relative link in staging build"
fi

grep -q 'example\.com' hugo.toml && echo "WARN: baseURL is a placeholder; set the real domain before deploy (og:image, sitemap)."
echo "OK"
