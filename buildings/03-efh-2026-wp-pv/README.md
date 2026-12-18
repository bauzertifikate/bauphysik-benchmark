# 03-efh-2026-wp-pv: EFH Neubau 2026 — Luft/Wasser-Wärmepumpe + WRG + PV

**Kategorie:** Wohngebäude (1 Zone, 1 WE)  
**Normausgaben im Benchmark:** DIN/TS 18599:2025-10 (GModG 2027), DIN V 18599:2018-09 (GEG 2024)  
**API-Methode:** `din18599.run`  
**Eingabe-Datei:** [`input.json`](input.json)

Hochgedämmtes Einfamilienhaus (Neubaustandard, ΔU_WB = 0,05 W/(m²·K), n_50 = 1,0 h⁻¹) mit monovalenter, einstufiger Luft/Wasser-Wärmepumpe, 35/28 °C Fußbodenheizung, Zu-/Abluftanlage mit WRG (η = 80 %, Gleichstromventilatoren) sowie 8,0-kWp-PV-Anlage (Süd, 30°) mit 8-kWh-Lithiumspeicher.

> **Warum dieser Fall im Benchmark ist:** Zeigt den gegenläufigen Trend bei elektrischen Neubauten: Durch den Strom-Primärenergiefaktor 1,5 (statt 1,8), den CO₂-Faktor 100 g/kWh (statt 560 g/kWh) und die angepasste WP-/PV-Bilanzierung sinken Q_p um rund 30 % und CO₂ um 85 %.

## 1. Geometrie und Zonen

| Kennwert | Wert |
|---|---|
| Baujahr | 2026 |
| Beheiztes Bruttovolumen $V_e$ | 560,0 m³ |
| Vollgeschosse × Geschosshöhe | 2 × 3,00 m |
| Grundriss (Länge × Breite) | 10,0 m × 9,4 m |
| Wohneinheiten | 1 |
| Wärmebrückenzuschlag $\Delta U_{WB}$ | 0,05 W/(m²·K) |
| Luftdichtheit $n_{50}$ | 1,00 h⁻¹ (gemessen) |

### Zonen

| Zone | Nutzung (DIN 18599-10) | Nettoraumfläche $A_{NGF}$ [m²] | Nettovolumen $V$ [m³] |
|---|---|---:|---:|
| `wohnen` | `wohnen` | 160,0 | 430,0 |

## 2. Thermische Gebäudehülle

| Bauteil | Grenze | Zone | Fläche [m²] | Orientierung / Neigung | $U$-Wert [W/(m²·K)] | Zusatz |
|---|---|---|---:|---|---:|---|
| `aussenwand` | `aussenluft` | `wohnen` | 52,0 | 0° / 90° | 0,18 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 48,0 | 90° / 90° | 0,18 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 40,0 | 180° / 90° | 0,18 | — |
| `aussenwand` | `aussenluft` | `wohnen` | 48,0 | 270° / 90° | 0,18 | — |
| `fenster` | `aussenluft` | `wohnen` | 4,0 | 0° / 90° | 0,85 | Verglasung: MSIV 3, $g = 0,53$ |
| `fenster` | `aussenluft` | `wohnen` | 6,0 | 90° / 90° | 0,85 | Verglasung: MSIV 3, $g = 0,53$ |
| `fenster` | `aussenluft` | `wohnen` | 18,0 | 180° / 90° | 0,85 | Verglasung: MSIV 3, $g = 0,53$ |
| `fenster` | `aussenluft` | `wohnen` | 6,0 | 270° / 90° | 0,85 | Verglasung: MSIV 3, $g = 0,53$ |
| `tuer` | `aussenluft` | `wohnen` | 2,2 | 0° / 90° | 1,20 | — |
| `dach` | `aussenluft` | `wohnen` | 56,0 | 180° / 30° | 0,14 | — |
| `dach` | `aussenluft` | `wohnen` | 56,0 | 0° / 30° | 0,14 | — |
| `boden` | `erdreich` | `wohnen` | 94,0 | 0° / 0° | 0,20 | — |

## 3. Anlagentechnik

