"""Analyseer één opgehaalde pagina op blokkade en gestructureerde data.

Gebruik (alleen op de GitHub-runner): python3 -I analyze.py <html-bestand> <http-status>
Uitvoer: één regel met tab-gescheiden velden:
  blokkade  titel  jsonld_blokken  jsonld_types  jsonld_availability  microdata_product  microdata_availability
Er wordt geen HTML bewaard of uitgevoerd; alleen deze kenmerken.
"""
import json
import re
import sys

BLOCK_MARKERS = [
    ("cloudflare", r"Just a moment\.\.\.|cf-chl-|challenge-platform|cf_chl_opt"),
    ("datadome", r"captcha-delivery\.com|geo\.captcha-delivery|datadome"),
    ("akamai", r"Access Denied</|bm-verify|_abck|akamai-bot"),
    ("perimeterx", r"px-captcha|_pxAppId|perimeterx"),
    ("incapsula", r"_Incapsula_Resource|incap_ses"),
    ("captcha", r"g-recaptcha|hcaptcha\.com|captcha-container|Making sure you(&#39;|')re not a bot"),
]


def walk(node, types, avail):
    if isinstance(node, dict):
        t = node.get("@type")
        for tt in t if isinstance(t, list) else [t]:
            if isinstance(tt, str):
                types.add(tt)
        a = node.get("availability")
        if isinstance(a, str):
            avail[a.rsplit("/", 1)[-1]] = avail.get(a.rsplit("/", 1)[-1], 0) + 1
        for v in node.values():
            walk(v, types, avail)
    elif isinstance(node, list):
        for v in node:
            walk(v, types, avail)


def main(path):
    with open(path, "rb") as fh:
        html = fh.read().decode("utf-8", errors="replace")

    status = int(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2].isdigit() else 0
    marker = next((n for n, p in BLOCK_MARKERS if re.search(p, html, re.I)), "")
    # Een blokkade is een foutstatus (401/403/429/503), of een kleine pagina met een
    # challenge-marker. Grote gewone pagina's noemen soms ook "akamai" of "recaptcha"
    # (CDN-scripts, formulieren); die tellen niet als blokkade.
    if status in (401, 403, 429, 503):
        block = "ja (" + str(status) + (", " + marker if marker else "") + ")"
    elif marker and len(html) < 100_000:
        block = "ja (" + marker + ")"
    else:
        block = "nee"

    m = re.search(r"<title[^>]*>(.*?)</title>", html, re.I | re.S)
    title = re.sub(r"\s+", " ", m.group(1)).strip()[:80] if m else "-"

    blocks = re.findall(
        r"<script[^>]*type=[\"']application/ld\+json[\"'][^>]*>(.*?)</script>", html, re.I | re.S
    )
    types, avail, bad = set(), {}, 0
    for b in blocks:
        try:
            walk(json.loads(b.strip()), types, avail)
        except Exception:
            bad += 1
    product_types = sorted(t for t in types if t in ("Product", "ProductGroup", "Offer", "AggregateOffer"))
    ld_types = ",".join(product_types) or "-"
    ld_avail = ",".join(f"{k}x{v}" for k, v in sorted(avail.items())) or "-"
    if bad:
        ld_types += f" ({bad} niet te parsen)"

    md_product = "ja" if re.search(r"itemtype=[\"']https?://schema\.org/Product[\"']", html, re.I) else "nee"
    md_avail = len(re.findall(r"itemprop=[\"']availability[\"']", html, re.I))

    print("\t".join([block, title.replace("\t", " "), str(len(blocks)), ld_types, ld_avail, md_product, str(md_avail)]))


if __name__ == "__main__":
    main(sys.argv[1])
