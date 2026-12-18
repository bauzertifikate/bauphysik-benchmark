# 06-nwg-buero-rlt-2z: NWG Verwaltungsgebäude 2026 — 2 Zonen (Büro + Besprechung), WP + RLT mit WRG

**Kategorie:** Nichtwohngebäude (2 Zonen: Büro + Besprechung)  
**Normausgaben im Benchmark:** DIN/TS 18599:2025-10 (GModG 2027)  
**API-Methode:** `din18599.rate_non_residential`  
**Eingabe-Datei:** [`input.json`](input.json)

Zweigeschossiges Verwaltungsgebäude im Neubaustandard (600 m² A_NGF: 450 m² Einzelbüro + 150 m² Besprechung, ΔU_WB = 0,05 W/(m²·K), n_50 = 1,0 h⁻¹). Monovalente Luft/Wasser-Wärmepumpe, 35/28 °C Fußbodenheizung, Zu-/Abluft-RLT-Anlagen mit Plattenwärmeübertrager (ab 2018, IDA-C1 im Büro, IDA-C4 im Besprechungsraum), LED-Beleuchtung und dezentrale elektrische Warmwasserbereitung im Bürobereich.

> **Warum dieser Fall im Benchmark ist:** Mehrzonen-Nichtwohngebäude mit RLT-Bedarfsregelung (IDA-C1/C4) und Anlage-2-Referenzgebäude unter DIN/TS 18599:2025-10 (Anlage-10a-Klasse A, Q_p/Q_p,ref = 0,62).

## 1. Geometrie und Zonen

| Kennwert | Wert |
|---|---|
| Baujahr | 2026 |
| Beheiztes Bruttovolumen $V_e$ | 2.100,0 m³ |
| Vollgeschosse × Geschosshöhe | 2 × 3,00 m |
| Grundriss (Länge × Breite) | 25,0 m × 14,0 m |
| Wärmebrückenzuschlag $\Delta U_{WB}$ | 0,05 W/(m²·K) |
| Luftdichtheit $n_{50}$ | 1,00 h⁻¹ (gemessen) |

### Zonen

| Zone | Nutzung (DIN 18599-10) | Nettoraumfläche $A_{NGF}$ [m²] | Nettovolumen $V$ [m³] |
|---|---|---:|---:|
| `buero` | `einzelbuero` | 450,0 | 1.350,0 |
| `besprechung` | `besprechung` | 150,0 | 450,0 |

## 2. Thermische Gebäudehülle

| Bauteil | Grenze | Zone | Fläche [m²] | Orientierung / Neigung | $U$-Wert [W/(m²·K)] | Zusatz |
|---|---|---|---:|---|---:|---|
| `aussenwand` | `aussenluft` | `buero` | 78,0 | 0° / 90° | 0,20 | — |
| `aussenwand` | `aussenluft` | `buero` | 52,0 | 90° / 90° | 0,20 | — |
| `aussenwand` | `aussenluft` | `buero` | 68,0 | 180° / 90° | 0,20 | — |
| `aussenwand` | `aussenluft` | `buero` | 52,0 | 270° / 90° | 0,20 | — |
| `fenster` | `aussenluft` | `buero` | 28,0 | 0° / 90° | 0,90 | Verglasung: MSIV 3, $g = 0,50$ |
| `fenster` | `aussenluft` | `buero` | 16,0 | 90° / 90° | 0,90 | Verglasung: MSIV 3, $g = 0,50$ |
| `fenster` | `aussenluft` | `buero` | 42,0 | 180° / 90° | 0,90 | Verglasung: MSIV 3, $g = 0,50$ |
| `fenster` | `aussenluft` | `buero` | 16,0 | 270° / 90° | 0,90 | Verglasung: MSIV 3, $g = 0,50$ |
| `tuer` | `aussenluft` | `buero` | 4,0 | 0° / 90° | 1,30 | — |
| `dach` | `aussenluft` | `buero` | 262,5 | 0° / 0° | 0,15 | — |
| `boden` | `erdreich` | `buero` | 262,5 | 0° / 0° | 0,22 | — |
| `aussenwand` | `aussenluft` | `besprechung` | 32,0 | 0° / 90° | 0,20 | — |
| `aussenwand` | `aussenluft` | `besprechung` | 32,0 | 180° / 90° | 0,20 | — |
| `aussenwand` | `aussenluft` | `besprechung` | 28,0 | 90° / 90° | 0,20 | — |
| `fenster` | `aussenluft` | `besprechung` | 12,0 | 0° / 90° | 0,90 | Verglasung: MSIV 3, $g = 0,50$ |
| `fenster` | `aussenluft` | `besprechung` | 18,0 | 180° / 90° | 0,90 | Verglasung: MSIV 3, $g = 0,50$ |
| `dach` | `aussenluft` | `besprechung` | 87,5 | 0° / 0° | 0,15 | — |
| `boden` | `erdreich` | `besprechung` | 87,5 | 0° / 0° | 0,22 | — |

