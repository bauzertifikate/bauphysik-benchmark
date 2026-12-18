# Auslegungsregister: DIN/TS 18599 & Gebäudeenergierecht

Dieses Dokument dokumentiert Stellen in **DIN/TS 18599:2025-10**, **DIN V 18599:2018-09**, **GEG 2024** und **GModG 2027**, an denen der Norm- oder Gesetzestext eine Frage offen lässt, eine Formel widersprüchlich druckt oder unterschiedliche Lesarten zulässt.

Jeder Eintrag nennt:
1. die exakte Fundstelle in Norm oder Gesetz,
2. den konkreten Befund,
3. die von unserem Rechenkern (Version `1.15.0`) gewählte Festlegung und ihre Begründung,
4. ob der Punkt bereits in einer Auslegung geklärt oder offen zur Diskussion gestellt ist.

> **Einladung an Hochschulen, Normungsgremien und Softwarehersteller:** Wenn Sie eine der folgenden Stellen abweichend auslegen oder eine offizielle Klärung (z. B. durch DIN oder BBSR/IBP) vorliegt, freuen wir uns über ein GitHub Issue mit Angabe der Kennung (`A-01` bis `A-10`).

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
| **A-09** | DIN V 18599-2:2018-09 Gl. 79 & Gl. B.2 | Bekannte Druckfehler der Ausgabe 2018-09 (Klammerung $n_{nutz}$, $H_{T,WB}$) | Korrigiert nach Änderungsvermerk / BfEE |
| **A-10** | DIN V 18599-8:2018-09 Gl. 124, S. 37, Tab. 15 | Druckfehler Ausgabe 2018-09 (Divisor 100, $f_e$-Formel, Juli 17 Uhr `208,7`) | Korrigiert (konsistent zu Teil 5 & 2025-10) |

---

## Einzeleinträge

### A-01 · Solarertrag: `e_sol,ce + e_sol,d` vs. Produkt (`DIN/TS 18599-5:2025-10 Gl. 93`)

- **Befund:** In DIN/TS 18599-5:2025-10 druckt Gleichung 93 im Nenner des solaren Ertrags zur Heizungsunterstützung die Summe $e_{sol,ce} + e_{sol,d}$. Da beide Aufwandszahlen in der Größenordnung von $1{,}0$ liegen, halbiert die Summe den Solarertrag rechnerisch gegenüber dem Produkt $e_{sol,ce} \cdot e_{sol,d}$, das DIN/TS 18599-8 an derselben Stelle verwendet.
- **Unsere Festlegung (`solar-yield-expenditure = product`):** Division durch das Produkt $e_{sol,ce} \cdot e_{sol,d}$, analog zu Teil 8.
- **Status:** Als offensichtlicher Druckfehler an DIN gemeldet; in jedem betroffenen Ergebnis als Annahme ausgewiesen.

### A-02 · Wärmepumpe: Unterste Temperaturklasse (`DIN/TS 18599-5:2025-10 Anhang B.3`)

- **Befund:** Der Text in Abschnitt B.3.3.1 ordnet die kälteste Temperaturklasse vollständig dem untersten Bin zu. Die abgedruckte Gleichung B.33 schneidet demgegenüber die Hälfte dieses Bins ab.
- **Unsere Festlegung (`heat-pump-lowest-bin = whole`):** Die kälteste Temperaturklasse umfasst den vollständigen untersten Bin gemäß dem Text in B.3.3.1.
- **Status:** Offen mit DIN; Auswirkung sichtbar bei monovalenten und bivalenten Luft/Wasser-Wärmepumpen im kalten Winterbereich.

### A-03 · Wärmepumpe: Heizgrenze auf ganzem Grad (`DIN/TS 18599-5:2025-10 Gl. B.31, Tabelle 39`)

- **Befund:** Nach Gleichung B.31 liegen die Temperaturbins bei $j \pm 0{,}5\text{ K}$, sodass ein Bin an einer ganzzahligen Heizgrenze (z. B. 12 °C oder 15 °C) exakt zur Hälfte zählt. In Tabelle 39 addieren sich die abgedruckten Zellen jedoch nicht konsistent zur Gesamtstundenzahl.
- **Unsere Festlegung (`heat-pump-heating-limit-bin = half`):** Der Bin auf der ganzzahligen Heizgrenze zählt exakt halb gemäß Gleichung B.31.
- **Status:** Offen mit DIN.

