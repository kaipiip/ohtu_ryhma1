*** Settings ***
Documentation     User story: Käyttäjänä voin lisätä viitteen lomakkeella.
...               Hyväksymiskriteeri: Käyttäjän lisäämä viite tallentuu tietokantaan
...               ja virheellisestä syötteestä näytetään virheilmoitukset.
Resource          avainsanat.resource
Test Setup        Sovellus On Käynnissä Ja Tietokanta On Tyhjä
Test Teardown     Sovellus Suljetaan

*** Test Cases ***
Kirjan Lisääminen Tallentaa Viitteen
    Lisää Kirja
    Tallennettuja Viitteitä Pitäisi Olla    1
    Reference Field Should Be    martin2008    title    Clean Code
    Reference Field Should Be    martin2008    entry_type    book
    Reference Field Should Be    martin2008    publisher    Prentice Hall

Artikkelin Lisääminen Tallentaa Viitteen
    Lisää Artikkeli
    Tallennettuja Viitteitä Pitäisi Olla    1
    Reference Field Should Be    vihavainen2011    entry_type    article
    Reference Field Should Be    vihavainen2011    journal    Journal of Testing
    Reference Field Should Be    vihavainen2011    volume    12

Useamman Kirjoittajan Lisääminen Tallentaa Kaikki Kirjoittajat
    Lomake On Auki
    Täytä Kirjan Tiedot    Clean Code    Matti Luukkainen    2008    Prentice Hall
    Add Author    Arto Vihavainen
    Lähetä Lomake
    Tallennettuja Viitteitä Pitäisi Olla    1
    Reference Field Should Be    luukkainen2008    author    ['Matti Luukkainen', 'Arto Vihavainen']

Viite Ilman Otsikkoa Ei Tallennu
    Lomake On Auki
    Täytä Kirjan Tiedot    ${EMPTY}    Robert Martin    2008    Prentice Hall
    Lähetä Lomake
    Lomakkeen Lähetys Pitäisi Epäonnistua
    Page Should Contain    Otsikko on pakollinen.

Viite Ilman Kirjoittajaa Ei Tallennu
    Lomake On Auki
    Set Field    ref-type    book
    Set Field    ref-title    Clean Code
    Set Field    ref-year    2008
    Lähetä Lomake
    Lomakkeen Lähetys Pitäisi Epäonnistua
    Page Should Contain    Vähintään yksi kirjoittaja vaaditaan.

Virheellinen Vuosi Antaa Virheilmoituksen
    Lomake On Auki
    Täytä Kirjan Tiedot    Clean Code    Robert Martin    abc    Prentice Hall
    Lähetä Lomake
    Lomakkeen Lähetys Pitäisi Epäonnistua
    Page Should Contain    Vuoden pitää olla nelinumeroinen luku

Useat Virheet Näytetään Kerralla
    Lomake On Auki
    Täytä Kirjan Tiedot    Clean Code    Robert Martin    12    Prentice Hall
    Set Field    ref-month    13
    Set Field    ref-doi    1
    Lähetä Lomake
    Lomakkeen Lähetys Pitäisi Epäonnistua
    Page Should Contain    Vuoden pitää olla nelinumeroinen luku
    Page Should Contain    Kuukauden pitää olla luku väliltä 1-12.
    Page Should Contain    DOI:n pitää olla muotoa

Virheen Korjaaminen Tallentaa Viitteen
    Lomake On Auki
    Täytä Kirjan Tiedot    Clean Code    Robert Martin    abc    Prentice Hall
    Lähetä Lomake
    Lomakkeen Lähetys Pitäisi Epäonnistua
    Set Field    ref-year    2008
    Lähetä Lomake
    Status Code Should Be    200
    Tallennettuja Viitteitä Pitäisi Olla    1
