#!/usr/bin/env bash
# Agar repository ke root mein koi .zip upload hui ho (jaise NetBill-GitHub-Project.zip),
# to ye usay khol kar project ki files badal deta hai, zip delete kar deta hai aur commit kar deta hai.
# .github/ aur signing/ ko kabhi nahi chhoota (key safe rehti hai).
set -euo pipefail
shopt -s nullglob
zips=(*.zip)
if [ ${#zips[@]} -eq 0 ]; then
  echo "Koi update zip nahi mili - jo files repository mein hain unhi se build hoga."
  exit 0
fi

for z in "${zips[@]}"; do
  echo "Update laga raha hoon: $z"
  tmp=$(mktemp -d)
  unzip -q -o "$z" -d "$tmp"
  rm -rf "$tmp/__MACOSX"
  src="$tmp"
  mapfile -t items < <(ls -A "$tmp")
  if [ "${#items[@]}" -eq 1 ] && [ -d "$tmp/${items[0]}" ]; then
    src="$tmp/${items[0]}"          # zip ke andar ek hi folder ho to uske andar ki files lo
  fi
  if [ ! -f "$src/www/index.html" ]; then
    echo "ERROR: is zip mein www/index.html nahi mili. Sahi NetBill zip upload karo."
    exit 1
  fi
  rm -rf "$src/.git" "$src/.github" "$src/signing" "$src/android" "$src/node_modules"
  find "$src" -maxdepth 1 -name '*.zip' -delete
  cp -a "$src"/. ./
  git rm -q -f -- "$z"
  rm -rf "$tmp"
done

git config user.name "NetBill Bot"
git config user.email "actions@users.noreply.github.com"
git add -A
git commit -q -m "Update applied from uploaded zip (build ${GITHUB_RUN_NUMBER:-0})"
git push origin "HEAD:${GITHUB_REF_NAME:-main}"
echo "Update lag gaya aur zip repository se hata di gayi."