### A-04 · Mindestvolumenstrom der Überströmung (`DIN/TS 18599-5:2025-10 Abschn. 6.3.2.7`)

- **Befund:** Abschnitt 6.3.2.7 nennt in der Ausgabe 2025-10 für den Mindestvolumenstrom der Überströmung den Zahlenwert `0,02 l/kWh`, dessen Einheit physikalisch nicht unmittelbar zu einem Volumenstrom je Wärmeleistung passt.
- **Unsere Festlegung:** Auswertung konsistent zu den historischen Vergleichsrechnungen (EnEV 2014) und ausdrücklicher Ausweis als offener Punkt in den Ergebnisannahmen.
- **Status:** Einheit in der Norm klärungsbedürftig.

### A-05 · Konvergenzkriterium der Iteration (`DIN/TS 18599-1:2025-10 Abschn. 9.3`)

- **Befund:** Abschnitt 9.3 fordert eine Abbruchgrenze von 0,1 % zwischen zwei Iterationsschritten (bei höchstens zehn Durchläufen), benennt aber weder eindeutig, auf welche Bilanzgröße der relative Unterschied bezogen wird, noch wie bei Mehrzonengebäuden aggregiert wird.
- **Unsere Festlegung (`convergence-measure = annual-useful-heat`):** Relative Änderung des Jahres-Heizwärmebedarfs $|\Delta Q_{h,b}| / \max(Q_{h,b})$; bei mehreren Zonen ist die größte Änderung über alle Zonen maßgebend. Konvergiert eine Bilanz nach zehn Durchläufen nicht, bleibt das Ergebnis stehen und trägt die Warnung `not-converged` samt letzter Abweichung.
- **Status:** Norm-Wahlmöglichkeit, in `kernel.basis` explizit ausgewiesen.

### A-06 · Rückkopplung von Kälteanlagenverlusten (`DIN/TS 18599-7:2025-10 Anhang C vs. Abschn. 6.2.3`)

- **Befund:** Für die Rückführung der eigenen Verluste einer Kälteanlage in den Kühlbedarf der gekühlten Zone beschreibt der normative Anhang C ein iteratives Verfahren, das sich von der Darstellung in Abschnitt 6.2.3 unterscheidet.
- **Unsere Festlegung (`cooling-losses-feedback = annex-c`):** Berechnung nach dem normativen Anhang C, iteriert bis zur Konvergenz des Jahres-Kühlbedarfs $Q_{c,b}$ (0,1 %, max. 10 Durchläufe); die Heizbilanz übernimmt diese Verluste nicht.
- **Status:** Norm-Wahlmöglichkeit, in `kernel.basis` explizit ausgewiesen.

### A-07 · Teilbeheizung in Mehrzonengebäuden (`DIN/TS 18599-2:2025-10 Abschn. 6.1.2.4`)

- **Befund:** Die Teilbeheizung wird in Abschnitt 6.1.2.4 für das Einzonen-Wohngebäude beschrieben; bei Mischgebäuden mit Wohn- und Nichtwohnzonen ist die Abgrenzung nicht ausdrücklich formuliert.
- **Unsere Festlegung (`partial-heating = residential-zone`):** Teilbeheizung gilt ausschließlich für die Wohnzone(n) auf Basis ihrer eigenen Auslegungslast und Fläche; Nichtwohnzonen erhalten keine Teilbeheizung. Ein unbekannter Anteil $a_{tb}$ wird nach 6.1.2.4 aus der Fläche je Wohneinheit bestimmt und als Annahme genannt.
- **Status:** Norm-Wahlmöglichkeit.

### A-08 · Bedarfsausweis unter GEG 2024: Heizwert $H_i$ vs. Brennwert $H_s$ (`GEG 2024 § 86, Anlage 10`)