## 3. Anlagentechnik

- **Wärmeerzeuger:** `wp_luft` (Energieträger: `strom_waermepumpe`, Baujahr: 2026)
- **Wärmepumpe:** Aufstellung `beheizt`, einstufig (`modulating: false`)
- **Fußbodenheizung:** 100 %, Aufbau `nass`, Dämmung `mindest`
- **Dezentrales Warmwasser:** `durchlauf_elektronisch`
- **Zone `buero`:** Belegung `mittel`; Warmwasser `ja`; Beleuchtung `led`/`direkt`, Sturz 2,2 m, getrennt schaltbar: `ja`; RLT `zu_abluft`, WRG `platte_ab_2018`, Heizregister `nein`, Regelung `C1`
- **Zone `besprechung`:** Belegung `mittel`; Warmwasser `nein`; Beleuchtung `led`/`direkt`, Sturz 2,2 m, getrennt schaltbar: `ja`; RLT `zu_abluft`, WRG `platte_ab_2018`, Heizregister `nein`, Regelung `C4`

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
| `ww_erzeugung` | dezentral elektrisch |
| `ww_leitungsdaemmung` | gedämmt (ab 1995) |
| `ww_zapftemperaturregelung` | nein |
| `lueftung` | freie Lüftung (Fensterlüftung) |

</details>

## 4. Referenzergebnisse (Bauzertifikate Kernel `1.15.0`)

> **Hinweis:** Alle Werte sind Jahressummen und spezifische Bilanzkennwerte im Referenzklima Potsdam. Interne monatliche Zwischenschritte werden bewusst nicht als feingranulares Test-Orakel veröffentlicht; für den fachlichen Softwarevergleich stehen die vollständigen Eingaben und dokumentierten Normauslegungen ([`AUSLEGUNGEN.md`](../../AUSLEGUNGEN.md)) bereit.

| Kennwert | GModG 2027 (`DIN/TS 18599:2025-10`) |
|---|---:|
| Bezugsfläche $A_{NGF}$ | 600,0 m² |
| **Endenergiebedarf $q_e$** | **37,38 kWh/(m²·a)** |
| **Primärenergiebedarf $q_p$** | **56,07 kWh/(m²·a)** |
| **Referenzgebäude $q_{p,ref}$ (Anlage 2)** | **90,45 kWh/(m²·a)** |
| **Verhältnis $q_p / q_{p,ref}$** | **0,6199** |
| **CO₂-Emissionen** | **3,74 kg/(m²·a)** |
| **Anlage-10a-Effizienzklasse** | **A** |

> **Status-Hinweis (Nichtwohngebäude):** Die NWG-Bewertung gegen das Referenzgebäude ist als Pilotstand gekennzeichnet (`status:pilot`, in der HTTP-API zusätzlich Warnung `not-validated`) und ausdrücklich Gegenstand dieses offenen Vergleichs.

### Endenergie je Energieträger

**GModG 2027 (`DIN/TS 18599:2025-10`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `strom_direkt` | 16.278,4 | 1,50 | 100 |
| `strom_waermepumpe` | 6.149,3 | 1,50 | 100 |

