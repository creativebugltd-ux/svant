# -*- coding: utf-8 -*-
"""Generates the static SEO content site in docs/ from assets/data/aartis.json.

Run after editing aartis.json to regenerate every page:
    python tools/generate_seo_pages.py

Output goes to docs/ — one page per aarti/stotra, an index, a sitemap, and
robots.txt — meant to be deployed as-is to Cloudflare Pages (or GitHub
Pages) as a static site. Update BASE_URL below once the site has a real
hosted URL (Cloudflare subdomain or custom domain) so the sitemap and
canonical links are correct.
"""
import io
import json
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA_PATH = os.path.join(ROOT, "assets", "data", "aartis.json")
DOCS_DIR = os.path.join(ROOT, "docs")

# Update this once the Cloudflare Pages project is live (shows in the
# Cloudflare dashboard after first deploy, e.g. "https://svant.pages.dev").
BASE_URL = "https://svant.creativebugltd.workers.dev"
PLAY_STORE_URL = "https://play.google.com/store/apps/details?id=com.svant.app"

# Google Search Console ownership verification (HTML tag method).
SITE_VERIFICATION = (
    '<meta name="google-site-verification" '
    'content="euHF9fmyOnCgABR44lwrJV7PgEX7X1ysEhDs0zzYwoM" />'
)

# Same four faces the app itself bundles (see pubspec.yaml) — loaded from
# Google Fonts here instead of self-hosting, so the site reads as the same
# brand rather than a generic fallback.
GOOGLE_FONTS_LINK = (
    '<link rel="preconnect" href="https://fonts.googleapis.com">\n'
    '<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>\n'
    '<link href="https://fonts.googleapis.com/css2?family=Marcellus'
    "&family=Spectral:ital,wght@0,400;0,500;0,600;1,400"
    "&family=Commissioner:wght@400;600"
    '&family=Tiro+Devanagari+Marathi:ital@0;1&display=swap" rel="stylesheet">'
)

CATEGORY_LABEL = {
    "aarti": "Aarti",
    "stotra": "Stotra",
    "mantra": "Mantra",
    "chalisa": "Chalisa",
    "other": "Stotra",
}


def slugify(value: str) -> str:
    value = value.lower().strip()
    value = re.sub(r"[^a-z0-9]+", "-", value)
    return re.sub(r"-+", "-", value).strip("-")


# Entries with no single deity (general/devotional items) have an empty
# `deity` field in aartis.json — give those a transliterated slug by hand
# instead of falling back to the bare id, since the URL is still worth a
# little SEO value even for these.
NO_DEITY_SLUGS = {
    "a16": "naivedya-aarti",
    "a38": "ghalin-lotangan",
    "a39": "mantra-pushpanjali",
    "a40": "sayam-prarthana",
    "a43": "shri-sukta",
    "a44": "purusha-suktam",
    "a55": "gurupaduka-ashtak",
}


def build_slugs(entries):
    """One readable slug per entry: deity-category, de-duplicated with a
    trailing number when the same deity+category repeats (e.g. two
    Shankar Maharaj aartis)."""
    seen = {}
    slugs = {}
    for e in entries:
        deity_slug = slugify(e["deity"]) if e["deity"] else NO_DEITY_SLUGS[e["id"]]
        base = f"{deity_slug}-{e['category']}" if e["deity"] else deity_slug
        seen[base] = seen.get(base, 0) + 1
        slug = base if seen[base] == 1 else f"{base}-{seen[base]}"
        slugs[e["id"]] = slug
    return slugs


def verses_to_html(text: str) -> str:
    """aartis.json text: verses separated by \\n\\n, lines within a verse by
    \\n. Render as one <p> per verse, <br> between its lines."""
    verses = [v.strip() for v in text.split("\n\n") if v.strip()]
    parts = []
    for v in verses:
        lines = [l.strip() for l in v.split("\n") if l.strip()]
        parts.append("<p>" + "<br>\n".join(lines) + "</p>")
    return "\n".join(parts)


PAGE_TEMPLATE = """<!doctype html>
<html lang="mr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{title_tag}</title>
<meta name="description" content="{description}">
{site_verification}
<link rel="canonical" href="{canonical}">
<link rel="icon" href="/assets/favicon.png">
{google_fonts}
<link rel="stylesheet" href="/assets/style.css">
<meta property="og:type" content="article">
<meta property="og:title" content="{title_tag}">
<meta property="og:description" content="{description}">
<meta property="og:image" content="{base_url}/assets/og-image.jpg">
<meta property="og:url" content="{canonical}">
<meta name="twitter:card" content="summary_large_image">
</head>
<body>
<header class="site-header">
  <a href="/" class="brand">svānt · स्वान्त</a>
</header>
<main class="content">
  <p class="breadcrumb"><a href="/">सर्व संग्रह</a> / {category_label}</p>
  <h1 class="devanagari">{title}</h1>
  {deity_pill}
  <div class="install-cta">
    <a href="{play_store_url}" class="ui-label">svānt अ‍ॅपमध्ये उघडा — आरती, स्तोत्रे आणि मंत्रांचा संपूर्ण संग्रह</a>
  </div>
  <article class="devanagari verses">
{verses_html}
  </article>
  <div class="install-cta install-cta-bottom">
    <a href="{play_store_url}" class="ui-label">svānt डाउनलोड करा</a>
  </div>
  <p class="provenance">पारंपरिक, प्रकाशित स्रोतांवरून जतन केलेला मजकूर — मूळ पाठाशी जुळवून घेतलेला.</p>
</main>
<footer class="site-footer">
  <p>svānt — अंतरी जपलेला प्रकाश. <a href="/">संपूर्ण संग्रह पाहा</a></p>
</footer>
</body>
</html>
"""

