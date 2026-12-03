"""Viitteiden lajittelu."""
from reference import Reference


def sort_by_year(references: list[Reference], order: str = "desc") -> list[Reference]:
    """Lajittelee viitteet vuoden mukaan.

    "desc" = uusimmasta vanhimpaan, "asc" = vanhimmasta uusimpaan.
    """
    return sorted(references, key=lambda ref: ref.year, reverse=order != "asc")

def sort_by_author(references: list[Reference], order: str = "a-z") -> list[Reference]:
    """Lajittelee viitteet kirjoittajan mukaan aakkosjärjestykseen"""

    return sorted(references, key=lambda ref: ref.author[0], reverse=order !="a-z")
