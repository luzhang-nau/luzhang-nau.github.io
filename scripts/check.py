"""Check the generated site with Python 3, without third-party packages."""
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit, unquote
import sys

site = Path(__file__).resolve().parents[1] / "_site"
errors = []
emails = set()


class Check(HTMLParser):
    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        url = attrs.get("href") or attrs.get("src") or ""
        if "email-link" in attrs.get("class", "").split():
            if url in emails:
                print("Warning: duplicate student email", url)
            emails.add(url)
        if not url:
            if tag in ("a", "img", "link"):
                errors.append(f"{page.name}: missing URL in {tag}")
            return
        parsed = urlsplit(url)
        if parsed.scheme or parsed.netloc or not parsed.path:
            return
        dest = (site if url.startswith("/") else page.parent) / unquote(parsed.path).lstrip("/")
        if dest.is_dir():
            dest = dest / "index.html"
        if not dest.is_file():
            errors.append(f"{page.relative_to(site)}: {url}")


for name in ("", "projects", "publications", "students", "teaching", "awards", "resources", "sitemap"):
    page = site / name / "index.html"
    text = page.read_text(encoding="utf-8")
    if "page__content" not in text or "Liquid error" in text:
        errors.append(f"{name}: layout or Liquid error")
    Check().feed(text)

if list(site.rglob("*.pptx")) or any((site / folder).exists() for folder in ("local", "scripts", "docs")):
    errors.append("Unexpected private files in build")
if errors:
    sys.exit("\n".join(errors))
print("OK: 7 pages, sitemap and local resources")
