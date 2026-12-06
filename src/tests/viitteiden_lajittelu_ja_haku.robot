*** Settings ***
Documentation     User story: Käyttäjänä voin rajata viitelistaa esim. kirjoittajan tai vuoden mukaan.
...               Hyväksymiskriteeri: Käyttäjä voi valita pudotusvalikosta lajittelun vuoden
...               (uusin/vanhin ensin) tai kirjoittajan (A-Ö / Ö-A) mukaan, ja lista näytetään
...               valitussa järjestyksessä. Listan yläpuolella on hakukenttä, jolla rivejä
...               suodatetaan hakusanalla (suodatus tehdään selaimessa JavaScriptillä).
Resource          avainsanat.resource
Test Setup        Kolme Viitettä On Tallennettu
Test Teardown     Sovellus Suljetaan

*** Keywords ***
Kolme Viitettä On Tallennettu
    Sovellus On Käynnissä Ja Tietokanta On Tyhjä
    Lisää Kirja    Keskimmäinen    Kalle Kivinen    2005
    Lisää Kirja    Ensimmäinen    Anna Aalto    1999
    Lisää Kirja    Viimeinen    Zeno Zetterberg    2020

Järjestyksen Pitäisi Olla
    [Arguments]    ${ensimmäinen}    ${toinen}    ${kolmas}
    Reference Should Be Listed Before    ${ensimmäinen}    ${toinen}
    Reference Should Be Listed Before    ${toinen}    ${kolmas}

*** Test Cases ***
Lajittelu Uusimmasta Vanhimpaan
    Open Page    /filter_and_sort?arrange=desc
    Järjestyksen Pitäisi Olla    Zeno Zetterberg (2020)    Kalle Kivinen (2005)    Anna Aalto (1999)

Lajittelu Vanhimmasta Uusimpaan
    Open Page    /filter_and_sort?arrange=asc
    Järjestyksen Pitäisi Olla    Anna Aalto (1999)    Kalle Kivinen (2005)    Zeno Zetterberg (2020)

Lajittelu Kirjoittajan Mukaan A-Ö
    Open Page    /filter_and_sort?arrange=a-z
    Järjestyksen Pitäisi Olla    Anna Aalto (1999)    Kalle Kivinen (2005)    Zeno Zetterberg (2020)

Lajittelu Kirjoittajan Mukaan Ö-A
    Open Page    /filter_and_sort?arrange=z-a
    Järjestyksen Pitäisi Olla    Zeno Zetterberg (2020)    Kalle Kivinen (2005)    Anna Aalto (1999)

Lajittelu Ei Poista Yhtään Viitettä
    Open Page    /filter_and_sort?arrange=desc
    Page Should Contain    Anna Aalto (1999)
    Page Should Contain    Kalle Kivinen (2005)
    Page Should Contain    Zeno Zetterberg (2020)
    Tallennettuja Viitteitä Pitäisi Olla    3

Sivulla On Lajitteluvalikko
    Open Page    /
    Page Should Contain    id="arrange"
    Page Should Contain    Uusimmasta vanhimpaan
    Page Should Contain    Vanhimmasta uusimpaan

Sivulla On Hakukenttä
    [Documentation]    Hakusuodatus tapahtuu selaimessa, joten tässä tarkistetaan,
    ...                että hakukenttä ja napit ovat sivulla ja kaikki rivit ovat suodatettavissa.
    Open Page    /
    Page Should Contain    id="search-input"
    Page Should Contain    id="search-button"
    Page Should Contain    id="search-clear-button"
    Page Should Contain    Anna Aalto (1999)
    Page Should Contain    Zeno Zetterberg (2020)
