# Offene Bauphysik-Benchmarks (`bauphysik-benchmark`)

> **English summary:** Open, reproducible building-physics benchmarks for German & European standards, computed with Bauzertifikate’s deterministic Rust/WASM kernel (`1.15.0`) and inspired by ASHRAE Standard 140 / BESTEST:
> 1. **Energy Balance** (`DIN V 18599:2018-09` / GEG 2024 vs. `DIN/TS 18599:2025-10` / GModG 2027) — 6 whole buildings (10 runs)
> 2. **Room-by-Room Heat Load** (`DIN EN 12831-1:2017-09` + `DIN/TS 12831-1:2020-04`) — 3 reference houses (4 runs)
> 3. **2D & 3D Thermal Bridges & U-Values** (`DIN EN ISO 10211:2018-03` Annex C Cases 1–4, `DIN EN ISO 6946:2018-03`, `DIN EN ISO 10077-1:2020-10`)
> 4. **Summer Thermal Protection** (`DIN 4108-2:2026-05` Section 8) — 6 room cases covering climate regions A/B/C, skip routes `a`/`b`, and `S1`–`S6`
>
> Includes a clause-level norm interpretation & errata registry ([`AUSLEGUNGEN.md`](AUSLEGUNGEN.md)). Universities, research institutes, and software vendors are invited to submit comparative results via Pull Request or GitHub Issue.

