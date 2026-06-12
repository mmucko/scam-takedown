#!/usr/bin/env bash
# scam-takedown passive recon
# Usage: ./recon.sh <domain> [output-dir]
# Read-only: WHOIS, DNS, IP owner, crt.sh, public HTML + JS bundle strings.
# It never authenticates, submits data, or probes beyond a public homepage.

set -uo pipefail

DOMAIN="${1:-}"
OUT="${2:-./recon-$DOMAIN}"
UA="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36"

if [ -z "$DOMAIN" ]; then
  echo "Usage: $0 <domain> [output-dir]"; exit 1
fi
DOMAIN="${DOMAIN#http://}"; DOMAIN="${DOMAIN#https://}"; DOMAIN="${DOMAIN%%/*}"
mkdir -p "$OUT"
REPORT="$OUT/recon.txt"
: > "$REPORT"
say(){ echo "$@" | tee -a "$REPORT"; }

say "=== scam-takedown recon: $DOMAIN ==="
say "generated: $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
say ""

say "=== WHOIS ==="
whois "$DOMAIN" 2>/dev/null | grep -iE \
  "domain name|creation date|updated date|registry expiry|registrar:|registrar whois|registrar url|registrar abuse|registrant name|registrant org|registrant email|registrant phone|registrant country|name server|dnssec" \
  | tee -a "$REPORT"
say ""

say "=== DNS ==="
say "A:    $(dig +short "$DOMAIN" A | tr '\n' ' ')"
say "AAAA: $(dig +short "$DOMAIN" AAAA | tr '\n' ' ')"
say "NS:   $(dig +short "$DOMAIN" NS | tr '\n' ' ')"
say "MX:   $(dig +short "$DOMAIN" MX | tr '\n' ' ')"
say "TXT:  $(dig +short "$DOMAIN" TXT | tr '\n' ' ')"
for sub in www app api admin portal login meet calendar; do
  ip=$(dig +short "$sub.$DOMAIN" A | tr '\n' ' ')
  [ -n "$ip" ] && say "sub $sub.$DOMAIN -> $ip"
done
say ""

IP=$(dig +short "$DOMAIN" A | head -1)
if [ -n "$IP" ]; then
  say "=== IP OWNER ($IP) ==="
  say "PTR: $(dig +short -x "$IP" | tr '\n' ' ')"
  whois "$IP" 2>/dev/null | grep -iE "orgname|org-name|netname|descr|country|abuse-mailbox|owner|inetnum|netrange|cidr" \
    | head -12 | tee -a "$REPORT"
  say ""
fi

say "=== CERTIFICATE HISTORY (crt.sh) ==="
curl -s --max-time 30 "https://crt.sh/?q=%25.$DOMAIN&output=json" 2>/dev/null \
  | tr ',' '\n' | grep -iE "common_name|name_value|not_before" \
  | sed 's/[\"{}]//g' | sort -u | head -40 | tee -a "$REPORT"
say ""

say "=== HTTP HEAD ==="
curl -s -I -A "$UA" --max-time 15 "https://$DOMAIN/" 2>/dev/null \
  | grep -iE "^HTTP|server:|x-powered-by:|location:|content-type:" | tee -a "$REPORT"
say ""

say "=== PAGE + JS BUNDLE STRINGS ==="
HTML=$(curl -s -A "$UA" -L --max-time 25 "https://$DOMAIN/" 2>/dev/null)
echo "$HTML" > "$OUT/index.html"
TITLE=$(echo "$HTML" | grep -oiE "<title>[^<]*</title>" | head -1)
say "title: $TITLE"
# collect script srcs (relative + absolute)
BUNDLES=$(echo "$HTML" | grep -oE 'src="[^"]+\.js"' | sed 's/src="//;s/"//' )
for b in $BUNDLES; do
  case "$b" in
    http*) URL="$b" ;;
    /*)    URL="https://$DOMAIN$b" ;;
    *)     URL="https://$DOMAIN/$b" ;;
  esac
  curl -s -A "$UA" --max-time 30 "$URL" >> "$OUT/bundle.js" 2>/dev/null
done
if [ -s "$OUT/bundle.js" ]; then
  say "bundle bytes: $(wc -c < "$OUT/bundle.js")"
  say "--- backend / endpoints ---"
  grep -oE 'https?://[a-zA-Z0-9._/-]+' "$OUT/bundle.js" | sort -u \
    | grep -viE 'w3\.org|reactjs|prosemirror|reactrouter|googleapis|gstatic|schema.org' \
    | head -30 | tee -a "$REPORT"
  say "--- emails ---"
  grep -oiE '[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}' "$OUT/bundle.js" | sort -u | head -15 | tee -a "$REPORT"
  say "--- relays (emailjs / formspree / telegram / webhook) ---"
  grep -oiE '(service_[a-z0-9]+|template_[a-z0-9]+|formspree|web3forms|getform|api\.telegram|t\.me/[a-z0-9_]+|chat_id|hooks\.slack)[a-z0-9:_./-]*' "$OUT/bundle.js" | sort -u | head -15 | tee -a "$REPORT"
  say "--- crypto / wallet ---"
  grep -oiE '(metamask|walletconnect|0x[a-fA-F0-9]{8,})[a-z0-9]*' "$OUT/bundle.js" | sort -u | head -15 | tee -a "$REPORT"
else
  say "(no JS bundle found - static or non-SPA site)"
fi
say ""
say "=== DONE. Output in $OUT ==="
say "Review recon.txt, then fill the templates and file reports (host first)."
