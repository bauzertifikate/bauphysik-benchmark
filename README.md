# DIN/TS 18599 Benchmark — Offene Referenzgebäude

> **English summary:** Open, reproducible whole-building benchmarks for German building energy performance calculations under **DIN V 18599:2018-09 (GEG 2024)** and **DIN/TS 18599:2025-10 (GModG 2027)**, inspired by ASHRAE Standard 140 / BESTEST. Includes six fully specified buildings (4 residential, 2 non-residential), headline balance outputs, and a clause-level norm interpretation registry ([`AUSLEGUNGEN.md`](AUSLEGUNGEN.md)). Universities, research groups, and software vendors are invited to run the same buildings and submit comparative results via Pull Request or GitHub Issue.

**Ausgabe:** `0.1.0` (Stand: 18. Dezember 2026)  
**Web-Übersicht:** [bauzertifikate.de/benchmark](https://bauzertifikate.de/benchmark) · **Rechenkern-API:** [bauzertifikate.de/rechenkern](https://bauzertifikate.de/rechenkern) · **Offenes Gebäudedatenformat:** [bauzertifikate/bzf](https://github.com/bauzertifikate/bzf)

---

## Warum dieser Benchmark?

Die energetische Gebäudebilanzierung nach DIN/TS 18599 bildet die Grundlage für Energieausweise, Fördernachweise und Investitionsentscheidungen im Gebäudebestand. Gleichzeitig stehen mit dem Übergang von **DIN V 18599:2018-09 (GEG 2024)** auf **DIN/TS 18599:2025-10 (GModG 2027)** tiefgreifende Änderungen an Bezugsfläche ($A_N \to A_{NGF}$), Brennwertbezug ($H_i \to H_s$), Primärenergie- und CO₂-Faktoren sowie zahlreichen Anlagenmodellen an.

In der internationalen Bauphysik haben offene Vergleichsbenchmarks wie **ASHRAE Standard 140 (BESTEST)** gezeigt, wie wertvoll öffentlich nachvollziehbare Referenzgebäude sind: Wenn Hochschulen, Forschungseinrichtungen und Softwareanbieter dieselben vollständig beschriebenen Gebäude rechnen und ihre Ergebnisse nebeneinanderlegen, werden Unterschiede in Normauslegungen, Druckfehlern und Randbedingungen sichtbar – und lassen sich fachlich klären.

Dieses Repository ist unser offener Beitrag dazu:

1. **Sechs vollständig beschriebene Referenzgebäude** (vier Wohngebäude, zwei Nichtwohngebäude) ohne versteckte Eingaben – sowohl als menschenlesbare Baubeschreibung (`buildings/<id>/README.md`) als auch als strikt typisierte JSON-Eingabe (`buildings/<id>/input.json`).
2. **Direkter Vergleich beider Normausgaben** (`DIN V 18599:2018-09` vs. `DIN/TS 18599:2025-10`) an denselben vier Wohngebäuden.
3. **Öffentliches Auslegungsregister ([`AUSLEGUNGEN.md`](AUSLEGUNGEN.md))** mit dokumentierten Normunklarheiten, Druckfehlern und getroffenen Festlegungen – jeweils mit exaktem Verweis auf Teil, Abschnitt, Gleichung oder Tabelle.
4. **Offene Einladung zum Softwarevergleich ([`CONTRIBUTING.md`](CONTRIBUTING.md)):** Hochschulen, Lehrstühle und Hersteller anderer Berechnungsprogramme können eigene Ergebnisse als Pull Request oder Issue einreichen.

> **Transparenz zum Status:** Die hier veröffentlichten Ergebnisse stammen aus dem Bauzertifikate-Rechenkern in Version `1.15.0` (Referenzklima Potsdam, Status-Tag `status:pilot`; insbesondere die Bewertung von Nichtwohngebäuden gegen das Anlage-2-Referenzgebäude ist noch nicht unabhängig validiert). Alle Ergebnisse sind versioniert; jede fachlich begründete Korrektur wird öffentlich im Changelog dokumentiert.

---

## Ergebnisse im Überblick (Bauzertifikate Kernel `1.15.0`)

### Wohngebäude: GEG 2024 (`DIN V 18599:2018-09`) vs. GModG 2027 (`DIN/TS 18599:2025-10`)

| Gebäude | Recht / Norm | Bezugsfläche | $H_T'$ [W/(m²·K)] | $Q_{h,b}$ [kWh/a] | $q_e$ [kWh/(m²·a)] | $q_p$ [kWh/(m²·a)] | CO₂ [kg/(m²·a)] | Klasse |
|---|---|---:|---:|---:|---:|---:|---:|:---:|
| [**01-efh-1965-gas**](buildings/01-efh-1965-gas/)<br>EFH Bestand 1965, Gas-Brennwert | GEG 2024 (`2018-09`)<br>GModG 2027 (`2025-10`) | 192,0 m² ($A_N$)<br>150,0 m² ($A_{NGF}$) | 1,2475<br>1,2475 | 43.806,6<br>39.125,3 | 317,80<br>**430,80** | 354,47<br>**476,97** | 78,51<br>**102,31** | H<br>**H** |
| [**02-efh-1998-oel**](buildings/02-efh-1998-oel/)<br>EFH Bestand 1998, Öl-NT + Abluft | GEG 2024 (`2018-09`)<br>GModG 2027 (`2025-10`) | 166,4 m² ($A_N$)<br>140,0 m² ($A_{NGF}$) | 0,5802<br>0,5802 | 15.863,9<br>13.997,3 | 156,47<br>**192,43** | 176,01<br>**214,27** | 49,90<br>**58,29** | E<br>**F** |
| [**03-efh-2026-wp-pv**](buildings/03-efh-2026-wp-pv/)<br>EFH Neubau 2026, L/W-WP + WRG + PV | GEG 2024 (`2018-09`)<br>GModG 2027 (`2025-10`) | 179,2 m² ($A_N$)<br>160,0 m² ($A_{NGF}$) | 0,2734<br>0,2734 | 5.555,3<br>4.795,5 | 8,28<br>**6,93** | 14,91<br>**10,39** | 4,64<br>**0,69** | A+<br>**A+** |
| [**04-mfh-1978-fw-solar**](buildings/04-mfh-1978-fw-solar/)<br>MFH 1978 (6 WE), Fernwärme + Solar | GEG 2024 (`2018-09`)<br>GModG 2027 (`2025-10`) | 552,96 m² ($A_N$)<br>480,0 m² ($A_{NGF}$) | 0,4545<br>0,4545 | 38.014,3<br>37.491,4 | 101,73<br>**118,52** | 47,11<br>**54,59** | 18,69<br>**21,24** | D<br>**D** |

### Nichtwohngebäude: GModG 2027 (`DIN/TS 18599:2025-10`, Anlage 2 & Anlage 10a)

| Gebäude | Zonen | $A_{NGF}$ [m²] | $q_e$ [kWh/(m²·a)] | $q_p$ [kWh/(m²·a)] | $q_{p,ref}$ [kWh/(m²·a)] | $q_p / q_{p,ref}$ | CO₂ [kg/(m²·a)] | Klasse (Anl. 10a) |
|---|---|---:|---:|---:|---:|---:|---:|:---:|
| [**05-nwg-buero-gas**](buildings/05-nwg-buero-gas/)<br>Büro Bestand 2005, Gas-Brennwert | 1 (`einzelbuero`) | 400,0 | 156,05 | 178,28 | 100,40 | 1,7757 | 35,14 | **C** |
| [**06-nwg-buero-rlt-2z**](buildings/06-nwg-buero-rlt-2z/)<br>Verwaltung 2026, L/W-WP + RLT (WRG) | 2 (`einzelbuero`, `besprechung`) | 600,0 | 37,38 | 56,07 | 90,45 | 0,6199 | 3,74 | **A** |

Maschinenlesbare Tabellen: [`results/bauzertifikate-kernel-1.15.0/summary.csv`](results/bauzertifikate-kernel-1.15.0/summary.csv) und [`summary.json`](results/bauzertifikate-kernel-1.15.0/summary.json).

---

## Was aus diesen sechs Fällen sofort sichtbar wird

- **Fossiler Bestand rutscht rechnerisch nach oben:** Bei `01-efh-1965-gas` und `02-efh-1998-oel` führen der Wechsel der Bezugsfläche ($A_N \to A_{NGF}$) und die Umstellung auf Brennwert ($H_s$) zu deutlich höheren spezifischen End- und Primärenergiekennwerten – beim 1998er Öl-Einfamilienhaus verschiebt sich dadurch die Effizienzklasse von **E** auf **F**.
- **Wärmepumpe + PV gewinnen deutlich:** Bei `03-efh-2026-wp-pv` sinken der spezifische Primärenergiebedarf um rund 30 % und die CO₂-Emissionen um 85 %, getrieben durch den Strom-Primärenergiefaktor ($1{,}5$ statt $1{,}8$), den Strom-Emissionsfaktor ($100$ statt $560\text{ g/kWh}$) und die aktualisierte Wärmepumpen- und PV-Bilanzierung.
- **Normauslegungen machen den Unterschied:** Abweichungen zwischen Programmen entstehen selten an der einfachen Hüllflächensumme, sondern an Stellen, die die Norm offen lässt oder widersprüchlich druckt (etwa DIN/TS 18599-5 Gl. 93, Anhang B.3 oder Teil 1 9.3). Unsere Festlegungen stehen offen in [`AUSLEGUNGEN.md`](AUSLEGUNGEN.md).

---

## Repository-Struktur

```text
buildings/
  01-efh-1965-gas/          # Baubeschreibung (README.md) + API-Eingabe (input.json)
  02-efh-1998-oel/
  03-efh-2026-wp-pv/
  04-mfh-1978-fw-solar/
  05-nwg-buero-gas/
  06-nwg-buero-rlt-2z/
results/
  bauzertifikate-kernel-1.15.0/
    summary.csv             # Kompakte Jahresergebnisse aller 10 Rechenläufe
    summary.json            # Strukturierte Kennwerte inkl. Eingabe-Hashes und Tags
    <building-id>.json      # Kennwerte je Gebäude inkl. Energieträger-Aufteilung
AUSLEGUNGEN.md              # Dokumentierte Normunklarheiten, Druckfehler & Festlegungen
CONTRIBUTING.md             # Anleitung für Vergleichsergebnisse anderer Tools & Hochschulen
scripts/run_api.sh          # Reproduktion gegen die DIN/TS 18599 API
```

---

## Selbst nachrechnen (per API oder eigenem Programm)

Jedes Gebäude lässt sich entweder anhand seiner Baubeschreibung in jeder DIN-18599-Software (z. B. IBP 18599, Hottgenroth, EVEBI, BKI, Hochschulskripte) nachbilden oder direkt gegen die [Bauzertifikate DIN/TS 18599 API](https://bauzertifikate.de/rechenkern) reproduzieren:

```bash
export BZ_API_KEY="eak_…"
./scripts/run_api.sh
```

Den kostenlosen Beta-API-Schlüssel (1.000 Berechnungen/Monat) gibt es unter [bauzertifikate.de/docs/schnellstart](https://bauzertifikate.de/docs/schnellstart). Für offene Gebäudeprojekte über den gesamten Lebenszyklus pflegen wir zudem das offene JSON-Gebäudedatenformat [BZF](https://github.com/bauzertifikate/bzf).

---

## Mitwirken & Austausch

Rückmeldungen von Hochschulen, Forschungsinstituten, Normungsgremien und anderen Softwarehäusern sind ausdrücklich willkommen:

- **Vergleichsergebnisse einreichen:** Siehe [`CONTRIBUTING.md`](CONTRIBUTING.md) für das schlanke JSON/CSV-Format unter `results/<tool>-<version>/`.
- **Normauslegung diskutieren:** Eröffnen Sie ein GitHub Issue mit Verweis auf den Eintrag in [`AUSLEGUNGEN.md`](AUSLEGUNGEN.md) (z. B. `A-01` bis `A-10`).
- **Direkter Kontakt:** [service@mail.bauzertifikate.de](mailto:service@mail.bauzertifikate.de) · [bauzertifikate.de/grundlagen](https://bauzertifikate.de/grundlagen)

## Lizenz

Siehe [`LICENSE`](LICENSE): Gebäudedaten und Ergebnistabellen stehen unter **CC0 1.0**, Dokumentation und Auslegungsregister unter **CC BY 4.0**, Skripte unter **Apache-2.0 OR MIT**.
