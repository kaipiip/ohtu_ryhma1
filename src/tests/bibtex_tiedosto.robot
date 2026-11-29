*** Settings ***
Documentation     User story: Käyttäjänä voin luoda viitteistä BibTeX-tiedoston.
...               Hyväksymiskriteeri: Tallennetut viitteet tulostuvat BibTeX-muodossa
...               ja ne voi ladata .bib-tiedostona.
Resource          avainsanat.resource
Test Setup        Sovellus On Käynnissä Ja Tietokanta On Tyhjä
Test Teardown     Sovellus Suljetaan

*** Test Cases ***
Viite Näkyy BibTeX-muodossa
    Lisää Kirja
    Open Page    /bibtex
    Status Code Should Be    200
    Page Should Contain    @book{martin2008,
    Page Should Contain    author = {Robert Martin}
    Page Should Contain    title = {Clean Code}
    Page Should Contain    publisher = {Prentice Hall}

Kaikki Viitteet Tulevat Mukaan BibTeX-tiedostoon
    Lisää Kirja
    Lisää Artikkeli
    Open Page    /bibtex
    Page Should Contain    @book{martin2008,
    Page Should Contain    @article{vihavainen2011,
    Page Should Contain    journal = {Journal of Testing}

BibTeX-tiedoston Voi Ladata
    Lisää Kirja
    Open Page    /bibtex/download
    Status Code Should Be    200
    Page Should Contain    @book{martin2008,