INDEX_TEMPLATE = """<!doctype html>
<html lang="mr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>svānt — आरती, स्तोत्रे आणि मंत्र संग्रह</title>
<meta name="description" content="श्री गणेश, शंकर, खंडोबा, शंकर महाराज आणि इतर अनेक देवतांच्या आरत्या, स्तोत्रे आणि मंत्र — एका ठिकाणी, संपूर्ण आणि अचूक मजकुरासह.">
{site_verification}
<link rel="canonical" href="{base_url}/">
<link rel="icon" href="/assets/favicon.png">
{google_fonts}
<link rel="stylesheet" href="/assets/style.css">
<meta property="og:type" content="website">
<meta property="og:title" content="svānt — आरती, स्तोत्रे आणि मंत्र संग्रह">
<meta property="og:description" content="परंपरेतल्या आरत्या, स्तोत्रे आणि मंत्र, एका शांत ठिकाणी.">
<meta property="og:image" content="{base_url}/assets/og-image.jpg">
<meta name="twitter:card" content="summary_large_image">
</head>
<body>
<header class="site-header">
  <span class="brand">svānt · स्वान्त</span>
</header>
<main class="content">
  <img class="hero" src="/assets/og-image.jpg" alt="svānt" width="1200" height="630">
  <h1 class="devanagari">संपूर्ण संग्रह</h1>
  <p class="breadcrumb ui-label">{count} आरत्या, स्तोत्रे आणि मंत्र</p>
  <div class="install-cta">
    <a href="{play_store_url}" class="ui-label">svānt अ‍ॅप डाउनलोड करा</a>
  </div>
{sections_html}
</main>
<footer class="site-footer">
  <p>svānt — अंतरी जपलेला प्रकाश.</p>
</footer>
</body>
</html>
"""


def main():
    with io.open(DATA_PATH, encoding="utf-8") as f:
        entries = json.load(f)

    slugs = build_slugs(entries)
    aarti_dir = os.path.join(DOCS_DIR, "aarti")
    if os.path.isdir(aarti_dir):
        for name in os.listdir(aarti_dir):
            if name.endswith(".html"):
                os.remove(os.path.join(aarti_dir, name))
    os.makedirs(aarti_dir, exist_ok=True)

    # Group for the index, in a stable, friendly order: by category, then
    # by deity, matching how the app's own Library screen groups things.
    by_category = {}
    for e in entries:
        by_category.setdefault(e["category"], []).append(e)

    sections_html_parts = []
    for cat in ["aarti", "stotra", "mantra", "chalisa", "other"]:
        if cat not in by_category:
            continue
        label = CATEGORY_LABEL[cat]
        items = sorted(by_category[cat], key=lambda e: e["deity"])
        lis = []
        for e in items:
            slug = slugs[e["id"]]
            lis.append(
                f'    <li><a href="/aarti/{slug}" class="devanagari">{e["title"]}</a> '
                f'<span class="deity-tag">{e["deity"]}</span></li>'
            )
        sections_html_parts.append(
            f'  <section>\n    <h2>{label}</h2>\n    <ul class="entry-list">\n'
            + "\n".join(lis)
            + "\n    </ul>\n  </section>"
        )
    sections_html = "\n".join(sections_html_parts)

    with io.open(os.path.join(DOCS_DIR, "index.html"), "w", encoding="utf-8") as f:
        f.write(
            INDEX_TEMPLATE.format(
                base_url=BASE_URL,
                count=len(entries),
                play_store_url=PLAY_STORE_URL,
                sections_html=sections_html,
                google_fonts=GOOGLE_FONTS_LINK,
                site_verification=SITE_VERIFICATION,
            )
        )

    sitemap_urls = [f"  <url><loc>{BASE_URL}/</loc></url>"]
    for e in entries:
        slug = slugs[e["id"]]
        canonical = f"{BASE_URL}/aarti/{slug}"
        label = CATEGORY_LABEL[e["category"]]
        title_tag = f'{e["title"]} — {e["deity"]} {label} Lyrics | svānt'
        description = e["firstLine"]
        if len(description) > 150:
            description = description[:147] + "..."
        deity_pill = (
            f'<span class="tag-pill">{e["deity"].upper()} · {label.upper()}</span>'
            if e["deity"]
            else f'<span class="tag-pill">{label.upper()}</span>'
        )
        page = PAGE_TEMPLATE.format(
            title_tag=title_tag,
            description=description,
            canonical=canonical,
            base_url=BASE_URL,
            category_label=label,
            title=e["title"],
            deity_pill=deity_pill,
            play_store_url=PLAY_STORE_URL,
            verses_html=verses_to_html(e["text"]),
            google_fonts=GOOGLE_FONTS_LINK,
            site_verification=SITE_VERIFICATION,
        )
        with io.open(
            os.path.join(aarti_dir, f"{slug}.html"), "w", encoding="utf-8"
        ) as f:
            f.write(page)
        sitemap_urls.append(f"  <url><loc>{canonical}</loc></url>")

    sitemap = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
        + "\n".join(sitemap_urls)
        + "\n</urlset>\n"
    )
    with io.open(os.path.join(DOCS_DIR, "sitemap.xml"), "w", encoding="utf-8") as f:
        f.write(sitemap)

    robots = f"User-agent: *\nAllow: /\nSitemap: {BASE_URL}/sitemap.xml\n"
    with io.open(os.path.join(DOCS_DIR, "robots.txt"), "w", encoding="utf-8") as f:
        f.write(robots)

    print(f"Generated {len(entries)} pages + index + sitemap.xml + robots.txt")


if __name__ == "__main__":
    main()
