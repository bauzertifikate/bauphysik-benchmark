# 01-efh-1965-gas: EFH Bestand 1965 — Gas-Brennwertkessel

**Kategorie:** Wohngebäude (1 Zone, 1 WE)  
**Normausgaben im Benchmark:** DIN/TS 18599:2025-10 (GModG 2027), DIN V 18599:2018-09 (GEG 2024)  
**API-Methode:** `din18599.run`  
**Eingabe-Datei:** [`input.json`](input.json)

Unsaniertes Einfamilienhaus Baujahr 1965, zwei Vollgeschosse über unbeheiztem Keller und unter unbeheiztem Dachraum. Gas-Brennwertkessel (2012, 20 kW, unbeheizt), 70/55 °C mit Heizkörpern (80 %) und Fußbodenheizung (20 %), zentrale Warmwasserbereitung mit Zirkulation, freie Lüftung.

> **Warum dieser Fall im Benchmark ist:** Zeigt den kombinierten Effekt aus Bezugsflächenwechsel (A_N 192 m² → A_NGF 150 m²) und Brennwertbezug (H_i → H_s) zwischen GEG 2024 und GModG 2027.

## 1. Geometrie und Zonen

| Kennwert | Wert |
|---|---|
| Baujahr | 1965 |
| Beheiztes Bruttovolumen $V_e$ | 600,0 m³ |
| Vollgeschosse × Geschosshöhe | 2 × 3,00 m |
| Grundriss (Länge × Breite) | 10,0 m × 10,0 m |
| Wohneinheiten | 1 |
| Wärmebrückenzuschlag $\Delta U_{WB}$ | Standardwert (0,10 W/(m²·K)) |
| Luftdichtheit | ohne Dichtheitsprüfung (Norm-Standardwert nach Baujahr) |

### Zonen

| Zone | Nutzung (DIN 18599-10) | Nettoraumfläche $A_{NGF}$ [m²] | Nettovolumen $V$ [m³] |
|---|---|---:|---:|
| `wohnen` | `wohnen` | 150,0 | 456,0 |

## 2. Thermische Gebäudehülle

| Bauteil | Grenze | Zone | Fläche [m²] | Orientierung / Neigung | $U$-Wert [W/(m²·K)] | Zusatz |
|---|---|---|---:|---|---:|---|
| `aussenwand` | `aussenluft` | `wohnen` | 55,0 | 0° / 90° | 1,40 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 56,0 | 90° / 90° | 1,40 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 48,0 | 180° / 90° | 1,40 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 56,0 | 270° / 90° | 1,40 | — |
| `fenster` | `aussenluft` | `wohnen` | 3,0 | 0° / 90° | 2,70 | Verglasung: zweifach, $g = 0,75$ |
| `fenster` | `aussenluft` | `wohnen` | 4,0 | 90° / 90° | 2,70 | Verglasung: zweifach, $g = 0,75$ |
| `fenster` | `aussenluft` | `wohnen` | 12,0 | 180° / 90° | 2,70 | Verglasung: zweifach, $g = 0,75$ |
| `fenster` | `aussenluft` | `wohnen` | 4,0 | 270° / 90° | 2,70 | Verglasung: zweifach, $g = 0,75$ |
| `tuer` | `aussenluft` | `wohnen` | 2,0 | 0° / 90° | 2,90 | — |
| `oberste_decke` | `unbeheizt` | `wohnen` | 100,0 | 0° / 0° | 0,70 | Raum: `dachraum_ungedaemmt` |
| `kellerdecke` | `unbeheizt` | `wohnen` | 100,0 | 0° / 0° | 1,00 | Raum: `keller` |

## 3. Anlagentechnik

- **Wärmeerzeuger:** `brennwertkessel` (Energieträger: `erdgas`, Baujahr: 2012)
- **Kessel:** Nennleistung 20 kW, Aufstellung `unbeheizt`
- **Fußbodenheizung:** Anteil 20 %, Aufbau `nass`, Dämmung `ohne`
- **Warmwasserspeicher:** Aufstellung `unbeheizt`, Platzierung `kesselraum`

<details>
<summary>Vollständige Anlagen-Einstellungen (<code>b.systems.settings</code>)</summary>

| Schlüssel | Wert |
|---|---|
| `erzeuger` | brennwertkessel |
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
| `uebergabe` | Heizkörper, Fußbodenheizung anteilig |
| `raumregelung` | P-Regler (zertifiziert) |
| `ww_erzeugung` | über den Wärmeerzeuger der Heizung |
| `ww_verteilnetz` | Netztyp I (Steigestrang) |
| `ww_zirkulation` | ja |
| `ww_leitungsdaemmung` | gedämmt (ab 1995) |
| `ww_speicher` | indirekt beheizt (1987 bis 1994) |
| `ww_zapftemperaturregelung` | nein |
| `lueftung` | freie Lüftung (Fensterlüftung) |
| `dichtheit` | ohne Dichtheitsprüfung |

</details>

## 4. Referenzergebnisse (Bauzertifikate Kernel `1.15.0`)

> **Hinweis:** Alle Werte sind Jahressummen und spezifische Bilanzkennwerte im Referenzklima Potsdam. Interne monatliche Zwischenschritte werden bewusst nicht als feingranulares Test-Orakel veröffentlicht; für den fachlichen Softwarevergleich stehen die vollständigen Eingaben und dokumentierten Normauslegungen ([`AUSLEGUNGEN.md`](../../AUSLEGUNGEN.md)) bereit.

| Kennwert | GEG 2024 (`DIN V 18599:2018-09`) | GModG 2027 (`DIN/TS 18599:2025-10`) |
|---|---:|---:|
| Bezugsfläche | 192,00 m² ($A_N$) | 150,00 m² ($A_{NGF}$) |
| Transmissionswärmeverlust $H_T'$ | 1,2475 W/(m²·K) | 1,2475 W/(m²·K) |
| Heizwärmebedarf $Q_{h,b}$ | 43.806,6 kWh/a | 39.125,3 kWh/a |
| Warmwasser-Nutzbedarf $Q_{w,b}$ | 1.350,0 kWh/a | 1.350,0 kWh/a |
| **Endenergiebedarf $q_e$** | **317,80 kWh/(m²·a)** | **430,80 kWh/(m²·a)** |
| **Primärenergiebedarf $q_p$** | **354,47 kWh/(m²·a)** | **476,97 kWh/(m²·a)** |
| **CO₂-Emissionen** | **78,51 kg/(m²·a)** | **102,31 kg/(m²·a)** |
| **Effizienzklasse** | **H** | **H** |

### Endenergie je Energieträger

**GModG 2027 (`DIN/TS 18599:2025-10`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `erdgas` | 63.460,7 | 1,10 | 240 |
| `strom_direkt` | 1.159,1 | 1,50 | 100 |

**GEG 2024 (`DIN V 18599:2018-09`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `erdgas` | 59.674,4 | 1,10 | 240 |
| `strom_direkt` | 1.342,7 | 1,80 | 560 |

