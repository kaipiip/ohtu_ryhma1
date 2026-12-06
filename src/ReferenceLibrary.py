# pylint: disable=invalid-name
# (Robot Framework vaatii, että kirjastoluokan nimi on sama kuin tiedoston nimi.)
"""Robot Framework -kirjasto viitteiden hallinnan hyväksymistesteille.

Kirjasto käyttää Flaskin testiclientia, joten selainta ei tarvita. Viitteet
tallennetaan väliaikaiseen tiedostoon, joten oikeaan viitteet.json-tiedostoon
ei koskea.
"""
import html
import io
import re
import shutil
import tempfile
from pathlib import Path

import storage
from main import app


class ReferenceLibrary:
    """Avainsanat lomakkeen täyttämiseen, sivujen avaamiseen ja tulosten tarkistamiseen."""

    ROBOT_LIBRARY_SCOPE = "TEST"

    def __init__(self):
        self._original_data_file = storage.DATA_FILE
        self._directory = None
        self._client = None
        self._response = None
        self._fields = {}
        self._authors = []

    def start_application(self):
        """Käynnistää sovelluksen tyhjällä väliaikaisella tietokannalla."""
        self._directory = Path(tempfile.mkdtemp())
        storage.DATA_FILE = self._directory / "viitteet.json"
        app.config["TESTING"] = True
        self._client = app.test_client()
        self._response = None
        self.clear_form()

    def stop_application(self):
        """Palauttaa alkuperäisen tallennustiedoston ja poistaa väliaikaisen kansion."""
        storage.DATA_FILE = self._original_data_file
        if self._directory:
            shutil.rmtree(self._directory, ignore_errors=True)

    def open_page(self, path="/"):
        """Avaa sivun, esimerkiksi / tai /bibtex."""
        self._response = self._client.get(path, follow_redirects=True)

    def clear_form(self):
        """Tyhjentää lomakkeen kentät."""
        self._fields = {}
        self._authors = []

    def set_field(self, name, value):
        """Täyttää lomakkeen kentän, esimerkiksi ref-title."""
        self._fields[name] = value

    def add_author(self, name):
        """Lisää kirjoittajan lomakkeelle."""
        self._authors.append(name)

    def submit_form(self, path="/submit"):
        """Lähettää lomakkeen. Onnistunut lähetys tyhjentää lomakkeen kuten selaimessa."""
        data = dict(self._fields)
        data["ref-authors"] = list(self._authors)
        self._response = self._client.post(path, data=data, follow_redirects=True)
        if self._response.status_code == 200:
            self.clear_form()

    def remove_reference(self, cite_key):
        """Poistaa viitteen viiteavaimen perusteella."""
        self.open_page(f"/remove_ref/{cite_key}")

    def status_code_should_be(self, expected):
        """Tarkistaa viimeisen vastauksen tilakoodin."""
        actual = self._get_response().status_code
        if actual != int(expected):
            raise AssertionError(f"Tilakoodi oli {actual}, odotettiin {expected}.")

    def import_bibtex(self, content, filename="viitteet.bib"):
        """Tuo viitteet BibTeX-tiedostosta, jonka sisältö annetaan tekstinä."""
        data = {"bibfile": (io.BytesIO(content.encode("utf-8")), filename)}
        self._response = self._client.post(
            "/bibtex/import", data=data, content_type="multipart/form-data",
            follow_redirects=True,
        )

    def import_without_file(self):
        """Yrittää tuontia ilman valittua tiedostoa."""
        self._response = self._client.post(
            "/bibtex/import", data={}, content_type="multipart/form-data",
            follow_redirects=True,
        )

    def get_page_source(self):
        """Palauttaa viimeisen vastauksen sisällön tekstinä."""
        return self._get_response().get_data(as_text=True)

    def reference_should_be_listed_before(self, first, second):
        """Tarkistaa, että ensimmäinen teksti on sivulla ennen toista."""
        body = self._page_text()
        for text in (first, second):
            if text not in body:
                raise AssertionError(f"Sivulta puuttuu teksti {text!r}.")
        if body.index(first) > body.index(second):
            raise AssertionError(f"{first!r} pitäisi olla listassa ennen tekstiä {second!r}.")

    def page_should_contain(self, text):
        """Tarkistaa, että viimeisen vastauksen tekstissä on annettu teksti."""
        body = self._page_text()
        if text not in body:
            raise AssertionError(
                f"Sivulta puuttuu teksti {text!r}.\nSivun teksti: {self._summary(body)}"
            )

    def page_should_not_contain(self, text):
        """Tarkistaa, että viimeisen vastauksen tekstissä ei ole annettua tekstiä."""
        if text in self._page_text():
            raise AssertionError(f"Sivulla ei pitäisi olla tekstiä {text!r}.")

    def reference_count_should_be(self, expected):
        """Tarkistaa, kuinka monta viitettä tietokantaan on tallennettu."""
        actual = len(storage.load_references())
        if actual != int(expected):
            raise AssertionError(f"Viitteitä oli {actual}, odotettiin {expected}.")

    def reference_field_should_be(self, cite_key, field, expected):
        """Tarkistaa tietokantaan tallennetun viitteen kentän arvon."""
        reference = storage.get_reference(cite_key)
        if reference is None:
            raise AssertionError(f"Viitettä {cite_key} ei löydy tietokannasta.")
        actual = str(getattr(reference, field))
        if actual != expected:
            raise AssertionError(f"Kentän {field} arvo oli {actual!r}, odotettiin {expected!r}.")

    @staticmethod
    def _summary(body):
        """Lyhentää sivun tekstin virheilmoitusta varten (poistaa tagit ja välit)."""
        text = " ".join(re.sub(r"<[^>]+>", " ", body).split())
        return text if len(text) <= 500 else text[:500] + " ..."

    def _get_response(self):
        """Palauttaa viimeisimmän vastauksen tai antaa virheen, jos sitä ei ole."""
        if self._response is None:
            raise AssertionError("Ei vastausta: avaa sivu tai lähetä lomake ensin.")
        return self._response

    def _page_text(self):
        """Vastauksen teksti ilman HTML-merkkien koodausta (esim. &amp; -> &)."""
        return html.unescape(self._get_response().get_data(as_text=True))
