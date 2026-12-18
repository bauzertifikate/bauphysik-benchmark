# Modul 2: Raumweise Heizlast (`DIN EN 12831-1:2017-09` + `DIN/TS 12831-1:2020-04`)

Vier vollständig beschriebene Rechenläufe an drei fiktiven Gebäuden (Norm-Außentemperatur $\theta_{e,0} = -12{,}0\text{ °C}$, Jahresmittel $9{,}0\text{ °C}$, Potsdam) nach dem Standardverfahren der DIN EN 12831-1 mit den nationalen Regeln der DIN/TS 12831-1:2020-04.

## Ergebnisse im Überblick (Bauzertifikate Kernel `1.15.0`)

| Fall | Beschreibung | $\Phi_T$ [W] | $\Phi_V$ [W] | **Gebäude-Heizlast $\Phi_{HL}$ [W]** | Summe WE [W] | Datei |
|---|---|---:|---:|---:|---:|---|
| `HL-01a-efh-1965-ts` | EFH Bestand 1965 — DIN/TS Tabelle 5 (Keller f1=0,50 / Dach f1=0,80) | 8.279,5 | 1.007,1 | **9.286,6** | 9.286,6 | [`HL-01a-efh-1965-ts.json`](cases/HL-01a-efh-1965-ts.json) |
| `HL-01b-efh-1965-kalt` | EFH Bestand 1965 — Sensitivität: bekannte Raumtemperaturen (Keller 8 °C / Dach 0 °C) | 9.395,2 | 1.007,1 | **10.402,3** | 10.402,3 | [`HL-01b-efh-1965-kalt.json`](cases/HL-01b-efh-1965-kalt.json) |
| `HL-02-efh-2026-wrg` | EFH Neubau 2026 — Bodenplatte (U_equiv) + WRG (η = 80 %) + n50 = 1,0 h⁻¹ | 2.335,6 | 432,7 | **2.768,3** | 2.768,3 | [`HL-02-efh-2026-wrg.json`](cases/HL-02-efh-2026-wrg.json) |
| `HL-03-mfh-2we` | MFH Ausschnitt (2 WE) — Wohnungstrennwand (iaBE) + Treppenhaus + Bad-Wärmeaustausch | 2.391,8 | 827,4 | **3.219,3** | 3.360,0 | [`HL-03-mfh-2we.json`](cases/HL-03-mfh-2we.json) |

## Fachliche Befunde für den Softwarevergleich

1. **Unbeheizte Nebenräume (`HL-01a` vs. `HL-01b`):** Beim identischen 1965er Einfamilienhaus erhöht der Wechsel von DIN/TS-Tabelle-5-Faktoren ($f_1 = 0{,}50$ Keller / $0{,}80$ Dachraum) auf explizite kalte Raumtemperaturen (Keller 8 °C / Dachraum 0 °C) die Gebäudeheizlast um **+1.115,7 W (+12,0 %)**. Bei dicht gedämmten Gebäuden mit kalten Dachräumen/Kellern kann die Wahl zwischen Tabelle-5-Grenzflächen und eigener Raumzone über 40 % Unterschied ausmachen – direkt relevant für die Auslegung von Wärmepumpen.
2. **Neubau mit Bodenplatte & WRG (`HL-02`):** Zeigt das Zusammenspiel aus $U_{\text{equiv}}$ gegen Erdreich (TS Gl. 3 / Tab. 3), gemessenem $n_{50} = 1{,}0\text{ h}^{-1}$ und kontrollierter Lüftung mit 80 % WRG → kompakte Gebäudeheizlast **2.768,3 W** (18,5 W/m²).
3. **Nutzungseinheiten vs. Gebäude (`HL-03`):** Im 2-WE-Mehrfamilienhaus liegt die Summe der Nutzungseinheiten (**3.360,0 W**) exakt um **140,7 W** über der Gebäudeheizlast (**3.219,3 W**), weil der Wärmeaustausch über die Wohnungstrennwand (`iaBE`, je 70,4 W) in jeder Nutzungseinheit berücksichtigt wird, in der Gebäudeheizlast aber entfällt – während der interne Austausch Bad ↔ Wohnen (`ia`, ±62,4 W) sich bereits innerhalb der Wohnung aufhebt.

## Raumweise Ergebnisse

### `HL-01a-efh-1965-ts` — EFH Bestand 1965 — DIN/TS Tabelle 5 (Keller f1=0,50 / Dach f1=0,80)

