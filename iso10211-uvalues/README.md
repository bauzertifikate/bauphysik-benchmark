# Modul 3: Numerische Wärmebrücken (`ISO 10211`) & Bauteil-U-Werte (`ISO 6946`, `ISO 10077-1`)

Verifikation unseres deterministischen Rust-/WebAssembly-Finite-Volumen-Lösers gegen sämtliche vier amtlichen Referenzfälle aus **DIN EN ISO 10211:2018-03 Anhang C (2D und 3D)** sowie reproduzierbare Bauteil- und Fenster-Referenzfälle nach **DIN EN ISO 6946:2018-03** und **DIN EN ISO 10077-1:2020-10**.

## 1. DIN EN ISO 10211:2018-03 Anhang C (2D & 3D Verifikation)

Verfahren: knotenzentrierte Finite Volumen auf rektilinearem Gitter, konjugierte Gradienten mit unvollständiger Cholesky-Vorkonditionierung, deterministisch einsträngig (plattformunabhängig bitidentische Ergebnisse in Rust und WebAssembly).

| Referenzfall | Dim. | Gitter / Unbekannte | Unser Ergebnis vs. Norm-Referenz | Max. Abweichung | Normgrenze | Energiebilanz-Residuum | Status |
|---|---|---|---|---|---|---:|:---:|
| **Fall 1** (Säule, 28 Punkte) | 2D | 3.200 Zellen (83 Iter.) | 28 Gitterpunkte vs. analytische Reihe / Drucktabelle | **0,0022 K** (analyt.) / 0,0463 K (Tab.) | ≤ 0,1 K | — | **Bestanden** |
| **Fall 2** (Alu-Profil, A–I) | 2D | 43.818 Zellen (692 Iter.) | $\Phi = 9,4923$ W/m (Ref. `9,50`) · 9 Punkte A–I | **0,0387 K** / **0,0077 W/m** | ≤ 0,1 K / ≤ 0,1 W/m | `4.5e-10` | **Bestanden** |
| **Fall 3** (Balkon-Ecke, 3 Umg.) | 3D | 404.796 Zellen (268.588 Unb.) | $\theta_{\min,\alpha} = 11,330$ °C (`11,32`), $\theta_{\min,\beta} = 11,121$ °C (`11,11`), $\Phi_\gamma = 60,05$ W (`59,98`) | **0,0108 K** / **0,155 %** | ≤ 0,1 K / ≤ 1,0 % | `1.7e-11` | **Bestanden** |
| **Fall 4** (Stahlstab in Dämmung) | 3D | 511.560 Zellen (269.643 Unb.) | $\Phi = 0,54054$ W (`0,540`), $\theta_{\max,\text{ext}} = 0,8032$ °C (`0,805`) | **0,0018 K** / **0,100 %** | ≤ 0,005 K / ≤ 1,0 % | `2.0e-12` | **Bestanden** |

> **Gitterverfeinerung (ISO 10211 § 7.2.7):** Bei Verdopplung der Zellenzahl in Fall 2 ändert sich der Wärmestrom um lediglich **0,0046 %** (Normgrenze ≤ 1,0 %). Die Leitwertmatrix-Asymmetrie in Fall 3 beträgt `1.8e-11`.

## 2. DIN EN ISO 6946:2018-03 — Opake Bauteile (direkt per API `iso6946.component_u_value`)

| ID | Bauteilaufbau | $R_{si}$ / $R_{se}$ | $R_{\text{tot}}$ [m²·K/W] | **$U$-Wert [W/(m²·K)]** | Besonderheit | Eingabe |
|---|---|---|---:|---:|---|---|
| `U-01-wdvs-mauerwerk` | Außenwand WDVS (24 cm Mauerwerk + 16 cm EPS 035) | 0,13 / 0,04 | 5,2029 | **0,1922** | — | [`U-01-wdvs-mauerwerk.json`](iso6946/U-01-wdvs-mauerwerk.json) |
| `U-02-holzstaender-inhomogen` | Holzständer-Außenwand (inhomogene Gefachdämmung 14 % Holz / 86 % MiWo 035 + 6 cm Holzfaser) | 0,13 / 0,04 | 6,1059 | **0,1638** | Inhomogen 6.7.2: $R_T' = 6,329$, $R_T'' = 5,883$ (rel. Fehler 3,65 %) | [`U-02-holzstaender-inhomogen.json`](iso6946/U-02-holzstaender-inhomogen.json) |
| `U-03-flachdach-warm` | Flachdach massiv (20 cm Stahlbeton + 22 cm PUR 024, Wärmestrom aufwärts) | 0,10 / 0,04 | 9,4524 | **0,1058** | — | [`U-03-flachdach-warm.json`](iso6946/U-03-flachdach-warm.json) |
| `U-04-kellerdecke-gedaemmt` | Kellerdecke (18 cm Stahlbeton + 10 cm MiWo 035 gegen unbeheizten Keller, abwärts) | 0,17 / 0,17 | 4,3183 | **0,2316** | Wärmestrom abwärts, $R_{si}$ beidseitig (6.8) | [`U-04-kellerdecke-gedaemmt.json`](iso6946/U-04-kellerdecke-gedaemmt.json) |

## 3. DIN EN ISO 10077-1:2020-10 — Fenster & Türen (direkt per API `iso10077.assembly_u_value`)

| ID | Element | Gesamtfläche [m²] | Rahmenanteil | $L_{\text{Füllung}}$ / $L_{\text{Rahmen}}$ / $L_{\text{Rand}}$ [W/K] | **$U_W$ / $U_D$ [W/(m²·K)]** | Eingabe |
|---|---|---:|---:|---|---:|---|
| `W-01-fenster-2fach-pvc` | Standardfenster 1,23 × 1,48 m (2-fach WSV, PVC-Rahmen, Alu-Randverbund) | 1,820 | 30,0 % | 1,4014 / 0,7098 / 0,3632 | **1,3596** | [`W-01-fenster-2fach-pvc.json`](iso10077/W-01-fenster-2fach-pvc.json) |
| `W-02-fenster-3fach-holzalu` | Neubaufenster 1,23 × 1,48 m (3-fach WSV, Holz-Alu-Rahmen, warme Kante) | 1,820 | 30,0 % | 0,7644 / 0,5460 / 0,1589 | **0,8073** | [`W-02-fenster-3fach-holzalu.json`](iso10077/W-02-fenster-3fach-holzalu.json) |
| `W-03-haustuer-paneel-glas` | Haustür 1,10 × 2,18 m (Holz-Alu-Rahmen, gedämmtes Paneel + 3-fach Glaslichtausschnitt) | 2,398 | 30,0 % | 1,1117 / 0,8640 / 0,1160 | **0,8723** | [`W-03-haustuer-paneel-glas.json`](iso10077/W-03-haustuer-paneel-glas.json) |
