# Ohjelmistotuotannon(JYU) 2026 kurssin miniprojekti ryhmä 1

[![CI](https://github.com/kaipiip/ohtu_ryhma1/actions/workflows/ci.yml/badge.svg)](https://github.com/kaipiip/ohtu_ryhma1/actions)

[![codecov](https://codecov.io/gh/kaipiip/ohtu_ryhma1/graph/badge.svg)](https://app.codecov.io/gh/kaipiip/ohtu_ryhma1)

### Lokaali selainsovellus lähdeviitteiden hallintaan LaTeX:illa.  
Käyttäjä voi tallentaa itselleen lähdeviitteitä selaimessa toimivalla lomakkeella. Viitteistä generoidaan LaTeX-dokumenttiin sopiva BibTeX-muotoinen tiedosto sekä listataan sivulle normaali luettavissa oleva lähdeluettelo.  

[Backlog](https://docs.google.com/spreadsheets/d/1NC18eR8eowJH83STexgb_yyQtPaERxYVcjvT9R7wCc0/edit?usp=sharing)

Lisenssi: [MIT](LICENSE.txt)

## Definition of Done
User story on valmis, kun:
- hyväksymiskriteerit täyttyvät
- toiminnallisuudella on yksikkötestit, ja CI on vihreä
- koodi läpäisee pylintin
- muutos on katselmoitu pull requestissa ja yhdistetty mainiin

## Hyväksymiskriteerit

User storyjen hyväksymiskriteerit on kirjattu Robot Framework -syntaksilla ja ne ajetaan automaattisesti:

- [Viitteen lisäys lomakkeella](src/tests/viitteen_lisays.robot)
- [Viitteiden listaus luettavassa muodossa](src/tests/viitteiden_listaus.robot)
- [BibTeX-tiedoston luonti](src/tests/bibtex_tiedosto.robot)
- [Viitteen muokkaus ja poisto](src/tests/viitteen_muokkaus_ja_poisto.robot)
- [BibTeX-tiedoston tuonti](src/tests/bibtex_tuonti.robot)
- [Viitelistan lajittelu ja haku](src/tests/viitteiden_lajittelu_ja_haku.robot)

Ajo: `uv run robot src/tests` (tulokset tulevat tiedostoon `report.html`).

## Asennus ja käyttö
1. Kloonaa repositorio ja siirry projektikansioon
2. Asenna riippuvuudet: `uv sync`
3. Käynnistä sovellus: `uv run python src/main.py`
4. Avaa selaimessa http://127.0.0.1:5000

## Päätös raportti

Raportti: [Projektin raportti](raportti.md)