**Ausgabe:** `0.2.1` (Stand: 26. Dezember 2026; Fälle und Ergebnisse unverändert seit `0.2.0`)  
**Zitieren:** DOI [10.5281/zenodo.25658851](https://doi.org/10.5281/zenodo.25658851) für alle Ausgaben, dazu die verwendete Ausgabe nennen ([`CITATION.cff`](CITATION.cff))  
**Web-Übersicht:** [bauzertifikate.de/benchmark](https://bauzertifikate.de/benchmark) · **Rechenkern-API:** [bauzertifikate.de/rechenkern](https://bauzertifikate.de/rechenkern) · **Offenes Gebäudedatenformat:** [bauzertifikate/bzf](https://github.com/bauzertifikate/bzf)

---

## Die vier Benchmark-Module im Überblick

| Modul | Norm(en) & Ausgabe | Umfang | Einstieg |
|---|---|---|---|
| **1. Energiebilanz** | `DIN/TS 18599:2025-10` (GModG 2027)<br>`DIN V 18599:2018-09` (GEG 2024) | 6 Referenzgebäude (4 WG unter beiden Rechten + 2 NWG mit Anlage-2-Referenzgebäude) | [`buildings/`](buildings/) · [`results/`](results/bauzertifikate-kernel-1.15.0/summary.csv) |
| **2. Raumweise Heizlast** | `DIN EN 12831-1:2017-09`<br>`DIN/TS 12831-1:2020-04` | 3 Referenzhäuser (4 Rechenläufe: Bestand Tab. 5 vs. Kaltraum, Neubau WRG, MFH 2 WE `iaBE`) | [`din12831/README.md`](din12831/README.md) · [`summary.csv`](din12831/summary.csv) |
| **3. Wärmebrücken & U-Werte** | `DIN EN ISO 10211:2018-03` (Anh. C)<br>`DIN EN ISO 6946:2018-03`<br>`DIN EN ISO 10077-1:2020-10` | Alle 4 amtlichen 2D/3D-Referenzfälle (bis 511.560 Zellen), 4 opake Aufbauten (inkl. inhomogen 6.7.2), 3 Fenster/Türen | [`iso10211-uvalues/README.md`](iso10211-uvalues/README.md) · [`summary.json`](iso10211-uvalues/summary.json) |
| **4. Sommerlicher Wärmeschutz** | `DIN 4108-2:2026-05` Abschn. 8 | 6 Raumfälle (Klimaregionen A/B/C, Wohnen & Büro, Verzichtsrouten `a`/`b`, $S_1$–$S_6$, Simulation) | [`din4108-2/README.md`](din4108-2/README.md) · [`summary.csv`](din4108-2/summary.csv) |
| **Auslegungsregister** | Alle vier Normfamilien | 19 dokumentierte Normunklarheiten, Druckfehler & Festlegungen (`A-01`–`D-04`) | [`AUSLEGUNGEN.md`](AUSLEGUNGEN.md) |

---

## Kernergebnisse (Bauzertifikate Rust-Kernel `1.15.0`)

### 1. Energiebilanz: GEG 2024 (`DIN V 18599:2018-09`) vs. GModG 2027 (`DIN/TS 18599:2025-10`)

| Gebäude | Recht / Norm | Bezugsfläche | $H_T'$ [W/(m²·K)] | $Q_{h,b}$ [kWh/a] | $q_e$ [kWh/(m²·a)] | $q_p$ [kWh/(m²·a)] | CO₂ [kg/(m²·a)] | Klasse |
|---|---|---:|---:|---:|---:|---:|---:|:---:|
| [**01-efh-1965-gas**](buildings/01-efh-1965-gas/) (EFH 1965, Gas-BW) | GEG 2024<br>GModG 2027 | 192,0 m² ($A_N$)<br>150,0 m² ($A_{NGF}$) | 1,2475<br>1,2475 | 43.806,6<br>39.125,3 | 317,80<br>**430,80** | 354,47<br>**476,97** | 78,51<br>**102,31** | H<br>**H** |
| [**02-efh-1998-oel**](buildings/02-efh-1998-oel/) (EFH 1998, Öl-NT) | GEG 2024<br>GModG 2027 | 166,4 m² ($A_N$)<br>140,0 m² ($A_{NGF}$) | 0,5802<br>0,5802 | 15.863,9<br>13.997,3 | 156,47<br>**192,43** | 176,01<br>**214,27** | 49,90<br>**58,29** | E<br>**F** |
| [**03-efh-2026-wp-pv**](buildings/03-efh-2026-wp-pv/) (EFH 2026, WP + PV) | GEG 2024<br>GModG 2027 | 179,2 m² ($A_N$)<br>160,0 m² ($A_{NGF}$) | 0,2734<br>0,2734 | 5.555,3<br>4.795,5 | 8,28<br>**6,93** | 14,91<br>**10,39** | 4,64<br>**0,69** | A+<br>**A+** |
| [**04-mfh-1978-fw-solar**](buildings/04-mfh-1978-fw-solar/) (MFH 1978, FW + Solar) | GEG 2024<br>GModG 2027 | 552,96 m² ($A_N$)<br>480,0 m² ($A_{NGF}$) | 0,4545<br>0,4545 | 38.014,3<br>37.491,4 | 101,73<br>**118,52** | 47,11<br>**54,59** | 18,69<br>**21,24** | D<br>**D** |

**Nichtwohngebäude (`DIN/TS 18599:2025-10`, Anlage 2 & 10a):**
- [**05-nwg-buero-gas**](buildings/05-nwg-buero-gas/) (1 Zone Einzelbüro, 400 m²): $q_e = 156{,}05$, $q_p = 178{,}28$ vs. $q_{p,\text{ref}} = 100{,}40\text{ kWh/(m}^2\cdot\text{a)}$ (`1,7757`, Klasse **C**)
- [**06-nwg-buero-rlt-2z**](buildings/06-nwg-buero-rlt-2z/) (2 Zonen Büro + Besprechung, 600 m², WP + RLT): $q_e = 37{,}38$, $q_p = 56{,}07$ vs. $q_{p,\text{ref}} = 90{,}45\text{ kWh/(m}^2\cdot\text{a)}$ (`0,6199`, Klasse **A**)

### 2. Raumweise Heizlast (`DIN EN 12831-1` / `DIN/TS 12831-1:2020-04`)

| Fall | Gebäude & Modellierung ($\theta_{e,0} = -12{,}0\text{ °C}$) | $\Phi_T$ [W] | $\Phi_V$ [W] | **Gebäude $\Phi_{HL}$ [W]** | Summe WE [W] |
|---|---|---:|---:|---:|---:|
| `HL-01a` | EFH Bestand 1965 (6 Räume) — DIN/TS Tabelle 5 ($f_1 = 0{,}50 / 0{,}80$) | 8.279,5 | 1.007,1 | **9.286,6** | 9.286,6 |
| `HL-01b` | EFH Bestand 1965 — Sensitivität: Kaltraum-Temp. (Keller 8 °C / Dach 0 °C) | 9.395,2 | 1.007,1 | **10.402,3** | 10.402,3 |
| `HL-02` | EFH Neubau 2026 (6 Räume) — Bodenplatte $U_{\text{equiv}}$ + WRG 80 % + $n_{50} = 1{,}0$ | 2.335,6 | 432,7 | **2.768,3** | 2.768,3 |
| `HL-03` | MFH Ausschnitt (2 WE, 4 Räume) — Trennwand `iaBE` + Treppenhaus | 2.391,8 | 827,4 | **3.219,3** | 3.360,0 |

Vollständige Raumtabellen und JSON-Eingaben: [`din12831/README.md`](din12831/README.md).

### 3. Numerische Wärmebrücken (`DIN EN ISO 10211:2018-03` Anhang C) & U-Werte

| ISO-10211-Referenzfall | Dim. | Zellen | Max. Temp.-Abweichung | Wärmestrom-Abweichung | Normgrenze | Residuum |
|---|---|---:|---:|---:|---|---:|
| **Fall 1** (Säule, 28 Punkte) | 2D | 3.200 | **0,0022 K** (analyt.) | — | ≤ 0,1 K | — |
| **Fall 2** (Beton/Holz/Dämmung/Alu) | 2D | 43.818 | **0,0387 K** | **0,0077 W/m** (`9,4923` vs. `9,50`) | ≤ 0,1 K / ≤ 0,1 W/m | `4,5e-10` |
| **Fall 3** (3D-Balkon-Ecke, 3 Umg.) | 3D | 404.796 | **0,0108 K** | **0,155 %** (`60,05` vs. `59,98` W) | ≤ 0,1 K / ≤ 1,0 % | `1,7e-11` |
| **Fall 4** (3D-Stahlstab in Dämmung) | 3D | 511.560 | **0,0018 K** | **0,100 %** (`0,5405` vs. `0,540` W) | ≤ 0,005 K / ≤ 1,0 % | `2,0e-12` |

Ergänzend 4 opake Bauteile nach `DIN EN ISO 6946:2018-03` (`U = 0,1058–0,2316 W/(m²·K)`, inkl. inhomogener Holzständerwand 6.7.2) und 3 Fenster/Türen nach `DIN EN ISO 10077-1:2020-10` (`U_W = 0,8073–1,3596 W/(m²·K)`): [`iso10211-uvalues/README.md`](iso10211-uvalues/README.md).

### 4. Sommerlicher Wärmeschutz (`DIN 4108-2:2026-05` Abschn. 8)

| Fall | Raum & Klimaregion | $f_{W,g}$ | **$S_{\text{vorh}}$** | **$S_{\text{zul}}$** | Ergebnis |
|---|---|---:|---:|---:|---|
| `SW-01a` | Wohnzimmer Süd/West (Region B, schwer) — ohne Sonnenschutz | 22,0 % | **0,1320** | **0,1222** | Nicht erfüllt |
| `SW-01b` | Wohnzimmer Süd/West (Region B, schwer) — weißer Außenrollladen | 22,0 % | **0,0185** | **0,1222** | Verzichtsroute b (erfüllt) |
| `SW-02` | Schlafzimmer Ost (Region A, leicht) | 8,9 % | **0,0471** | **0,1375** | Verzichtsroute a (`< 10 %`) |
| `SW-03` | Dachstudio Süd + 35°-Dachfenster (Region C, SSG + Markise) | 19,3 % | **0,0117** | **0,0946** | Verzichtsroute b (erfüllt) |
| `SW-04` | Einzelbüro NWG (Region C, mittel, hohe Nachtlüftung, pass. Kühlung) | 26,7 % | **0,0821** | **0,2092** | Erfüllt ($S_1$–$S_6$ aktiv) |
| `SW-05` | Glasfassaden-Büro SW (Region C, Innen-Blendschutz) | 62,0 % | **0,1876** | **−0,0353** | Simulation 8.5 (`27 °C / 500 Kh/a`) |

Alle 6 Raumfälle und JSON-Eingaben: [`din4108-2/README.md`](din4108-2/README.md).

---

## Warum wir das veröffentlichen (und was bewusst privat bleibt)

Nach dem Vorbild von **ASHRAE Standard 140 (BESTEST)** veröffentlichen wir vollständig spezifizierte Referenzfälle, reproduzierbare Jahressummen bzw. Raum- und Bauteilkennwerte sowie ein offenes Auslegungsregister ([`AUSLEGUNGEN.md`](AUSLEGUNGEN.md)). So können Hochschulen, Forschungsinstitute und Softwarehersteller dieselben Fälle gegenrechnen und Normauslegungen sachlich klären. Interne Regressionstests, umfangreiche Variantenmatrizen und der Rust-Rechenkern selbst bleiben proprietär.

> **Transparenz zum Status:** Alle Ergebnisse stammen aus dem Bauzertifikate-Rechenkern `1.15.0` (Referenzklima Potsdam, Status-Tag `status:pilot`; insbesondere die NWG-Bewertung gegen das Anlage-2-Referenzgebäude ist noch nicht unabhängig validiert). Jede fachlich begründete Korrektur wird versioniert dokumentiert.

## Selbst nachrechnen & Mitwirken

- **Live per API reproduzieren (DIN/TS 18599, ISO 6946, ISO 10077-1):** `./scripts/run_api.sh` (kostenloser Beta-Schlüssel unter [bauzertifikate.de/docs/schnellstart](https://bauzertifikate.de/docs/schnellstart))
- **Eigene Ergebnisse einreichen:** Siehe [`CONTRIBUTING.md`](CONTRIBUTING.md) für Pull Requests oder GitHub Issues.
- **Kontakt:** [service@mail.bauzertifikate.de](mailto:service@mail.bauzertifikate.de) · [bauzertifikate.de/benchmark](https://bauzertifikate.de/benchmark)

## Lizenz

Siehe [`LICENSE`](LICENSE): Eingabedateien und Ergebnistabellen unter **CC0 1.0**, Dokumentation und Auslegungsregister unter **CC BY 4.0**, Skripte unter **Apache-2.0 OR MIT**.
