#!/bin/sh
# Copy the confirmed test build to the live apps. Run from the Warrior-dev folder:
#   ./deploy.sh /path/to/Warrior /path/to/Mini-warrior
# Each live repo keeps its own manifest.json (app name and colours). Then commit and push each live repo.
set -e
W=${1:?path to Warrior clone}; M=${2:?path to Mini-warrior clone}
sed 's|content="Warrior test"|content="Warrior"|' index.html > "$W/index.html"
cp sw.js icon-180.png icon-192.png icon-512.png "$W/"
sed 's|content="Mini test"|content="Warrior"|' mini/index.html > "$M/index.html"
cp mini/sw.js mini/icon-180.png mini/icon-192.png mini/icon-512.png "$M/"
grep -q 'test"' "$W/index.html" "$M/index.html" && { echo "test title left in a live file"; exit 1; } || true
echo "Copied. Review with git diff in each live repo, then commit and push."
