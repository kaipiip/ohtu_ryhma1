*** Settings ***
Documentation     Hyväksymistestien yhteiset avainsanat.
Library           ../ReferenceLibrary.py

*** Keywords ***
Sovellus On Käynnissä Ja Tietokanta On Tyhjä
    Start Application

Sovellus Suljetaan
    Stop Application

Lomake On Auki
    Open Page    /

Täytä Kirjan Tiedot
    [Arguments]    ${otsikko}    ${kirjoittaja}    ${vuosi}    ${kustantaja}
    Set Field    ref-type    book
    Set Field    ref-title    ${otsikko}
    Add Author    ${kirjoittaja}
    Set Field    ref-year    ${vuosi}
    Set Field    ref-publisher    ${kustantaja}

Täytä Artikkelin Tiedot
    [Arguments]    ${otsikko}    ${kirjoittaja}    ${vuosi}    ${julkaisu}    ${vuosikerta}
    Set Field    ref-type    article
    Set Field    ref-title    ${otsikko}
    Add Author    ${kirjoittaja}
    Set Field    ref-year    ${vuosi}
    Set Field    ref-journal    ${julkaisu}
    Set Field    ref-volume    ${vuosikerta}

Lähetä Lomake
    Submit Form

Tallenna Muokkaus Viitteelle
    [Arguments]    ${viiteavain}
    Submit Form    /update_ref/${viiteavain}

Lisää Kirja
    [Documentation]    Lisää kirjan lomakkeella.
    [Arguments]    ${otsikko}=Clean Code    ${kirjoittaja}=Robert Martin    ${vuosi}=2008
    Lomake On Auki
    Täytä Kirjan Tiedot    ${otsikko}    ${kirjoittaja}    ${vuosi}    Prentice Hall
    Lähetä Lomake

Lisää Artikkeli
    [Documentation]    Lisää artikkelin lomakkeella.
    Lomake On Auki
    Täytä Artikkelin Tiedot    Extreme Apprenticeship    Arto Vihavainen    2011
    ...    Journal of Testing    12
    Lähetä Lomake

Tallennettuja Viitteitä Pitäisi Olla
    [Arguments]    ${määrä}
    Reference Count Should Be    ${määrä}

Lomakkeen Lähetys Pitäisi Epäonnistua
    Status Code Should Be    400
    Tallennettuja Viitteitä Pitäisi Olla    0
