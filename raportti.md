# Miniprojektin raportti, ryhmä 1

Ohjelmistotuotanto 2026

**Ryhmän jäsenet:** Netta Repo, Kaisa Reini, Jukka Hintikka, Thomas Rickström, Tuukka Tornikoski, Jules Kuortti

Teimme lokaalin selainsovelluksen BibTeX-lähdeviitteiden hallintaan LaTeX-dokumentteja varten. Sovelluksella voi lisätä, muokata, poistaa, listata, hakea ja lajitella viitteitä sekä viedä ja tuoda BibTeX-tiedostoja.

## Ongelmat sprinteittäin

**Sprintti 0 ja 1.** Alussa teknisellä puolella aikaa meni yllättävän paljon CI:n pystyttämiseen ja pieniin asioihin, kuten Windowsin rivinvaihtoihin ja pylintin huomautuksiin. Listauksen testit jäivät sprintin loppuun, joten se story ei ollut DoD:n mukaan valmis ensimmäisessä katselmoinnissa. Burndownista näkyi, että suuri osa työstä tehtiin viikon lopussa. 

**Sprintti 2.** Robot Framework oli kaikille uusi, ja sen opetteluun meni enemmän aikaa kuin arvioimme. Viitteen poisto jouduttiin toteuttamaan uudelleen toisella tavalla. Codecovin käyttöönotto vaati repositorion omistajan lisäämään tokenin, joten tehtävä riippui yhdestä ihmisestä.

**Sprintti 3.** Main-branch hajosi kerran, kun yhdistimme pull requestin ennen kuin CI oli vihreä. Virhe oli yksi puuttuva rivi HTML-pohjassa, ja se korjattiin muutamassa minuutissa. 

## Mikä sujui hyvin

- Pull requestit ja katselmointi ennen mainiin yhdistämistä toimivat koko projektin ajan.
- Jokaisella taskilla oli tekijä, joten työnjako oli selvä.
- Notes-välilehti, johon kirjasimme avoimet kysymykset ja päätökset, auttoi pysymään samalla sivulla.
- CI huomasi virheet heti, ja lopussa Robot-testit kattoivat kaikki user storyt.
- Kommunikointi Telegramissa toimi, ja kaikkiin viesteihin vastattiin tai vähintään reagoitiin.
- Tapaamisissa kaikki saivat kertoa mielipiteensä ja sanoa, mitä tehtäviä haluaisivat tehdä.

## Mitä parantaisimme

- Testit tehdään samaan pull requestiin kuin koodi, eikä niitä jätetä omaksi taskikseen sprintin loppuun.
- Kaikki taskit arvioidaan sprintin suunnittelussa.
- CI, Robot-testit ja muu infra laitetaan kuntoon heti sprintin alussa.
- Pull requestia ei yhdistetä, ennen kuin CI on vihreä.
- Pienempiä pull requesteja, koska ne on helpompi tarkastaa.
- Huomasimme aikataulutuksen tärkeyden ja että se kannattaa tehdä ajoissa, siitäkin huolimatta että sovitus muuhun elämään (toiset kurssit ym) voi olla vaikeaa

## Mitä opimme

Opimme, miten Scrum toimii käytännössä: user storyt, sprintin suunnittelu, burndown, katselmointi ja retrospektiivi. Teknisesti opimme työskentelemään gitin branchien ja pull requestien kanssa, rakentamaan CI:n GitHub Actionsilla ja kirjoittamaan hyväksymistestejä Robot Frameworkilla. Myös testikattavuuden seuraaminen Codecovilla oli monelle uutta.

Olisimme halunneet oppia enemmän sovelluksen viemisestä verkkoon.

Turhalta tuntui välillä tuntien päivittäminen burndowniin, kun taskit olivat pieniä. Lopussa siitä kuitenkin näki hyvin, missä kohtaa työ oli kasautunut viikon loppuun.

Viikon mittainen sprintti on todella tiukka, varsinkin jos oletettaisiin että la-su ei tarvitse vastata viesteihin.

## Asiakkaan kanssa toimiminen

Opimme, että asiakas ei aina tiedä mitä tarkalleen haluaa tilattavalta työltä ja saattaa olla vastaanottavainen kaikkiin ideoihin mitä tarjotaan. Asiakkaan kanssa toimiminen helpottuu, jos hänestä saadaan tiristettyä konkreettisia toiveita ja jopa kritiikkiä.
