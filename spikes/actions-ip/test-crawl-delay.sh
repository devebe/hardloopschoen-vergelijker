#!/usr/bin/env bash
# Lokale controle van de Crawl-delay-parser (zonder netwerk, zonder python).
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
T="$(mktemp -d)"
awk '/^crawl_delay\(\)/,/^}/' "$DIR/run.sh" > "$T/fn.sh"
. "$T/fn.sh"
printf 'User-agent: GPTBot\nCrawl-delay: 30\n\nUser-agent: Bingbot\nUser-agent: *\nDisallow: /*.html\nCrawl-delay: 20\n' > "$T/a"
printf 'User-agent: *\nDisallow: /x\n' > "$T/b"
printf 'User-agent: *\r\nCrawl-delay: 5\r\n' > "$T/c"
[[ "$(crawl_delay "$T/a")" == 20 ]] && [[ -z "$(crawl_delay "$T/b")" ]] && [[ "$(crawl_delay "$T/c")" == 5 ]] && echo "crawl_delay: ok"
rm -rf "$T"