- **Befund:** Anders als für den Verbrauchsausweis (Bekanntmachung 2021 Nr. 2) schreibt das GEG 2024 in § 86 und Anlage 10 für den Bedarfsausweis nicht ausdrücklich vor, ob Endenergie und Effizienzklasse auf den Heizwert ($H_i$) oder den Brennwert ($H_s$) bezogen auszugeben sind. (Erst das GModG 2027 stellt eindeutig auf Brennwert $H_s$ um.)
- **Unsere Festlegung (`final-energy-calorific-value = net` unter `geg-2024`):** Ausgabe auf den Heizwert $H_i$, entsprechend der dena-Empfehlung und dem Verbrauchsausweis: Brennstoff-Endenergie nach DIN V 18599-1:2018-09 Gl. 19 geteilt durch $H_s/H_i$ aus Tabelle B.1 (Gl. 20); Primärenergie und CO₂ nach Anlage 4 und 9 auf denselben $H_i$-Werten. Unter `gmodg-2027` einheitlich auf $H_s$.
- **Status:** Dokumentierte Rechtsauslegung (entscheidend beim Vergleich verschiedener Programme unter GEG 2024!).

### A-09 · Bekannte Druckfehler in `DIN V 18599-2:2018-09` (Gl. 79, Gl. 83, Gl. B.2)

- **Befund:**
  1. In Gleichung 79 (und analog Gleichung 83 bei mechanischer Lüftung) setzt der Druck der Ausgabe 2018-09 die Klammern so, dass sich $n_{nutz}$ wegkürzt.
  2. In Gleichung B.2 fehlt der Wärmebrückenanteil $H_{T,WB}$ in der Auslegungsheizlast $\Phi_{h,max}$.
- **Unsere Festlegung:** Beide Druckfehler sind korrigiert – Gl. 79/83 gemäß DIN-Änderungsvermerk, Gl. B.2 gemäß BfEE-Bericht (inkl. $H_{T,WB}$).
- **Status:** Fachlich etablierte Korrektur; Abweichungen zu älteren Programmen ohne diese Korrekturen betreffen gezielt den Heizwärmebedarf $Q_{h,b}$ unter `geg-2024`.

### A-10 · Druckfehler in `DIN V 18599-8:2018-09` (Gl. 124, S. 37, Tabelle 15)

- **Befund:**
  1. Gleichung 124 druckt für die Kessel-Hilfsenergie im Warmwasserbetrieb den Divisor `100` bei Ergebnis in kW (konsistent zu Teil 5 ist die Umrechnung über 1.000 W/kW bzw. kW-Eingang).
  2. Auf Seite 37 wird der Exponent/Faktor $b$ unter der Formel für $f_e$ der Zirkulationspumpe erläutert, fehlt aber im Formelausdruck selbst.
  3. In Tabelle 15 (Einstrahlung Solaranlage) druckt die Zeile Juli 17 Uhr `208,7` statt `280,7` (Zahlendreher gegenüber Teil 5 Tabelle 30 und Tabelle 14 mit $f = 0{,}92$).
- **Unsere Festlegung:** Konsistente Korrektur aller drei Stellen im Einklang mit Teil 5 und der Folgeausgabe DIN/TS 18599:2025-10.
- **Status:** Dokumentierte Korrektur; erkennbar im Benchmarkfall `04-mfh-1978-fw-solar` unter `geg-2024`.

---

## Weitere Hinweise aus dem Übergang auf das GModG 2027

- **PV-Verweis in § 23 GModG 2027:** Der Gesetzestext nennt für das Ertragsverfahren redaktionell „DIN/TS 18955-09“; gemeint ist ersichtlich **DIN/TS 18599-9**.
- **Referenzgebäude Nichtwohngebäude (`GModG 2027 Anlage 2`):** Für die Referenz-Übergabestation nach Anlage 2 Nr. 4.1 nennt das Gesetz keine eigene Nennleistung (wir setzen sie analog zu DIN/TS 18599-5 6.5.9 aus der größeren Last an), und für den Referenz-Außenluftvolumenstrom setzen wir $\dot{V}_A$ nach DIN/TS 18599-10 Tabelle 7 (§ 25 Abs. 4 GModG 2027) an. Beide Punkte beeinflussen $q_{p,ref}$ in den Benchmarkfällen `05-nwg-buero-gas` und `06-nwg-buero-rlt-2z` und sind ausdrücklich Gegenstand des fachlichen Vergleichs.
