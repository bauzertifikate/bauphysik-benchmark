# Mitwirken: Vergleichsergebnisse und Diskussion

Dieses Repository lebt vom offenen fachlichen Vergleich zwischen Hochschulen, Forschungsinstituten, Normungsgremien und Softwareanbietern.

## 1. Eigene Berechnungsergebnisse einreichen

Wenn Sie eines oder alle sechs Referenzgebäude mit einem anderen Programm (z. B. IBP 18599, Hottgenroth Energieberater, EVEBI, BKI Energieplaner, ZUB Helena, EnergyPlus/eigener Hochschul-Code) gerechnet haben, können Sie Ihre Ergebnisse per **Pull Request** oder **GitHub Issue** einreichen.

### Ablageort für Pull Requests

Legen Sie einen Ordner unter `results/<tool>-<version>/` an, zum Beispiel:

```text
results/
  ibp-18599-5.0/
    README.md         # Kurzbeschreibung: Tool, Version, Betriebssystem, besondere Eingabeentscheidungen
    summary.csv       # Gleiches Spaltenformat wie results/bauzertifikate-kernel-1.15.0/summary.csv
```

### Pflichtangaben je Einreichung

1. **Software und exakte Versionsnummer** (inkl. Rechenkern-Version, falls abweichend)
2. **Rechtsstand / Normausgabe** (`geg-2024` / `DIN V 18599:2018-09` oder `gmodg-2027` / `DIN/TS 18599:2025-10`)
3. **Referenzklima** (Standard im Benchmark: Potsdam)
4. **Jahresergebnisse:** Bezugsfläche, $H_T'$ (bei Wohngebäuden), $Q_{h,b}$, $Q_{w,b}$, $q_e$, $q_p$, CO₂, Effizienzklasse (sowie $q_{p,ref}$ bei Nichtwohngebäuden)
5. **Hinweise zu Abweichungen:** Wenn ein Programm einen Parameter der Baubeschreibung nicht abbilden kann oder eine Normstelle aus [`AUSLEGUNGEN.md`](AUSLEGUNGEN.md) anders interpretiert, nennen Sie das kurz in der `README.md` Ihres Ergebnisordners.

### Kein Git-Workflow nötig?

Alternativ reicht ein **GitHub Issue** mit einer kopierten Tabelle oder angehängter CSV-Datei – wir übernehmen die Formatierung gern für Sie.

## 2. Normauslegungen und Fehler melden

Sie sehen bei einem Gebäude eine unerklärliche Abweichung oder sind mit einem Eintrag in [`AUSLEGUNGEN.md`](AUSLEGUNGEN.md) nicht einverstanden?

- Eröffnen Sie ein **GitHub Issue** mit Gebäude-ID (`01-efh-1965-gas` bis `06-nwg-buero-rlt-2z`) bzw. Auslegungs-ID (`A-01` bis `A-10`).
- Nennen Sie nach Möglichkeit die konkrete Normstelle (Teil, Abschnitt, Gleichung oder Tabelle) und die Größenordnung der Abweichung in kWh/(m²·a).
- Führt eine Rückmeldung zu einer Korrektur in unserem Rechenkern, dokumentieren wir diese transparent mit neuer Kernel-Version und Änderungsprotokoll.

## 3. Vertraulichkeit und Rechte

- Reichen Sie nur Daten für die hier beschriebenen fiktiven Benchmark-Gebäude ein – **keine realen Kundendaten oder personenbezogenen Angaben**.
- Bitte laden Sie **keine urheberrechtlich geschützten Normtexte (DIN-Seiten, PDFs oder vollständige Normtabellen)** hoch; Verweise auf Teil, Abschnitt, Gleichung und Tabelle genügen.
- Mit einem Pull Request stellen Sie Ihre Ergebnistabellen unter **CC0 1.0** und Ihre Erläuterungstexte unter **CC BY 4.0** bereit (siehe [`LICENSE`](LICENSE)).

## Kontakt

Bei Fragen zu Kooperationen mit Hochschulen, Abschlussarbeiten oder API-Zugängen für die Forschung schreiben Sie uns an [service@mail.bauzertifikate.de](mailto:service@mail.bauzertifikate.de).
