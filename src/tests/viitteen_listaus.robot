*** Settings ***
Documentation     User story: Käyttäjänä voin listata viitteet luettavassa muodossa.
...               Hyväksymiskriteeri: Kaikki tallennetut viitteet tulostuvat listana.
Resource          avainsanat.resource
Test Setup        Sovellus On Käynnissä Ja Tietokanta On Tyhjä
Test Teardown     Sovellus Suljetaan

*** Test Cases ***
Tyhjä Lista Kertoo Ettei Viitteitä Ole
    Open Page    /
    Page Should Contain    Ei vielä viitteitä.

Tallennettu Kirja Näkyy Luettavassa Muodossa
    Lisää Kirja
    Open Page    /
    Page Should Contain    martin2008
    Page Should Contain    Robert Martin (2008). Clean Code. Prentice Hall.
    Page Should Not Contain    Ei vielä viitteitä.

Tallennettu Artikkeli Näkyy Luettavassa Muodossa
    Lisää Artikkeli
    Open Page    /
    Page Should Contain    Arto Vihavainen (2011). Extreme Apprenticeship. Journal of Testing, 12.

Kaikki Tallennetut Viitteet Näkyvät Listassa
    Lisää Kirja
    Lisää Artikkeli
    Open Page    /
    Page Should Contain    Robert Martin (2008). Clean Code. Prentice Hall.
    Page Should Contain    Arto Vihavainen (2011). Extreme Apprenticeship. Journal of Testing, 12.

Useamman Kirjoittajan Viite Näkyy Kaikkien Kirjoittajien Nimillä
    Lomake On Auki
    Täytä Kirjan Tiedot    Clean Code    Matti Luukkainen    2008    Prentice Hall
    Add Author    Arto Vihavainen
    Lähetä Lomake
    Open Page    /
    Page Should Contain    Matti Luukkainen & Arto Vihavainen (2008)
