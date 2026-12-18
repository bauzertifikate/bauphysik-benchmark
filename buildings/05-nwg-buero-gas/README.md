# 05-nwg-buero-gas: NWG Bürogebäude Bestand 2005 — 1 Zone Einzelbüro, Gas-Brennwertkessel

**Kategorie:** Nichtwohngebäude (1 Zone Einzelbüro)  
**Normausgaben im Benchmark:** DIN/TS 18599:2025-10 (GModG 2027)  
**API-Methode:** `din18599.rate_non_residential`  
**Eingabe-Datei:** [`input.json`](input.json)

Zweigeschossiges Bürogebäude (400 m² A_NGF, Nutzungsprofil 1 Einzelbüro, mittlere Belegung), Gas-Brennwertkessel (2015, 35 kW, unbeheizt), 55/45 °C Heizkörper, dezentrale elektrische Warmwasserbereitung (elektronischer Durchlauferhitzer), freie Lüftung, LED-Beleuchtung im Tabellenverfahren mit Tageslichtnutzung (Sturzhöhe 2,2 m, getrennt schaltbar).

> **Warum dieser Fall im Benchmark ist:** Reines Nichtwohngebäude unter GModG 2027 (DIN/TS 18599:2025-10) mit automatischem Anlage-2-Referenzgebäude und Anlage-10a-Effizienzklasse (C, Q_p/Q_p,ref = 1,78).

## 1. Geometrie und Zonen

| Kennwert | Wert |
|---|---|
| Baujahr | 2005 |
| Beheiztes Bruttovolumen $V_e$ | 1.440,0 m³ |
| Vollgeschosse × Geschosshöhe | 2 × 3,00 m |
| Grundriss (Länge × Breite) | 20,0 m × 12,0 m |
| Wärmebrückenzuschlag $\Delta U_{WB}$ | Standardwert (0,10 W/(m²·K)) |
| Luftdichtheit | ohne Dichtheitsprüfung (Norm-Standardwert nach Baujahr) |

### Zonen

| Zone | Nutzung (DIN 18599-10) | Nettoraumfläche $A_{NGF}$ [m²] | Nettovolumen $V$ [m³] |
|---|---|---:|---:|
| `buero` | `einzelbuero` | 400,0 | 1.200,0 |

## 2. Thermische Gebäudehülle

| Bauteil | Grenze | Zone | Fläche [m²] | Orientierung / Neigung | $U$-Wert [W/(m²·K)] | Zusatz |
|---|---|---|---:|---|---:|---|
| `aussenwand` | `aussenluft` | `buero` | 88,0 | 0° / 90° | 0,35 | — |
| `aussenwand` | `aussenluft` | `buero` | 58,0 | 90° / 90° | 0,35 | — |
| `aussenwand` | `aussenluft` | `buero` | 76,0 | 180° / 90° | 0,35 | — |
| `aussenwand` | `aussenluft` | `buero` | 58,0 | 270° / 90° | 0,35 | — |
| `fenster` | `aussenluft` | `buero` | 30,0 | 0° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `fenster` | `aussenluft` | `buero` | 14,0 | 90° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `fenster` | `aussenluft` | `buero` | 44,0 | 180° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `fenster` | `aussenluft` | `buero` | 14,0 | 270° / 90° | 1,30 | Verglasung: MSIV 2, $g = 0,60$ |
| `tuer` | `aussenluft` | `buero` | 4,0 | 0° / 90° | 1,80 | — |
| `dach` | `aussenluft` | `buero` | 240,0 | 0° / 0° | 0,22 | — |
| `boden` | `erdreich` | `buero` | 240,0 | 0° / 0° | 0,32 | — |

## 3. Anlagentechnik

- **Wärmeerzeuger:** `brennwertkessel` (Energieträger: `erdgas`, Baujahr: 2015)
- **Kessel:** Nennleistung 35 kW, Aufstellung `unbeheizt`
- **Dezentrales Warmwasser:** `durchlauf_elektronisch`
- **Zone `buero`:** Belegung `mittel`; Warmwasser `ja`; Beleuchtung `led`/`direkt`, Sturz 2,2 m, getrennt schaltbar: `ja`

<details>
<summary>Vollständige Anlagen-Einstellungen (<code>b.systems.settings</code>)</summary>

| Schlüssel | Wert |
|---|---|
| `erzeuger` | brennwertkessel |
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
| `ww_erzeugung` | dezentral elektrisch |
| `ww_leitungsdaemmung` | gedämmt (ab 1995) |
| `ww_zapftemperaturregelung` | nein |
| `lueftung` | freie Lüftung (Fensterlüftung) |
| `dichtheit` | ohne Dichtheitsprüfung |

</details>

## 4. Referenzergebnisse (Bauzertifikate Kernel `1.15.0`)

> **Hinweis:** Alle Werte sind Jahressummen und spezifische Bilanzkennwerte im Referenzklima Potsdam. Interne monatliche Zwischenschritte werden bewusst nicht als feingranulares Test-Orakel veröffentlicht; für den fachlichen Softwarevergleich stehen die vollständigen Eingaben und dokumentierten Normauslegungen ([`AUSLEGUNGEN.md`](../../AUSLEGUNGEN.md)) bereit.

| Kennwert | GModG 2027 (`DIN/TS 18599:2025-10`) |
|---|---:|
| Bezugsfläche $A_{NGF}$ | 400,0 m² |
| **Endenergiebedarf $q_e$** | **156,05 kWh/(m²·a)** |
| **Primärenergiebedarf $q_p$** | **178,28 kWh/(m²·a)** |
| **Referenzgebäude $q_{p,ref}$ (Anlage 2)** | **100,40 kWh/(m²·a)** |
| **Verhältnis $q_p / q_{p,ref}$** | **1,7757** |
| **CO₂-Emissionen** | **35,14 kg/(m²·a)** |
| **Anlage-10a-Effizienzklasse** | **C** |

> **Status-Hinweis (Nichtwohngebäude):** Die NWG-Bewertung gegen das Referenzgebäude ist als Pilotstand gekennzeichnet (`status:pilot`, in der HTTP-API zusätzlich Warnung `not-validated`) und ausdrücklich Gegenstand dieses offenen Vergleichs.

### Endenergie je Energieträger

**GModG 2027 (`DIN/TS 18599:2025-10`):**

| Energieträger | Endenergie [kWh/a] | Primärenergiefaktor $f_p$ | CO₂-Faktor [g/kWh] |
|---|---:|---:|---:|
| `erdgas` | 55.800,2 | 1,10 | 240 |
| `strom_direkt` | 6.620,4 | 1,50 | 100 |

