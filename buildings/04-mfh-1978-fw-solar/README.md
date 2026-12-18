# 04-mfh-1978-fw-solar: MFH Bestand 1978 (6 WE) — Fernwärme + Solarthermie

**Kategorie:** Wohngebäude (1 Zone, 6 WE)  
**Normausgaben im Benchmark:** DIN/TS 18599:2025-10 (GModG 2027), DIN V 18599:2018-09 (GEG 2024)  
**API-Methode:** `din18599.run`  
**Eingabe-Datei:** [`input.json`](input.json)

Teilsaniertes Mehrfamilienhaus (6 Wohneinheiten, 480 m² A_NGF, 3 Vollgeschosse, WDVS-Fassade, gedämmte oberste Decke). Fernwärme-Übergabestation (KWK Gas, f_p = 0,45, unbeheizt), 55/45 °C Heizkörper hydraulisch abgeglichen, zentrale Warmwasserbereitung mit Zirkulation und 12 m² Flachkollektor-Solarthermie (800-l-Solarspeicher).

> **Warum dieser Fall im Benchmark ist:** Prüft Fernwärme mit Versorger-Primärenergiefaktor (inkl. Hinweis auf § 22 Abs. 5 GModG 2027) sowie solare Trinkwassererwärmung nach Teil 8 in beiden Normausgaben.

## 1. Geometrie und Zonen

| Kennwert | Wert |
|---|---|
| Baujahr | 1978 |
| Beheiztes Bruttovolumen $V_e$ | 1.728,0 m³ |
| Vollgeschosse × Geschosshöhe | 3 × 3,00 m |
| Grundriss (Länge × Breite) | 16,0 m × 12,0 m |
| Wohneinheiten | 6 |
| Wärmebrückenzuschlag $\Delta U_{WB}$ | Standardwert (0,10 W/(m²·K)) |
| Luftdichtheit | ohne Dichtheitsprüfung (Norm-Standardwert nach Baujahr) |

### Zonen

| Zone | Nutzung (DIN 18599-10) | Nettoraumfläche $A_{NGF}$ [m²] | Nettovolumen $V$ [m³] |
|---|---|---:|---:|
| `wohnen` | `wohnen` | 480,0 | 1.350,0 |

## 2. Thermische Gebäudehülle

| Bauteil | Grenze | Zone | Fläche [m²] | Orientierung / Neigung | $U$-Wert [W/(m²·K)] | Zusatz |
|---|---|---|---:|---|---:|---|
| `aussenwand` | `aussenluft` | `wohnen` | 126,0 | 0° / 90° | 0,28 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 96,0 | 90° / 90° | 0,28 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 108,0 | 180° / 90° | 0,28 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 96,0 | 270° / 90° | 0,28 | — |
| `fenster` | `aussenluft` | `wohnen` | 14,0 | 0° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `fenster` | `aussenluft` | `wohnen` | 12,0 | 90° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `fenster` | `aussenluft` | `wohnen` | 36,0 | 180° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `fenster` | `aussenluft` | `wohnen` | 12,0 | 270° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `tuer` | `aussenluft` | `wohnen` | 4,0 | 0° / 90° | 1,80 | — |
| `oberste_decke` | `unbeheizt` | `wohnen` | 192,0 | 0° / 0° | 0,20 | Raum: `dachraum_ungedaemmt` |
| `kellerdecke` | `unbeheizt` | `wohnen` | 192,0 | 0° / 0° | 0,40 | Raum: `keller` |

## 3. Anlagentechnik

- **Wärmeerzeuger:** `fernwaerme` (Energieträger: `fernwaerme`, Baujahr: 2015)
- **Fernwärmenetz:** Erzeugung `kwk_gas`, Versorger-Primärenergiefaktor $f_p = 0,45$
- **Übergabestation:** Aufstellung `unbeheizt`
- **Warmwasserspeicher:** Aufstellung `unbeheizt`, Platzierung `kesselraum`, Volumen 800 l
- **Solarthermie (TWW):** Flachkollektor, 12,0 m² Apertur, 180° / 35°, Baujahr 2015

