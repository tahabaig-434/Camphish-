#!/bin/bash
cd "$(dirname "$0")"
fest_name="${1:-Eid ul Azha}"
fest_slug=$(echo "$fest_name" | tr '[:upper:]' '[:lower:]' | sed 's/[[:space:]]\+/-/g' | sed 's/[^a-z0-9-]//g')
fest_greeting="Happy ${fest_name} Mubarak"
link=$(grep -o 'https://[-0-9a-z]*\.trycloudflare.com' ".cloudflared.log" | tail -1)
if [[ -z "$link" ]]; then
  echo "No tunnel in .cloudflared.log — start CamPhish first or pass URL as 2nd arg"
  link="${2:-}"
fi
if [[ -z "$link" ]]; then
  echo "Usage: ./rebuild_festival.sh \"Festival Name\" [tunnel_url]"
  exit 1
fi
festival_share_link="${link}/happy-${fest_slug}"
printf '%s\n' '<?php header("Location: index.php"); exit;' > "happy-${fest_slug}.php"
sed "s|fes_greeting|${fest_greeting}|g" festivalwishes.html > index3.html
sed "s|festival_share_link|${festival_share_link}|g" index3.html > index3b.html
sed "s|fes_name|${fest_name}|g" index3b.html > index2.html
sed "s|fes_greeting|${fest_greeting}|g" template.php > index.php
rm -f index3.html index3b.html
echo "index2.html: $(wc -c < index2.html) bytes"
echo "Share: ${festival_share_link}"
echo "Greeting: ${fest_greeting}"