- **Wärmeerzeuger:** `wp_luft` (Energieträger: `strom_waermepumpe`, Baujahr: 2026)
- **Wärmepumpe:** Aufstellung `beheizt`, einstufig (`modulating: false`)
- **Fußbodenheizung:** 100 %, Aufbau `nass`, Dämmung `mindest`
- **Warmwasserspeicher:** Aufstellung `beheizt`, Platzierung `kesselraum`
- **Wohnungslüftung:** WRG $\eta = 80$ %, Aufstellung `beheizt`, Baujahr 2026, Gleichstromventilatoren: ja
- **Photovoltaik:** 8,0 kWp (mono, maessig, 180° / 30°, Baujahr 2026), Batteriespeicher 8,0 kWh nutzbar (`lithium`)

<details>
<summary>Vollständige Anlagen-Einstellungen (<code>b.systems.settings</code>)</summary>

| Schlüssel | Wert |
|---|---|
| `erzeuger` | wp_luft |
| `wp_betrieb` | monovalent |
| `absenkung` | Nachtabschaltung |
| `systemtemperaturen` | 35/28 °C |
| `verteilnetz` | Zweirohrnetz, Etagenringtyp |
| `leitungsdaemmung` | gedämmt (ab 1995) |
| `ueberstroemung` | nicht vorhanden |
| `hydraulischer_abgleich` | statisch je Heizkörper |
| `pumpe_dimensionierung` | bedarfsausgelegt |
| `pumpe_regelung` | variabel druckgeregelt |
| `pumpenmanagement` | nein |
| `pumpe_intermittierend` | ja |
| `pufferspeicher` | nein |
| `uebergabe` | Fußbodenheizung |
| `raumregelung` | PI-Regler mit Optimierung (zertifiziert) |
| `ww_erzeugung` | über den Wärmeerzeuger der Heizung |
| `ww_verteilnetz` | Netztyp I (Steigestrang) |
| `ww_zirkulation` | nein |
| `ww_leitungsdaemmung` | gedämmt (ab 1995) |
| `ww_speicher` | indirekt beheizt (ab 1995) |
| `ww_zapftemperaturregelung` | nein |
| `lueftung` | Zu-/Abluftanlage mit Wärmerückgewinnung |

</details>

## 4. Referenzergebnisse (Bauzertifikate Kernel `1.15.0`)

> **Hinweis:** Alle Werte sind Jahressummen und spezifische Bilanzkennwerte im Referenzklima Potsdam. Interne monatliche Zwischenschritte werden bewusst nicht als feingranulares Test-Orakel veröffentlicht; für den fachlichen Softwarevergleich stehen die vollständigen Eingaben und dokumentierten Normauslegungen ([`AUSLEGUNGEN.md`](../../AUSLEGUNGEN.md)) bereit.

| Kennwert | GEG 2024 (`DIN V 18599:2018-09`) | GModG 2027 (`DIN/TS 18599:2025-10`) |
|---|---:|---:|
| Bezugsfläche | 179,20 m² ($A_N$) | 160,00 m² ($A_{NGF}$) |
| Transmissionswärmeverlust $H_T'$ | 0,2734 W/(m²·K) | 0,2734 W/(m²·K) |
| Heizwärmebedarf $Q_{h,b}$ | 5.555,2 kWh/a | 4.795,5 kWh/a |
| Warmwasser-Nutzbedarf $Q_{w,b}$ | 1.360,0 kWh/a | 1.360,0 kWh/a |
| **Endenergiebedarf $q_e$** | **8,28 kWh/(m²·a)** | **6,93 kWh/(m²·a)** |
| **Primärenergiebedarf $q_p$** | **14,91 kWh/(m²·a)** | **10,39 kWh/(m²·a)** |
| **CO₂-Emissionen** | **4,64 kg/(m²·a)** | **0,69 kg/(m²·a)** |
| **Effizienzklasse** | **A+** | **A+** |

### Endenergie je Energieträger

**GModG 2027 (`DIN/TS 18599:2025-10`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `strom_waermepumpe` | 1.108,5 | 1,50 | 100 |

**GEG 2024 (`DIN V 18599:2018-09`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `strom_waermepumpe` | 1.484,0 | 1,80 | 560 |