<details>
<summary>Vollständige Anlagen-Einstellungen (<code>b.systems.settings</code>)</summary>

| Schlüssel | Wert |
|---|---|
| `erzeuger` | fernwaerme |
| `fw_art` | Heißwasser, Niedertemperatur (105 °C) |
| `fw_daemmklasse` | sekundär Klasse 3, primär Klasse 4 |
| `absenkung` | Nachtabschaltung |
| `systemtemperaturen` | 55/45 °C |
| `verteilnetz` | Zweirohrnetz, Etagenringtyp |
| `leitungsdaemmung` | gedämmt (ab 1995) |
| `ueberstroemung` | nicht vorhanden |
| `hydraulischer_abgleich` | statisch je Heizkörper |
| `pumpe_dimensionierung` | bedarfsausgelegt |
| `pumpe_regelung` | variabel druckgeregelt |
| `pumpenmanagement` | nein |
| `pumpe_intermittierend` | ja |
| `pufferspeicher` | nein |
| `uebergabe` | Heizkörper |
| `raumregelung` | P-Regler (zertifiziert) |
| `ww_erzeugung` | über den Wärmeerzeuger der Heizung |
| `ww_verteilnetz` | Netztyp I (Steigestrang) |
| `ww_zirkulation` | ja |
| `ww_leitungsdaemmung` | gedämmt (ab 1995) |
| `ww_speicher` | indirekt beheizt (ab 1995) |
| `ww_zapftemperaturregelung` | nein |
| `lueftung` | freie Lüftung (Fensterlüftung) |
| `dichtheit` | ohne Dichtheitsprüfung |

</details>

## 4. Referenzergebnisse (Bauzertifikate Kernel `1.15.0`)

> **Hinweis:** Alle Werte sind Jahressummen und spezifische Bilanzkennwerte im Referenzklima Potsdam. Interne monatliche Zwischenschritte werden bewusst nicht als feingranulares Test-Orakel veröffentlicht; für den fachlichen Softwarevergleich stehen die vollständigen Eingaben und dokumentierten Normauslegungen ([`AUSLEGUNGEN.md`](../../AUSLEGUNGEN.md)) bereit.

| Kennwert | GEG 2024 (`DIN V 18599:2018-09`) | GModG 2027 (`DIN/TS 18599:2025-10`) |
|---|---:|---:|
| Bezugsfläche | 552,96 m² ($A_N$) | 480,00 m² ($A_{NGF}$) |
| Transmissionswärmeverlust $H_T'$ | 0,4545 W/(m²·K) | 0,4545 W/(m²·K) |
| Heizwärmebedarf $Q_{h,b}$ | 38.014,3 kWh/a | 37.491,4 kWh/a |
| Warmwasser-Nutzbedarf $Q_{w,b}$ | 6.000,0 kWh/a | 6.000,0 kWh/a |
| **Endenergiebedarf $q_e$** | **101,73 kWh/(m²·a)** | **118,52 kWh/(m²·a)** |
| **Primärenergiebedarf $q_p$** | **47,11 kWh/(m²·a)** | **54,59 kWh/(m²·a)** |
| **CO₂-Emissionen** | **18,69 kg/(m²·a)** | **21,24 kg/(m²·a)** |
| **Effizienzklasse** | **D** | **D** |

### Endenergie je Energieträger

**GModG 2027 (`DIN/TS 18599:2025-10`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `fernwaerme` | 56.311,2 | 0,45 | 180 |
| `strom_direkt` | 576,8 | 1,50 | 100 |

**GEG 2024 (`DIN V 18599:2018-09`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `fernwaerme` | 55.705,4 | 0,45 | 180 |
| `strom_direkt` | 545,7 | 1,80 | 560 |

