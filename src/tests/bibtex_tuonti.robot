*** Settings ***
Documentation     User story: Käyttäjänä voin viedä viitteeni tiedostoon ja tuoda ne toisella koneella.
...               Hyväksymiskriteeri: Käyttäjä voi valita .bib-tiedoston ja tuoda sen viitteet
...               sovellukseen. Jo olemassa olevia viiteavaimia ei tuoda uudelleen, eikä virheellinen
...               tuonti muuta tallennettuja viitteitä.
Resource          avainsanat.resource
Test Setup        Sovellus On Käynnissä Ja Tietokanta On Tyhjä
Test Teardown     Sovellus Suljetaan

*** Variables ***
${KNUTH}          @book{knuth1984,\n author = {Donald Knuth},\n title = {The TeXbook},\n year = {1984},\n publisher = {Addison-Wesley}\n}
${ILMAN_VUOTTA}   @book{nimeton,\n author = {Joku Tyyppi},\n title = {Vuosi puuttuu}\n}

*** Test Cases ***
Tuonti Lisää Viitteen Tiedostosta
    Lomake On Auki
    Import Bibtex    ${KNUTH}
    Status Code Should Be    200
    Tallennettuja Viitteitä Pitäisi Olla    1
    Reference Field Should Be    knuth1984    title    The TeXbook
    Page Should Contain    Donald Knuth (1984). The TeXbook. Addison-Wesley.

Tuonti Ei Poista Olemassa Olevia Viitteitä
    Lisää Kirja
    Import Bibtex    ${KNUTH}
    Tallennettuja Viitteitä Pitäisi Olla    2
    Page Should Contain    Robert Martin (2008). Clean Code. Prentice Hall.
    Page Should Contain    Donald Knuth (1984). The TeXbook. Addison-Wesley.

Sama Tiedosto Tuotuna Kahdesti Ei Luo Kaksoiskappaleita
    Import Bibtex    ${KNUTH}
    Import Bibtex    ${KNUTH}
    Tallennettuja Viitteitä Pitäisi Olla    1

Viite Ilman Vuotta Ohitetaan
    Import Bibtex    ${ILMAN_VUOTTA}
    Tallennettuja Viitteitä Pitäisi Olla    0

Tuonti Ilman Valittua Tiedostoa Epäonnistuu
    Import Without File
    Status Code Should Be    400
    Page Should Contain    Valitse .bib-tiedosto.
    Tallennettuja Viitteitä Pitäisi Olla    0

Viedyn Tiedoston Voi Tuoda Toiselle Koneelle
    [Documentation]    Viedään viitteet .bib-tiedostoon, tyhjennetään tietokanta (toinen kone)
    ...                ja tuodaan tiedosto.
    Lisää Kirja
    Open Page    /bibtex/download
    ${tiedosto}=    Get Page Source
    Remove Reference    martin2008
    Tallennettuja Viitteitä Pitäisi Olla    0
    Import Bibtex    ${tiedosto}
    Tallennettuja Viitteitä Pitäisi Olla    1
    Reference Field Should Be    martin2008    title    Clean Code

Sivulla On Nappi Tiedoston Tuontiin
    Open Page    /
    Page Should Contain    id="bibtex-import-form"
    Page Should Contain    name="bibfile"
    Page Should Contain    Tuo BibTeX-tiedosto
