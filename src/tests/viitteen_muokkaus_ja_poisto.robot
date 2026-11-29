*** Settings ***
Documentation     User story: Käyttäjänä voin muokata ja poistaa viitteitä.
...               Hyväksymiskriteeri: Muokattu viite päivittyy tietokantaan ja listaan,
...               ja poistettu viite katoaa tietokannasta ja listasta.
Resource          avainsanat.resource
Test Setup        Sovellus On Käynnissä Ja Tietokanta On Tyhjä
Test Teardown     Sovellus Suljetaan

*** Test Cases ***
Viitteen Muokkaus Päivittää Tiedot
    Lisää Kirja
    Täytä Kirjan Tiedot    Clean Code, toinen painos    Robert Martin    2008    Prentice Hall
    Tallenna Muokkaus Viitteelle    martin2008
    Tallennettuja Viitteitä Pitäisi Olla    1
    Reference Field Should Be    martin2008    title    Clean Code, toinen painos
    Open Page    /
    Page Should Contain    Clean Code, toinen painos

Virheellinen Muokkaus Ei Muuta Viitettä
    Lisää Kirja
    Täytä Kirjan Tiedot    Uusi otsikko    Robert Martin    abc    Prentice Hall
    Tallenna Muokkaus Viitteelle    martin2008
    Status Code Should Be    400
    Page Should Contain    Vuoden pitää olla nelinumeroinen luku
    Reference Field Should Be    martin2008    title    Clean Code

Viitteen Poisto Poistaa Viitteen
    Lisää Kirja
    Remove Reference    martin2008
    Tallennettuja Viitteitä Pitäisi Olla    0
    Page Should Contain    Ei vielä viitteitä.

Poisto Poistaa Vain Valitun Viitteen
    Lisää Kirja
    Lisää Artikkeli
    Remove Reference    martin2008
    Tallennettuja Viitteitä Pitäisi Olla    1
    Page Should Not Contain    Clean Code
    Page Should Contain    Extreme Apprenticeship