| WE | Raum | $\theta_{\text{int}}$ [°C] | $\Phi_T$ [W] | davon `ia` / `iaBE` [W] | $\Phi_V$ [W] | **$\Phi_{HL,i}$ [W]** | Spez. [W/m²] |
|---|---|---:|---:|---:|---:|---:|---:|
| `WE1` | Wohnzimmer | 20 | 2.236,8 | 0,0 / 0,0 | 509,2 | **2.746,0** | 76,3 |
| `WE1` | Küche | 20 | 1.156,8 | 0,0 / 0,0 | 228,5 | **1.385,3** | 86,6 |
| `WE1` | Flur EG | 20 | 729,6 | 0,0 / 0,0 | 254,6 | **984,2** | 54,7 |
| `WE1` | Schlafzimmer | 20 | 1.575,7 | -74,9 / 0,0 | 396,0 | **1.971,7** | 70,4 |
| `WE1` | Kinderzimmer | 20 | 1.444,5 | 0,0 / 0,0 | 339,5 | **1.783,9** | 74,3 |
| `WE1` | Badezimmer | 24 | 1.136,2 | 74,9 / 0,0 | 286,4 | **1.422,6** | 79,0 |

### `HL-01b-efh-1965-kalt` — EFH Bestand 1965 — Sensitivität: bekannte Raumtemperaturen (Keller 8 °C / Dach 0 °C)

| WE | Raum | $\theta_{\text{int}}$ [°C] | $\Phi_T$ [W] | davon `ia` / `iaBE` [W] | $\Phi_V$ [W] | **$\Phi_{HL,i}$ [W]** | Spez. [W/m²] |
|---|---|---:|---:|---:|---:|---:|---:|
| `WE1` | Wohnzimmer | 20 | 2.395,2 | 0,0 / 0,0 | 509,2 | **2.904,4** | 80,7 |
| `WE1` | Küche | 20 | 1.227,2 | 0,0 / 0,0 | 228,5 | **1.455,7** | 91,0 |
| `WE1` | Flur EG | 20 | 808,8 | 0,0 / 0,0 | 254,6 | **1.063,4** | 59,1 |
| `WE1` | Schlafzimmer | 20 | 1.880,3 | -74,9 / 0,0 | 396,0 | **2.276,4** | 81,3 |
| `WE1` | Kinderzimmer | 20 | 1.705,6 | 0,0 / 0,0 | 339,5 | **2.045,1** | 85,2 |
| `WE1` | Badezimmer | 24 | 1.378,1 | 74,9 / 0,0 | 286,4 | **1.664,5** | 92,5 |

### `HL-02-efh-2026-wrg` — EFH Neubau 2026 — Bodenplatte (U_equiv) + WRG (η = 80 %) + n50 = 1,0 h⁻¹

| WE | Raum | $\theta_{\text{int}}$ [°C] | $\Phi_T$ [W] | davon `ia` / `iaBE` [W] | $\Phi_V$ [W] | **$\Phi_{HL,i}$ [W]** | Spez. [W/m²] |
|---|---|---:|---:|---:|---:|---:|---:|
| `WE1` | Wohnen / Essen | 20 | 655,8 | 0,0 / 0,0 | 172,0 | **827,8** | 19,7 |
| `WE1` | Küche | 20 | 241,4 | 0,0 / 0,0 | 36,9 | **278,3** | 17,4 |
| `WE1` | Diele / HWR | 20 | 192,9 | 0,0 / 0,0 | 81,9 | **274,7** | 16,2 |
| `WE1` | Schlafzimmer | 20 | 438,2 | -63,6 / 0,0 | 183,3 | **621,4** | 20,7 |
| `WE1` | Kind / Arbeiten | 20 | 443,8 | 0,0 / 0,0 | 163,8 | **607,6** | 22,5 |
| `WE1` | Badezimmer | 24 | 363,5 | 63,6 / 0,0 | 77,6 | **441,0** | 24,5 |

### `HL-03-mfh-2we` — MFH Ausschnitt (2 WE) — Wohnungstrennwand (iaBE) + Treppenhaus + Bad-Wärmeaustausch

| WE | Raum | $\theta_{\text{int}}$ [°C] | $\Phi_T$ [W] | davon `ia` / `iaBE` [W] | $\Phi_V$ [W] | **$\Phi_{HL,i}$ [W]** | Spez. [W/m²] |
|---|---|---:|---:|---:|---:|---:|---:|
| `WE-Nord` | WE Nord — Wohnen | 20 | 953,9 | -62,4 / 70,4 | 636,5 | **1.590,4** | 35,3 |
| `WE-Nord` | WE Nord — Bad | 24 | 267,6 | 62,4 / 0,0 | 190,9 | **458,5** | 38,2 |
| `WE-Sued` | WE Süd — Wohnen | 20 | 1.043,5 | -62,4 / 70,4 | 636,5 | **1.680,0** | 37,3 |
| `WE-Sued` | WE Süd — Bad | 24 | 267,6 | 62,4 / 0,0 | 190,9 | **458,5** | 38,2 |

