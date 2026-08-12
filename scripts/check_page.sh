#!/usr/bin/env bash
# dog-lovers-coloring-book/scripts/check_page.sh
# Structural smoke test for index.html: fails if a required element is missing.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
check() {
  local description="$1"
  local pattern="$2"
  if grep -qF -- "$pattern" index.html; then
    echo "PASS: $description"
  else
    echo "FAIL: $description (missing: $pattern)"
    fail=1
  fi
}

check_count() {
  local description="$1"
  local pattern="$2"
  local expected="$3"
  local actual
  actual=$(grep -cF -- "$pattern" index.html)
  if [ "$actual" -eq "$expected" ]; then
    echo "PASS: $description"
  else
    echo "FAIL: $description (expected $expected occurrences of '$pattern', found $actual)"
    fail=1
  fi
}

check "hero video present" 'src="assets/hero-video.mp4"'
check "hero headline present" '<h1>Dog Lovers Coloring Book</h1>'
check "HOTMART_CHECKOUT_URL_HERE marker present for future replacement" 'HOTMART_CHECKOUT_URL_HERE'
check "gallery has all 7 samples" 'src="assets/sample-7.jpg"'
check "benefits section present" '<h2>Why You'"'"'ll Love It</h2>'
check "what's included section present" '<h2>What'"'"'s Included</h2>'
check "price section shows \$9" '<p class="price">$9</p>'
check "FAQ section present" '<h2>Frequently Asked Questions</h2>'
check "footer support email present" 'mailto:coloringaquarela@gmail.com'
check_count "two CTA buttons present, wired to #pricing placeholder" '<a class="cta-button" href="#pricing">' 2

if [ "$fail" -ne 0 ]; then
  echo "One or more structural checks FAILED."
  exit 1
fi
echo "All structural checks passed."
