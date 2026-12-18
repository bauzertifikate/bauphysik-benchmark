# Modul 4: Sommerlicher Wärmeschutz (`DIN 4108-2:2026-05` Abschnitt 8)

Sechs vollständig spezifizierte Raumfälle nach der aktuellen Ausgabe **DIN 4108-2:2026-05** (Sonneneintragskennwertverfahren nach Abschnitt 8.1–8.6). Die Norm selbst enthält kein durchgerechnetes Beispiel; diese Fälle decken die Klimaregionen A, B und C, Wohn- und Nichtwohnnutzung, beide Verzichtsrouten (Tabelle 7 / 8.3.2), sämtliche Anteile $S_1$ bis $S_6$ (Tabelle 8) sowie die Auslösung einer thermischen Gebäudesimulation (Abschnitt 8.5, Tabelle 9) ab.

## Ergebnisse im Überblick (Bauzertifikate Kernel `1.15.0`)

| Fall | Raum & Randbedingungen | $f_{W,g}$ | **$S_{\text{vorh}}$** | **$S_{\text{zul}}$** | $S_1 \dots S_6$ | Ergebnis | Datei |
|---|---|---:|---:|---:|---|---|---|
| `SW-01a-wohnen-ohne` | Wohnzimmer Süd/West (Region B, schwer) — ohne Sonnenschutz | 22,0 % | **0,1320** | **0,1222** | `0.113` / `+0.0092` | Nicht erfüllt (Simulation / Nachbesserung) | [`SW-01a-wohnen-ohne.json`](cases/SW-01a-wohnen-ohne.json) |
| `SW-01b-wohnen-rollladen` | Wohnzimmer Süd/West (Region B, schwer) — weißer Außenrollladen (Verzichtsroute b) | 22,0 % | **0,0185** | **0,1222** | `0.113` / `+0.0092` | Verzichtsroute b (erfüllt) | [`SW-01b-wohnen-rollladen.json`](cases/SW-01b-wohnen-rollladen.json) |
| `SW-02-schlafen-route-a` | Schlafzimmer Nord/Ost (Region A, leichte Holzbauart) — Verzichtsroute a (f_W,g < 10 %) | 8,9 % | **0,0471** | **0,1375** | `0.098` / `+0.0395` | Verzichtsroute a (`f_W,g < 10 %`) | [`SW-02-schlafen-route-a.json`](cases/SW-02-schlafen-route-a.json) |
| `SW-03-dachstudio-sued` | Dachstudio Süd mit Dachflächenfenster 35° (Region C, leicht, Sonnenschutzglas + Außenmarkise) | 19,3 % | **0,0117** | **0,0946** | `0.078` / `+0.0155` (S3=+0.0167, S4=-0.0156) | Verzichtsroute b (erfüllt) | [`SW-03-dachstudio-sued.json`](cases/SW-03-dachstudio-sued.json) |
| `SW-04-buero-s1-s6` | Einzelbüro NWG (Region C, mittel, hohe Nachtlüftung, passive Kühlung — S1 bis S6) | 26,7 % | **0,0821** | **0,2092** | `0.113` / `-0.0007` (S3=+0.0112, S4=-0.0044, S5=+0.0500, S6=+0.0400) | Erfüllt | [`SW-04-buero-s1-s6.json`](cases/SW-04-buero-s1-s6.json) |
| `SW-05-buero-simulation` | Büro mit vollverglaster Südwest-Fassade (Region C, f_W,g = 62 %, Innen-Blendschutz → Simulation) | 62,0 % | **0,1875** | **-0,0353** | `0.006` / `-0.0413` | Nicht erfüllt (Simulation / Nachbesserung) | [`SW-05-buero-simulation.json`](cases/SW-05-buero-simulation.json) |

### Hinweise zu den Fällen

- **`SW-01a` vs. `SW-01b`:** Identisches Wohnzimmer (25 m², Region B, schwere Bauart, erhöhte Nachtlüftung). Ohne Sonnenschutz verfehlt der Raum den Grenzwert ($0{,}1320 > 0{,}1222$); mit weißem Außenrollladen (Tabelle 10 Zeile 6, $F_C = 0{,}14$) sinkt $S_{\text{vorh}}$ auf `0,0185`, und zusätzlich greift Verzichtsroute b.
- **`SW-02`:** Schlafzimmer Ost mit $f_{W,g} = 8{,}9\,\% < 10\,\%$ → Nachweisverzicht über Tabelle 7 (Route a).
- **`SW-03`:** Dachstudio mit 35°-Dachflächenfenster in Klimaregion C — zeigt das Zusammenspiel aus Sonnenschutzglas-Zuschlag $S_3 = +0{,}0167$ und Dachflächenfenster-Abschlag $S_4 = -0{,}0156$.
- **`SW-04`:** Nichtwohn-Büro in Klimaregion C — prüft gleichzeitig **alle sechs Teilwerte** $S_1$ bis $S_6$ (inkl. Nordfenster-Bonus $S_5 = +0{,}0500$ und passiver Kühlung $S_6 = +0{,}0400$).
- **`SW-05`:** Vollverglastes Südwest-Büro ($f_{W,g} = 62\,\%$, Innen-Blendschutz) → $S_{\text{zul}}$ wird negativ (`-0,0353`); der Nachweis erfordert bauliche Nachbesserung oder eine thermische Gebäudesimulation nach Abschnitt 8.5 ($\theta_{b,\text{op}} = 27\text{ °C}$, Grenzwert `500 Kh/a`).
