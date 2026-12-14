"""BibTeX-tekstin lukeminen viitteiksi."""

import re

import bibtexparser
from bibtexparser.bparser import BibTexParser

from reference import Reference, ENTRY_TYPES


def parse_bibtex(text: str) -> list[Reference]:
    """Muuntaa BibTeX-tekstin viitteiksi. Ilman vuotta olevat ohitetaan."""
    parser = BibTexParser(common_strings=True, ignore_nonstandard_types=False)
    database = bibtexparser.loads(text, parser=parser)

    references = []
    for entry in database.entries:
        year = entry.get("year", "").strip()
        if not year.isdigit():
            continue
        entry_type = entry.get("ENTRYTYPE", "misc").lower()
        authors = [
            a.strip()
            for a in re.split(r"\s+and\s+", entry.get("author", ""), flags=re.I)
            if a.strip()
        ]
        references.append(Reference(
            cite_key=entry["ID"],
            entry_type=entry_type if entry_type in ENTRY_TYPES else "misc",
            author=authors,
            title=entry.get("title", "").replace("{", "").replace("}", ""),
            year=int(year),
            month=entry.get("month", ""),
            journal=entry.get("journal", ""),
            booktitle=entry.get("booktitle", ""),
            publisher=entry.get("publisher", ""),
            volume=entry.get("volume", ""),
            number=entry.get("number", ""),
            pages=entry.get("pages", ""),
            doi=entry.get("doi", ""),
            url=entry.get("url", ""),
            address=entry.get("address", entry.get("location", "")),
            note=entry.get("note", ""),
        ))
    return references
