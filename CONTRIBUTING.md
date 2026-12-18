# Mitwirken: Vergleichsergebnisse und Diskussion

Dieses Repository lebt vom offenen fachlichen Vergleich zwischen Hochschulen, Forschungsinstituten, Normungsgremien und Softwareanbietern über alle vier Benchmark-Module hinweg:

- **Modul 1 (`buildings/`):** `DIN V 18599:2018-09` & `DIN/TS 18599:2025-10`
- **Modul 2 (`din12831/`):** `DIN EN 12831-1:2017-09` & `DIN/TS 12831-1:2020-04`
- **Modul 3 (`iso10211-uvalues/`):** `DIN EN ISO 10211:2018-03`, `DIN EN ISO 6946:2018-03`, `DIN EN ISO 10077-1:2020-10`
- **Modul 4 (`din4108-2/`):** `DIN 4108-2:2026-05`

## 1. Eigene Berechnungsergebnisse einreichen

Wenn Sie Fälle eines oder mehrerer Module mit einem anderen Programm gerechnet haben (z. B. IBP 18599, Hottgenroth, EVEBI, BKI, ZUB Helena, mh-software, Solar-Computer, Dendrit, Flixo, Therm, PSI-Therm, Ubakus, WUFI, EnergyPlus oder eigene Hochschulskripte), reichen Sie Ihre Ergebnisse per **Pull Request** oder **GitHub Issue** ein.

### Ablageort für Pull Requests

```text
results/<tool>-<version>/
  README.md               # Tool, exakte Version, Betriebssystem, besondere Eingabeentscheidungen
  din18599.csv            # optional: gleiches Spaltenformat wie results/bauzertifikate-kernel-1.15.0/summary.csv
  din12831.csv            # optional: gleiches Spaltenformat wie din12831/summary.csv
  din4108-2.csv           # optional: gleiches Spaltenformat wie din4108-2/summary.csv
  iso10211-uvalues.json   # optional: Vergleichswerte zu ISO 10211 / 6946 / 10077-1
```

### Kein Git-Workflow nötig?

Ein **GitHub Issue** mit kopierter Tabelle oder angehängter CSV-Datei reicht völlig aus – wir pflegen die Datei gern für Sie ein.

## 2. Normauslegungen und Abweichungen diskutieren

Eröffnen Sie ein **GitHub Issue** mit Fall-ID (`01-efh-1965-gas`, `HL-01a`, `ISO10211-C3`, `U-02`, `SW-04` …) bzw. Auslegungs-ID (`A-01`–`D-04`). Führt eine Rückmeldung zu einer Korrektur in unserem Rechenkern, dokumentieren wir sie transparent mit neuer Kernel-Version.

## 3. Vertraulichkeit und Rechte

- Bitte keine realen Kundendaten und keine urheberrechtlich geschützten Normseiten oder vollständigen Normtabellen hochladen – Verweise auf Teil, Abschnitt, Gleichung und Tabelle genügen.
- Mit einem Pull Request stellen Sie Ergebnistabellen unter **CC0 1.0** und Erläuterungstexte unter **CC BY 4.0** bereit (siehe [`LICENSE`](LICENSE)).

## Kontakt

Fragen zu Hochschulkooperationen, Abschlussarbeiten oder kostenlosen Forschungs-API-Zugängen: [service@mail.bauzertifikate.de](mailto:service@mail.bauzertifikate.de).
