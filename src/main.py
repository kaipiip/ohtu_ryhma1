"""Sovelluksen käynnistys."""

from pathlib import Path

from flask import (
    Flask, request, redirect, send_from_directory, render_template, abort, Response
)

from bibtex_formatter import references_to_bibtex
from bibtex_parser import parse_bibtex
from reference import Reference, generate_cite_key
from reference_formatter import format_reference
from validation import validate_form
from sorting import sort_by_year, sort_by_author
import storage



ROOT = Path(__file__).resolve().parent.parent

app = Flask(__name__, template_folder=str(ROOT))

TYPE_MAP = {
    "book": ("book","Kirja"),
    "article": ("article","Artikkeli"),
    "inproceedings": ("inproceedings","Konferenssijulkaisu"),
    "web": ("web","Web-sivu"),
    "misc": ("misc","Muu"),
}

@app.route("/edit_ref?<ref_id>")
def edit_ref(ref_id):
    """Vie muokattavaksi valitun viitteen kentät lomakkeelle"""
    ref = storage.get_reference(ref_id)
    if ref is None:
        abort(404)
    references = storage.load_references()
    rows = [(ref, format_reference(ref)) for ref in references]
    return render_template("index.xhtml", rows=rows, ref=ref, types=TYPE_MAP)

@app.post("/update_ref/<ref_id>")
def update_ref(ref_id):
    """Päivittää valitun vitteen tietokannassa"""
    # TO-DO viitteen päivitys tietokannassa
    form = request.form
    errors = validate_form(form)
    if errors:
        return "<br>".join(errors), 400

    authors = [a.strip() for a in form.getlist("ref-authors") if a.strip()]
    year = int(form["ref-year"])

    reference = Reference(
        cite_key= ref_id,
        entry_type=TYPE_MAP.get(form.get("ref-type", ""), ("misc","Muu"))[0],
        author=authors,
        title=form.get("ref-title", "").strip(),
        year=year,
        month=form.get("ref-month", "").strip(),
        journal=form.get("ref-journal", "").strip(),
        booktitle=form.get("ref-booktitle", "").strip(),
        publisher=form.get("ref-publisher", "").strip(),
        address=form.get("ref-address", "").strip(),
        volume=form.get("ref-volume", "").strip(),
        number=form.get("ref-issue", "").strip(),
        pages=form.get("ref-pages", "").strip(),
        doi=form.get("ref-doi", "").strip(),
        url=form.get("ref-url", "").strip(),
        note=form.get("ref-note", "").strip(),
    )

    storage.update_reference(ref_id, reference)

    return redirect("/")

@app.route("/remove_ref/<ref_id>")
def remove_ref(ref_id):
    """Poistaa valitun viitteen tietokannasta"""
    storage.remove_reference(ref_id)
    return redirect("/#lista")

@app.get("/")
def list_references():
    """Näyttää kaikki tallennetut viitteet ja lomakkeen."""
    references = storage.load_references()

    rows = [(ref, format_reference(ref)) for ref in references]
    return render_template("index.xhtml", rows=rows, types=TYPE_MAP)


# TO-DO: OSUMIEN HAKU FILTTERIEN/JÄRJESTYKSEN PERUSTEELLA:
@app.route("/filter_and_sort")
def filter_and_sort():
    """Järjestää viitteet julkaisuvuoden tai kirjoittajan mukaan
    nousevaan tai laskevaan järjestykseen, tai 
    (--TO DO!--)
    suodattaa viitteet hakusanalla)"""
    references = storage.load_references()

    sorting_order = request.args.get("arrange", "")
    if sorting_order in ("asc", "desc"):
        references = sort_by_year(references, sorting_order)

    if sorting_order in ("a-z", "z-a"):
        references = sort_by_author(references, sorting_order)

    rows = [(ref, format_reference(ref)) for ref in references]
    return render_template("index.xhtml", rows=rows, types=TYPE_MAP, sorting_order=sorting_order)


@app.get("/tyyli.css")
def style():
    """Palauttaa tyylitiedoston."""
    return send_from_directory(ROOT, "tyyli.css")

@app.post("/submit")
def submit():
    """Vastaanottaa lomakkeen ja tallentaa viitteen."""
    form = request.form

    errors = validate_form(form)
    if errors:
        return "<br>".join(errors), 400

    authors = [a.strip() for a in form.getlist("ref-authors") if a.strip()]
    year = int(form["ref-year"])

    reference = Reference(
        cite_key=generate_cite_key(authors, year),
        entry_type=TYPE_MAP.get(form.get("ref-type", ""), ("misc","Muu"))[0],
        author=authors,
        title=form.get("ref-title", "").strip(),
        year=year,
        month=form.get("ref-month", "").strip(),
        journal=form.get("ref-journal", "").strip(),
        booktitle=form.get("ref-booktitle", "").strip(),
        publisher=form.get("ref-publisher", "").strip(),
        address=form.get("ref-address", "").strip(),
        volume=form.get("ref-volume", "").strip(),
        number=form.get("ref-issue", "").strip(),
        pages=form.get("ref-pages", "").strip(),
        doi=form.get("ref-doi", "").strip(),
        url=form.get("ref-url", "").strip(),
        note=form.get("ref-note", "").strip(),
    )
    storage.add_reference(reference)

    return redirect("/")

@app.get("/bibtex")
def bibtex():
    """Näyttää viitteet BibTeX-muodossa selaimessa."""
    references = storage.load_references()
    text = references_to_bibtex(references)
    return Response(text, mimetype="text/plain; charset=utf-8")


@app.get("/bibtex/download")
def bibtex_download():
    """Lataa viitteet .bib-tiedostona."""
    references = storage.load_references()
    text = references_to_bibtex(references)
    return Response(
        text,
        mimetype="application/x-bibtex; charset=utf-8",
        headers={"Content-Disposition": "attachment; filename=viitteet.bib"},
    )


@app.post("/bibtex/import")
def bibtex_import():
    """Tuo viitteet ladatusta .bib-tiedostosta."""
    file = request.files.get("bibfile")
    if file is None or file.filename == "":
        return "Valitse .bib-tiedosto.", 400

    try:
        text = file.read().decode("utf-8-sig")
    except UnicodeDecodeError:
        return "Tiedosto ei ole UTF-8-muotoinen.", 400

    existing = storage.load_references()
    known_keys = {ref.cite_key for ref in existing}
    for ref in parse_bibtex(text):
        if ref.cite_key not in known_keys:
            existing.append(ref)
            known_keys.add(ref.cite_key)
    storage.save_references(existing)

    return redirect("/")

def main():
    """Käynnistää sovelluksen."""
    app.run(debug=True)


if __name__ == "__main__":
    main()
