# Auslegungsregister: DIN/TS 18599, DIN/TS 12831-1, ISO 10211 & DIN 4108-2

Dieses Register dokumentiert Stellen in den deutschen und europäischen Bauphysik-Normen, an denen der Norm- oder Gesetzestext eine Frage offen lässt, eine Formel widersprüchlich druckt oder unterschiedliche Lesarten zulässt.

Jeder Eintrag nennt die exakte Fundstelle, den Befund, die von unserem Rust-Rechenkern (`1.15.0`) gewählte Festlegung und den Status.

> **Einladung an Hochschulen, Normungsgremien und Softwarehersteller:** Wenn Sie eine dieser Stellen abweichend auslegen oder eine offizielle Klärung vorliegt, freuen wir uns über ein GitHub Issue mit Angabe der Kennung (`A-01` bis `D-04`).

---

## Übersicht

| ID | Norm / Gesetz | Thema | Status |
|---|---|---|---|
| **A-01** | DIN/TS 18599-5:2025-10 Gl. 93 | Solarertrag: Summe vs. Produkt von $e_{sol,ce}$ und $e_{sol,d}$ | Offen / Anfrage an DIN |
| **A-02** | DIN/TS 18599-5:2025-10 Anhang B.3 | Wärmepumpe: unterste Temperaturklasse (Text B.3.3.1 vs. Gl. B.33) | Offen / Anfrage an DIN |
| **A-03** | DIN/TS 18599-5:2025-10 Gl. B.31, Tab. 39 | Wärmepumpe: Bin an ganzzahliger Heizgrenze & Tabellensumme | Offen / Anfrage an DIN |
| **A-04** | DIN/TS 18599-5:2025-10 Abschn. 6.3.2.7 | Mindestvolumenstrom der Überströmung: gedruckte Einheit `0,02 l/kWh` | Offen |
| **A-05** | DIN/TS 18599-1:2025-10 Abschn. 9.3 | Konvergenzkriterium (0,1 %): Bezugsgröße & Mehrzonen-Aufteilung | Norm-Wahlmöglichkeit |
| **A-06** | DIN/TS 18599-7:2025-10 Anhang C vs. 6.2.3 | Rückkopplung von Kälteanlagenverlusten in den Kühlbedarf | Norm-Wahlmöglichkeit |
| **A-07** | DIN/TS 18599-2:2025-10 Abschn. 6.1.2.4 | Teilbeheizung bei Gebäuden mit mehreren Zonen | Norm-Wahlmöglichkeit |
| **A-08** | GEG 2024 § 86, Anlage 10 | Bedarfsausweis: Heizwert $H_i$ vs. Brennwert $H_s$ als Ausweisgröße | Festlegung (dena-Empfehlung) |
| **A-09** | DIN V 18599-2:2018-09 Gl. 79, 83, B.2 | Bekannte Druckfehler der Ausgabe 2018-09 (Klammerung $n_{nutz}$, $H_{T,WB}$) | Korrigiert nach Änderungsvermerk / BfEE |
| **A-10** | DIN V 18599-8:2018-09 Gl. 124, S. 37, Tab. 15 | Druckfehler Ausgabe 2018-09 (Divisor 100, $f_e$-Formel, Juli 17 Uhr `208,7`) | Korrigiert (konsistent zu Teil 5 & 2025-10) |
| **B-01** | DIN/TS 12831-1:2020-04 Tab. 5 vs. Kaltraum | Unbeheizte Keller und Dachräume: $f_1$-Faktor vs. unbeheizte Raumzone | Modellierungsentscheidung |
| **B-02** | DIN EN 12831-1:2017-09 Gl. 7 / TS Tab. 2 | Wärmebrückenzuschlag $\Delta U_{TB}$ an Wohnungstrennwänden (`iaBE`) | Normtreu (kein $\Delta U_{TB}$ an Innenbauteilen) |
| **B-03** | DIN/TS 12831-1:2020-04 Abschn. 4.3.2 / Tab. 3 | $U_{\text{equiv}}$ gegen Erdreich: raumweise vs. gebäudeweise $B'$ & Stützstellen | Norm-Wahlmöglichkeit |
| **C-01** | DIN EN ISO 10211:2018-03 Anhang C Fall 1 | Unstetige Randbedingung an der Ecke $(0, 2)$ zweier Dirichletränder | Diskretisierungsfestlegung |
| **C-02** | DIN EN ISO 6946:2018-03 Abschn. 6.7.2 | Inhomogene Schichten: zulässiger relativer Fehler $(R_T' - R_T'') / (2 R_T)$ | Norm-Grenzwertprüfung |
| **D-01** | DIN 4108-2:2026-05 Tab. 7 & Tab. 10 Fn. e | Himmelsrichtungssektoren (±22,5°) und Fenster auf Sektorgrenzen | Strenge Festlegung |
| **D-02** | DIN 4108-2:2026-05 Abschn. 8.3.2 Route b | „Ost, Süd oder West“ (inkl. SO/SW & horizontale Oberlichter) | Strenge Festlegung |
| **D-03** | DIN 4108-2:2026-05 Tab. 8 Fn. h ($S_5$ vs. $F_S$) | Doppelzählung Eigenverschattung: $S_5 = 0$, sobald $F_S$ sie enthält | Normtreu (streng) |
| **D-04** | DIN 4108-2:2026-05 Abschn. 8.5 & 8.5.2 | Übertemperaturgradstunden-Formel und fehlende Heizperioden-Definition | Offen / Anfrage an DIN |

---

## Teil A · DIN/TS 18599 & Gebäudeenergierecht (`A-01` bis `A-10`)

### A-01 · Solarertrag: `e_sol,ce + e_sol,d` vs. Produkt (`DIN/TS 18599-5:2025-10 Gl. 93`)
Gl. 93 druckt im Nenner des solaren Ertrags zur Heizungsunterstützung die Summe $e_{sol,ce} + e_{sol,d}$, was den Ertrag rechnerisch halbiert. Unser Kern teilt wie DIN/TS 18599-8 durch das Produkt $e_{sol,ce} \cdot e_{sol,d}$ (`solar-yield-expenditure = product`). Offen mit DIN; als Annahme ausgewiesen.

### A-02 · Wärmepumpe: Unterste Temperaturklasse (`DIN/TS 18599-5:2025-10 Anhang B.3`)
Abschnitt B.3.3.1 ordnet der kältesten Temperaturklasse den gesamten untersten Bin zu; Gl. B.33 lässt die Hälfte weg. Unser Kern folgt dem Text B.3.3.1 (`heat-pump-lowest-bin = whole`). Offen mit DIN.

### A-03 · Wärmepumpe: Heizgrenze auf ganzem Grad (`DIN/TS 18599-5:2025-10 Gl. B.31, Tabelle 39`)
Nach Gl. B.31 liegen die Temperaturbins bei $j \pm 0{,}5\text{ K}$, sodass ein Bin an einer ganzzahligen Heizgrenze halb zählt; die Zellen der Tabelle 39 summieren sich nicht konsistent. Unser Kern rechnet gemäß Gl. B.31 halb (`heat-pump-heating-limit-bin = half`). Offen mit DIN.

### A-04 · Mindestvolumenstrom der Überströmung (`DIN/TS 18599-5:2025-10 Abschn. 6.3.2.7`)
Abschnitt 6.3.2.7 druckt `0,02 l/kWh`, deren Einheit nicht unmittelbar zu einem Volumenstrom je Wärmeleistung passt. Auswertung konsistent zu historischen Vergleichsfällen, offen in den Annahmen ausgewiesen.

### A-05 · Konvergenzkriterium der Iteration (`DIN/TS 18599-1:2025-10 Abschn. 9.3`)
Die Norm nennt 0,1 % Abbruchgrenze (max. 10 Durchläufe), legt aber Bezugsgröße und Mehrzonen-Aggregation nicht fest. Unser Kern prüft $|\Delta Q_{h,b}| / \max(Q_{h,b})$ des Jahres (bei mehreren Zonen die größte Zonenabweichung) und warnt mit `not-converged` (`convergence-measure = annual-useful-heat`).

### A-06 · Rückkopplung von Kälteanlagenverlusten (`DIN/TS 18599-7:2025-10 Anhang C vs. 6.2.3`)
Unser Kern verwendet den normativen Anhang C, iteriert auf 0,1 % des Jahres-Kühlbedarfs $Q_{c,b}$ (max. 10 Durchläufe), statt Abschnitt 6.2.3 (`cooling-losses-feedback = annex-c`).

### A-07 · Teilbeheizung in Mehrzonengebäuden (`DIN/TS 18599-2:2025-10 Abschn. 6.1.2.4`)
Bei Gebäuden mit mehreren Zonen bleibt die Teilbeheizung auf Wohnzonen beschränkt (`partial-heating = residential-zone`); Nichtwohnzonen erhalten keine Teilbeheizung.

### A-08 · Bedarfsausweis unter GEG 2024: Heizwert $H_i$ vs. Brennwert $H_s$ (`GEG 2024 § 86, Anlage 10`)
Das GEG 2024 legt im Gesetzestext nicht ausdrücklich fest, ob der Bedarfsausweis auf $H_i$ oder $H_s$ ausweist. Unser Kern folgt unter `geg-2024` der dena-Empfehlung und weist auf $H_i$ aus (`final-energy-calorific-value = net`); unter `gmodg-2027` einheitlich auf $H_s$.

### A-09 · Bekannte Druckfehler in `DIN V 18599-2:2018-09` (Gl. 79, Gl. 83, Gl. B.2)
Die Klammerung in Gl. 79/83 (wegfallendes $n_{nutz}$) und das fehlende $H_{T,WB}$ in Gl. B.2 ($\Phi_{h,max}$) sind gemäß DIN-Änderungsvermerk bzw. BfEE-Bericht korrigiert.

### A-10 · Druckfehler in `DIN V 18599-8:2018-09` (Gl. 124, S. 37, Tabelle 15)
Divisor `100` in Gl. 124, fehlendes $b$ in der $f_e$-Formel auf S. 37 und Zahlendreher `208,7` statt `280,7` (Juli, 17 Uhr) in Tabelle 15 sind konsistent zu Teil 5 und DIN/TS 18599:2025-10 korrigiert.

---

## Teil B · Raumweise Heizlast (`DIN EN 12831-1` / `DIN/TS 12831-1:2020-04`, `B-01` bis `B-03`)

### B-01 · Unbeheizte Keller und Dachräume: Tabelle-5-Grenze ($f_1$) vs. unbeheizter Raum (`DIN/TS 12831-1:2020-04 Tab. 5`)
- **Befund:** In der Praxis behandeln manche Heizlastprogramme unbeheizte Keller und Dachräume als eigene unbeheizte Räume mit berechneter oder angenommener Gleichgewichtstemperatur, während DIN/TS 12831-1 Tabelle 5 pauschale Temperaturkorrekturfaktoren $f_1$ vorgibt (z. B. Zeile 10 Keller $f_1 = 0{,}50$, Zeile 7 Dachraum ungedämmt $f_1 = 0{,}80$).
- **Auswirkung:** Im Benchmarkfall `HL-01a` vs. `HL-01b` verschiebt bereits die Wahl von 8 °C Keller / 0 °C Dachraum die Gebäudeheizlast von **9.286,6 W auf 10.402,3 W (+12 %)**. Bei hochgedämmten Gebäuden mit großen Dach-/Kellerflächen kann der Unterschied über **40 %** betragen und führt zu über- oder unterdimensionierten Wärmepumpen.
- **Unsere Festlegung:** Unbeheizte Nebenräume ohne gesicherten Temperaturbeleg bleiben normtreu an den Grenzflächen der DIN/TS Tabelle 5; bekannte Temperaturen werden nur bei expliziter Eingabe verwendet und im Ergebnis ausgewiesen.

### B-02 · Wärmebrückenzuschlag $\Delta U_{TB}$ an Wohnungstrennwänden (`DIN EN 12831-1 Gl. 7`)
- **Befund:** Der pauschale Wärmebrückenzuschlag (DIN/TS Tabelle 2 Fälle A–D) gilt nach DIN EN 12831-1 Gl. 7 für Bauteile gegen Außenluft, Erdreich und unbeheizte Räume (`ie`, `ig`, `iae`), nicht aber für Innenbauteile zu Nachbarräumen oder Nachbar-Nutzungseinheiten (`ia`, `iaBE`).
- **Unsere Festlegung:** `HL-03` weist exakt $\Delta U_{TB} = 0$ auf der Wohnungstrennwand (`iaBE`) und $\Delta U_{TB} = 0{,}10\text{ W/(m}^2\cdot\text{K)}$ auf der Wand zum unbeheizten Treppenhaus (`iae`, Tabelle 5 Zeile 9, $f_1 = 0{,}30$) aus.

### B-03 · Erdreichberührte Bauteile: $U_{\text{equiv}}$ und $B'$ (`DIN/TS 12831-1 Abschn. 4.3.2, Tab. 3`)
- **Befund:** Beim äquivalenten Wärmedurchgangskoeffizienten $U_{\text{equiv}}$ gegen Erdreich hängen die Werte von der Wahl des charakteristischen Bodenplattenmaßes $B'$ (gebäudeweise vs. raumweise) sowie der Interpolation zwischen den Tabellenstützstellen ab.
- **Unsere Festlegung:** In `HL-02` wird $B' = A_G / (0{,}5 \cdot P)$ gebäudeweise nach TS 4.3.2 gebildet; der verwendete $U_{\text{equiv}}$-Wert sowie $f_{\theta,\text{ann}} = 1{,}45$ und $f_{GW}$ werden je Bauteil mit Quellenverweis protokolliert.

---

## Teil C · Numerische Wärmebrücken & U-Werte (`ISO 10211`, `ISO 6946`, `C-01` bis `C-02`)

### C-01 · Unstetige Randbedingung in `DIN EN ISO 10211:2018-03` Anhang C Fall 1
- **Befund:** An der Ecke $(x = 0, y = 2)$ treffen zwei vorgeschriebene Oberflächentemperaturen unmittelbar aufeinander (`0 °C` und `20 °C`).
- **Unsere Festlegung:** Bei knotenzentrierten Finiten Volumen erhält der Eckknoten den Mittelwert (`10,0 °C`), ausdrücklich als Festlegung (`StandIn`) markiert; im Inneren erreicht der Löser auf dem 40×80-Gitter **0,0022 K** Maximalabweichung gegenüber der exakten Fourier-Reihe (Normgrenze `0,1 K`).

### C-02 · Inhomogene Bauteilschichten nach `DIN EN ISO 6946:2018-03` Abschn. 6.7.2
- **Befund:** Bei Gefachdämmungen (z. B. Holzständerwand `U-02`, 14 % Holz / 86 % Mineralwolle) verlangt die Norm die Berechnung von oberem ($R_T'$) und unterem ($R_T''$) Grenzwert sowie die Prüfung der relativen Abweichung; überschreitet $R_T'/R_T''$ die Anwendungsgrenze (1,5), ist numerisch nach ISO 10211 zu rechnen.
- **Unsere Festlegung:** Jede inhomogene Berechnung liefert $R_T'$, $R_T''$ und den relativen Fehler explizit mit zurück (bei `U-02`: $R_T' = 6{,}329$, $R_T'' = 5{,}883$, rel. Fehler `3,65 %` → zulässig).

---

## Teil D · Sommerlicher Wärmeschutz (`DIN 4108-2:2026-05`, `D-01` bis `D-04`)

### D-01 · Himmelsrichtungssektoren und Fenster auf Sektorgrenzen (`DIN 4108-2:2026-05` Tab. 7, Tab. 10 Fn. e)
- **Befund:** Nur Fußnote e zu Tabelle 10 definiert die Orientierungssektoren explizit als ±22,5°; für Tabelle 7, $S_5$ und Verzichtsroute b fehlen eigene Grenzdefinitionen.
- **Unsere Festlegung:** Einheitliche Verwendung der ±22,5°-Sektoren; liegt ein Fenster exakt auf einer Sektorgrenze, wird es beiden angrenzenden Sektoren zugeordnet und erhält die strengere Anforderung.

### D-02 · Richtungsangabe „Ost, Süd oder West“ in Verzichtsroute b (`DIN 4108-2:2026-05` Abschn. 8.3.2)
- **Befund:** Der Wortlaut benennt „Ost, Süd oder West“ ohne Zwischenrichtungen und horizontale Oberlichter explizit auszubuchstabieren.
- **Unsere Festlegung:** Jeder Sektor von Ost über Süd bis West (inkl. Südost und Südwest) sowie horizontale Oberlichter unterliegen der Sonnenschutzanforderung der Route b; innenliegende Vorrichtungen (Tabelle 13) qualifizieren nicht für Route b.

### D-03 · Eigenverschattung $S_5$ bei gleichzeitigem Ansatz von $F_S$ (`DIN 4108-2:2026-05` Tab. 8 Fn. h)
- **Befund:** Fußnote h schließt eine Doppelanrechnung von Eigenverschattung über $F_S$ und den Zuschlag $S_5$ aus.
- **Unsere Festlegung:** Sobald $F_S$ Eigenverschattung des Gebäudes enthält, wird $S_5 = 0$ für dieses Fenster gesetzt – unabhängig von der Orientierung (strenge Lesart).

### D-04 · Übertemperaturgradstunden & Heizperiode bei Simulation (`DIN 4108-2:2026-05` Abschn. 8.5 & 8.5.2)
- **Befund:** Die Gleichung für Übertemperaturgradstunden ist in 8.5 nicht abgedruckt; ebenso definieren 8.5.2 f und i die Dauer der Heizperiode für die Nachtlüftungsbedingung nicht eindeutig.
- **Unsere Festlegung:** Standardformel $\sum \max(0, \theta_{\text{op}} - \theta_{b,\text{op}}) \cdot 1\text{ h}$ über die Bezugszeit, offen ausgewiesen; die Heizperiodenwahl ist als erforderliche Eingabe jeder Simulations-Engine dokumentiert.
