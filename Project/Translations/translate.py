"""Build Polish XLIFF from the AL compiler's generated IDs and translation comments."""
from pathlib import Path
import re
import xml.etree.ElementTree as ET

NAMESPACE = "urn:oasis:names:tc:xliff:document:1.2"
ET.register_namespace("", NAMESPACE)


def translate(generated: Path, destination: Path) -> None:
    tree = ET.parse(generated)
    root = tree.getroot()
    for file in root.findall(f"{{{NAMESPACE}}}file"):
        file.set("target-language", "pl-PL")
    for unit in root.iter(f"{{{NAMESPACE}}}trans-unit"):
        notes = "\n".join(
            note.text or ""
            for note in unit.findall(f"{{{NAMESPACE}}}note")
            if note.get("from") == "Developer"
        )
        match = re.search(r"pl-PL=([^\r\n]+)", notes)
        if not match:
            raise ValueError(f"Missing Polish translation: {unit.get('id')}")
        target = unit.find(f"{{{NAMESPACE}}}target")
        if target is None:
            target = ET.Element(f"{{{NAMESPACE}}}target")
            unit.insert(1, target)
        target.text = match.group(1).strip()
    ET.indent(tree, space="  ")
    tree.write(destination, encoding="utf-8", xml_declaration=True)


if __name__ == "__main__":
    directory = Path(__file__).resolve().parent
    generated, = directory.glob("*.g.xlf")
    translate(generated, directory / "Core.pl.xlf")
