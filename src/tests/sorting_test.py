"""Testit viitteiden lajittelulle."""
import unittest

from reference import Reference
from sorting import sort_by_author, sort_by_year

class TestSorting(unittest.TestCase):
    """Viitteiden lajittelu vuoden ja kirjoittajan mukaan."""

    def setUp(self):
        """Luo kolme viitettä sekalaisessa järjestyksessä."""

        self.references = [
            Reference("aaltonen2019", "book", ["Aaltonen, Liisa"],
                "Ohjelmoinnin alkeet", 2019, publisher="Otava"),
            Reference("kivinen2005", "book", ["Kivinen, Mikko"],
                "Algoritmien alkeet", 2005, publisher="Koodikirjat"),
            Reference("nieminen2023", "book", ["Nieminen, Saara"],
                "Pythonin alkeet", 2023, publisher="Koodikirjat"),
        ]

    def test_desc_is_newest_first(self):
        """"desc" järjestää uusimmasta vanhimpaan."""
        result = sort_by_year(self.references, "desc")
        self.assertEqual(
            [ref.cite_key for ref in result], ["nieminen2023", "aaltonen2019", "kivinen2005"]
        )

    def test_asc_is_oldest_first(self):
        """"asc" järjestää vanhimmasta uusimpaan."""
        result = sort_by_year(self.references, "asc")
        self.assertEqual(
            [ref.cite_key for ref in result], ["kivinen2005", "aaltonen2019", "nieminen2023"]
        )

    def test_empty_list(self):
        """Tyhjän listan lajittelu palauttaa tyhjän listan."""
        self.assertEqual(sort_by_year([]), [])

    def test_author_a_to_z(self):
        """"a-z" järjestää aakkosjärjestykseen."""
        result = sort_by_author(self.references, "a-z")
        self.assertEqual(
            [ref.cite_key for ref in result], ["aaltonen2019", "kivinen2005", "nieminen2023"]
        )

    def test_author_z_to_a(self):
        """"z-a" järjestää käänteiseen aakkosjärjestykseen."""
        result = sort_by_author(self.references, "z-a")
        self.assertEqual(
            [ref.cite_key for ref in result], ["nieminen2023", "kivinen2005", "aaltonen2019"]
        )

    def test_author_empty_list(self):
        """Tyhjän listan kirjoittajalajittelu palauttaa tyhjän listan."""
        self.assertEqual(sort_by_author([]), [])
    

    