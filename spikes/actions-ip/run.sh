#!/usr/bin/env bash
# Spike (issue #24): worden onze bronnen geblokkeerd vanaf een GitHub Actions-runner?
# Per bron: robots.txt + één productpagina. Alleen curl, één vaste generieke user agent,
# geen cookies, geen headless browser, geen proxy. Pauze tussen verzoeken; Crawl-delay
# uit robots.txt (groep "*") wordt gerespecteerd. Er wordt geen HTML bewaard.
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
UA="Mozilla/5.0 (compatible; shoe-availability-research/0.1)"
PAUSE=5
WORK="$(mktemp -d)"
OUT="${OUT:-$DIR/results.tsv}"

printf 'naam\tsoort\tland\tverzoek\tstatus\tbytes\tseconden\tcrawl_delay\tblokkade\ttitel\tjsonld_blokken\tjsonld_types\tjsonld_availability\tmicrodata_product\tmicrodata_availability\teind_url\n' > "$OUT"

fetch() { # url bestand -> "status bytes seconden eind_url"
  curl -sS -A "$UA" -L --max-redirs 5 --compressed --max-time 30 \
    -H 'Accept: text/html,application/xhtml+xml' -H 'Accept-Language: nl-NL,nl;q=0.9,en;q=0.8' \
    -o "$2" -w '%{http_code}\t%{size_download}\t%{time_total}\t%{url_effective}' "$1" 2>/dev/null \
    || true  # bij een time-out schrijft curl zelf status 000
}

crawl_delay() { # robots-bestand -> Crawl-delay uit de groep "User-agent: *" (of leeg)
  tr -d "\r" < "$1" | awk '{ l=tolower($0); sub(/#.*/,"",l) }
    l ~ /^[ \t]*user-agent[ \t]*:/ { v=l; sub(/^[^:]*:[ \t]*/,"",v); gsub(/[ \t]/,"",v);
      if (!prev) star=0; if (v=="*") star=1; prev=1; next }
    l ~ /^[ \t]*$/ { next }
    { prev=0 }
    star && l ~ /^[ \t]*crawl-delay[ \t]*:/ { v=l; sub(/^[^:]*:/,"",v); gsub(/[^0-9.]/,"",v); print v; exit }'
}

ok=0; total=0
while IFS=$'\t' read -r name kind country url; do
  [[ -z "$name" || "$name" == \#* ]] && continue
  origin="$(printf '%s' "$url" | sed -E 's#^(https?://[^/]+).*#\1#')"

  # 1. robots.txt
  r="$(fetch "$origin/robots.txt" "$WORK/robots.txt")"; total=$((total+1))
  IFS=$'\t' read -r st by se eu <<<"$r"
  cd_val=""
  [[ "$st" == 200 ]] && cd_val="$(crawl_delay "$WORK/robots.txt" || true)"
  [[ "$st" != 000 ]] && ok=$((ok+1))
  a="$(python3 -I "$DIR/analyze.py" "$WORK/robots.txt" "$st" 2>/dev/null || printf 'fout\t-\t0\t-\t-\tnee\t0')"
  printf '%s\t%s\t%s\trobots.txt\t%s\t%s\t%s\t%s\t%s\t-\t-\t-\t-\t-\t-\t%s\n' \
    "$name" "$kind" "$country" "$st" "$by" "$se" "${cd_val:--}" "$(cut -f1 <<<"$a")" "$eu" >> "$OUT"

  wait_s=$PAUSE
  if [[ -n "$cd_val" ]]; then wait_s=$(awk -v a="$cd_val" -v b="$PAUSE" 'BEGIN{print (a>b)?int(a+0.999):b}'); fi
  sleep "$wait_s"

  # 2. productpagina
  r="$(fetch "$url" "$WORK/page.html")"; total=$((total+1))
  IFS=$'\t' read -r st by se eu <<<"$r"
  [[ "$st" != 000 ]] && ok=$((ok+1))
  a="$(python3 -I "$DIR/analyze.py" "$WORK/page.html" "$st" 2>/dev/null || printf 'fout\t-\t0\t-\t-\tnee\t0')"
  printf '%s\t%s\t%s\tproduct\t%s\t%s\t%s\t%s\t%s\t%s\n' "$name" "$kind" "$country" "$st" "$by" "$se" "${cd_val:--}" "$a" "$eu" >> "$OUT"
  rm -f "$WORK/page.html" "$WORK/robots.txt"

  sleep "$wait_s"
done < "$DIR/targets.tsv"

rm -rf "$WORK"
echo "Verzoeken: $total, met antwoord: $ok"
# Faal alleen als er geen enkel antwoord kwam (netwerkprobleem op de runner).
# Blokkades zijn een uitkomst van de spike, geen fout.
[[ "$ok" -gt 0 ]]
