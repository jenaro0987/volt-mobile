from pathlib import Path
from shutil import copytree

from lxml import etree

root = Path(__file__).resolve().parents[1]
source = root / "site"
output = root / "dist"
marker = "<!-- CATALOGO -->"

data = etree.parse(str(source / "datos.xml"))
with (source / "catalogo.dtd").open("rb") as schema:
    etree.DTD(schema).assertValid(data)
if len(data.getroot()) < 6:
    raise ValueError("El catálogo requiere al menos seis teléfonos.")

template = (source / "catalog.html").read_text(encoding="utf-8")
if template.count(marker) != 1:
    raise ValueError("catalog.html debe incluir exactamente un marcador CATALOGO.")

transform = etree.XSLT(etree.parse(str(source / "catalogo.xsl")))
catalog = template.replace(marker, str(transform(data)))

copytree(source, output, dirs_exist_ok=True)
(output / "catalog.html").write_text(catalog, encoding="utf-8")
