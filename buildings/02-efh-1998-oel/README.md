# 02-efh-1998-oel: EFH Bestand 1998 — Öl-Niedertemperaturkessel + Abluft

**Kategorie:** Wohngebäude (1 Zone, 1 WE)  
**Normausgaben im Benchmark:** DIN/TS 18599:2025-10 (GModG 2027), DIN V 18599:2018-09 (GEG 2024)  
**API-Methode:** `din18599.run`  
**Eingabe-Datei:** [`input.json`](input.json)

Einfamilienhaus auf WSchV-95-Niveau mit ausgebautem Steildach und Bodenplatte gegen Erdreich. Öl-Niedertemperaturkessel (1998, 18 kW, beheizt), 70/55 °C Heizkörper, zentrale Warmwasserbereitung ohne Zirkulation, mechanische Abluftanlage.

> **Warum dieser Fall im Benchmark ist:** Demonstriert einen realen Klassensprung durch die Umstellung: Klasse E unter GEG 2024 (156,5 kWh/(m²·a)) gegenüber Klasse F unter GModG 2027 (192,4 kWh/(m²·a)).

## 1. Geometrie und Zonen

| Kennwert | Wert |
|---|---|
| Baujahr | 1998 |
| Beheiztes Bruttovolumen $V_e$ | 520,0 m³ |
| Vollgeschosse × Geschosshöhe | 2 × 2,88 m |
| Grundriss (Länge × Breite) | 9,5 m × 9,5 m |
| Wohneinheiten | 1 |
| Wärmebrückenzuschlag $\Delta U_{WB}$ | Standardwert (0,10 W/(m²·K)) |
| Luftdichtheit | ohne Dichtheitsprüfung (Norm-Standardwert nach Baujahr) |

### Zonen

| Zone | Nutzung (DIN 18599-10) | Nettoraumfläche $A_{NGF}$ [m²] | Nettovolumen $V$ [m³] |
|---|---|---:|---:|
| `wohnen` | `wohnen` | 140,0 | 400,0 |

## 2. Thermische Gebäudehülle

| Bauteil | Grenze | Zone | Fläche [m²] | Orientierung / Neigung | $U$-Wert [W/(m²·K)] | Zusatz |
|---|---|---|---:|---|---:|---|
| `aussenwand` | `aussenluft` | `wohnen` | 46,0 | 0° / 90° | 0,48 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 45,0 | 90° / 90° | 0,48 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 38,0 | 180° / 90° | 0,48 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 45,0 | 270° / 90° | 0,48 | — |
| `fenster` | `aussenluft` | `wohnen` | 4,0 | 0° / 90° | 1,60 | Verglasung: MSIV 2, $g = 0,62$ |
| `fenster` | `aussenluft` | `wohnen` | 5,0 | 90° / 90° | 1,60 | Verglasung: MSIV 2, $g = 0,62$ |
| `fenster` | `aussenluft` | `wohnen` | 12,0 | 180° / 90° | 1,60 | Verglasung: MSIV 2, $g = 0,62$ |
| `fenster` | `aussenluft` | `wohnen` | 5,0 | 270° / 90° | 1,60 | Verglasung: MSIV 2, $g = 0,62$ |
| `tuer` | `aussenluft` | `wohnen` | 2,2 | 0° / 90° | 2,00 | — |
| `dach` | `aussenluft` | `wohnen` | 60,0 | 180° / 35° | 0,30 | — |
| `dach` | `aussenluft` | `wohnen` | 60,0 | 0° / 35° | 0,30 | — |
| `boden` | `erdreich` | `wohnen` | 90,0 | 0° / 0° | 0,45 | — |

## 3. Anlagentechnik

- **Wärmeerzeuger:** `nt_kessel` (Energieträger: `heizoel`, Baujahr: 1998)
- **Kessel:** Nennleistung 18 kW, Aufstellung `beheizt`
- **Warmwasserspeicher:** Aufstellung `beheizt`, Platzierung `kesselraum`

<details>
<summary>Vollständige Anlagen-Einstellungen (<code>b.systems.settings</code>)</summary>

| Schlüssel | Wert |
|---|---|
| `erzeuger` | nt_kessel |
| `absenkung` | Nachtabschaltung |
| `systemtemperaturen` | 70/55 °C |
| `verteilnetz` | Zweirohrnetz, Etagenringtyp |
| `leitungsdaemmung` | gedämmt (ab 1995) |
| `ueberstroemung` | vorhanden |
| `hydraulischer_abgleich` | nicht durchgeführt |
| `pumpe_dimensionierung` | nicht bedarfsausgelegt |
| `pumpe_regelung` | konstantdruckgeregelt |
| `pumpenmanagement` | nein |
| `pumpe_intermittierend` | ja |
| `pufferspeicher` | nein |
| `uebergabe` | Heizkörper |
| `raumregelung` | P-Regler (zertifiziert) |
| `ww_erzeugung` | über den Wärmeerzeuger der Heizung |
| `ww_verteilnetz` | Netztyp I (Steigestrang) |
| `ww_zirkulation` | nein |
| `ww_leitungsdaemmung` | gedämmt (ab 1995) |
| `ww_speicher` | indirekt beheizt (ab 1995) |
| `ww_zapftemperaturregelung` | nein |
| `lueftung` | Abluftanlage |
| `dichtheit` | ohne Dichtheitsprüfung |

</details>

## 4. Referenzergebnisse (Bauzertifikate Kernel `1.15.0`)

> **Hinweis:** Alle Werte sind Jahressummen und spezifische Bilanzkennwerte im Referenzklima Potsdam. Interne monatliche Zwischenschritte werden bewusst nicht als feingranulares Test-Orakel veröffentlicht; für den fachlichen Softwarevergleich stehen die vollständigen Eingaben und dokumentierten Normauslegungen ([`AUSLEGUNGEN.md`](../../AUSLEGUNGEN.md)) bereit.

| Kennwert | GEG 2024 (`DIN V 18599:2018-09`) | GModG 2027 (`DIN/TS 18599:2025-10`) |
|---|---:|---:|
| Bezugsfläche | 166,40 m² ($A_N$) | 140,00 m² ($A_{NGF}$) |
| Transmissionswärmeverlust $H_T'$ | 0,5802 W/(m²·K) | 0,5802 W/(m²·K) |
| Heizwärmebedarf $Q_{h,b}$ | 15.863,9 kWh/a | 13.997,3 kWh/a |
| Warmwasser-Nutzbedarf $Q_{w,b}$ | 1.330,0 kWh/a | 1.330,0 kWh/a |
| **Endenergiebedarf $q_e$** | **156,47 kWh/(m²·a)** | **192,43 kWh/(m²·a)** |
| **Primärenergiebedarf $q_p$** | **176,01 kWh/(m²·a)** | **214,27 kWh/(m²·a)** |
| **CO₂-Emissionen** | **49,90 kg/(m²·a)** | **58,29 kg/(m²·a)** |
| **Effizienzklasse** | **E** | **F** |

### Endenergie je Energieträger

**GModG 2027 (`DIN/TS 18599:2025-10`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `heizoel` | 26.032,3 | 1,10 | 310 |
| `strom_direkt` | 908,5 | 1,50 | 100 |

**GEG 2024 (`DIN V 18599:2018-09`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `heizoel` | 25.110,2 | 1,10 | 310 |
| `strom_direkt` | 926,5 | 1,80 | 560 |

