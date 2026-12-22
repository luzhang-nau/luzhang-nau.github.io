"""Create a double-clickable local copy without changing deployment files."""
from pathlib import Path
import re
import shutil

source = Path(__file__).resolve().parents[1] / "_site"
target = source.parent / "local" / "preview-site"
shutil.copytree(source, target, dirs_exist_ok=True)
for path in source.rglob("*.html"):
    prefix = "../" * (len(path.relative_to(source).parts) - 1) or "./"

    def link(match):
        url = match[2]
        return match[1] + prefix + url + ("index.html" if not url or url.endswith("/") else "")

    html = re.sub(r'(href="|src=")/(?!/)([^"]*)', link, path.read_text(encoding="utf-8"))
    (target / path.relative_to(source)).write_text(html, encoding="utf-8")
print("Offline preview: local/preview-site/index.html")
