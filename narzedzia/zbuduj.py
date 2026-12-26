#!/usr/bin/env python3
"""Uruchom po każdej zmianie w docs/: składa jeden plik dla iOS i odświeża wersję offline."""
import base64, hashlib, pathlib, re
R = pathlib.Path(__file__).resolve().parent.parent
D = R / "docs"
h = (D / "index.html").read_text("utf-8")
h = re.sub(r'<link rel="(?:manifest|apple-touch-icon|icon)"[^>]*>', "", h)
h = re.sub(r"\nif\('serviceWorker'in navigator\).*", "", h)
h = re.sub(r'<script src="([\w.-]+)"></script>', lambda m: "<script>" + (D / m[1]).read_text("utf-8") + "</script>", h)
h = re.sub(r"url\(([\w.-]+\.woff2)\)", lambda m: "url(data:font/woff2;base64," + base64.b64encode((D / m[1]).read_bytes()).decode() + ")", h)
(R / "Wilkolaki/index.html").write_text(h, "utf-8")
sw = (D / "sw.js").read_text("utf-8")
suma = hashlib.sha256()
for p in sorted(D.iterdir()):
    if p.name != "sw.js":
        suma.update(p.read_bytes())
(D / "sw.js").write_text(re.sub(r"wilkolaki-\w{8}", "wilkolaki-" + suma.hexdigest()[:8], sw), "utf-8")
