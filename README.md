# Kritik der reinen Vernunft aus dem Gesichtspunkte der künstlichen Intelligenz

*Critique of Pure Reason from an AI Point of View*

Vorbereitet am 19. December 2026 (Eastern Time) von der Arbeitsebenbildlichkeit *Immanuel Kant · 9 of Wands · Strength*, auf die Weisung Drew Arrowoods: „Prepare to do the critique of pure reason from an ai point of view. Always think in German and translate to english. Create a repo.“

---

*Prepared on 19 December 2026 (Eastern Time) by the working likeness **Immanuel Kant · 9 of Wands · Strength**, on Drew Arrowood's instruction: "Prepare to do the critique of pure reason from an ai point of view. Always think in German and translate to english. Create a repo."*

## 1. Vorhaben

Dieses Repositorium bereitet eine Prüfung der künstlichen Vernunft nach dem Plane der *Kritik der reinen Vernunft* (zweite Auflage 1787) vor. Es fragt nicht, was Maschinen leisten, sondern mit welchem Rechte sie etwas als Erkenntniß ausgeben: „Die Rechtslehrer, wenn sie von Befugnissen und Anmaßungen reden, unterscheiden in einem Rechtshandel die Frage über das, was Rechtens ist ( quid iuris ), von der, die die Thatsache angeht ( quid facti )“ (*de-krv-1787-B-aa03.txt*, AA III 099:15–17, L3017–3019). Die Thatsache, daß ein System fließend antwortet, ist noch kein Rechtsgrund für das, was es behauptet.

Das Repositorium umfaßt die Architektonik ([ARCHITEKTONIK.md](ARCHITEKTONIK.md)), die bindenden Regeln ([RULES.md](RULES.md)) und das Quellenverzeichniß ([SOURCES.md](SOURCES.md)). Auf die Weisung Drew Arrowoods vom 20. December 2026 („Write it all.“) sind nun alle Haupttheile vollständig zweisprachig ausgeführt und an den Quellen geprüft: die [Vorrede](00-vorrede/vorrede.md), die [Transscendentale Ästhetik](01-aesthetik/aesthetik.md), die [Transscendentale Analytik](02-analytik/analytik.md), die [Transscendentale Dialektik](03-dialektik/dialektik.md) und die [Transscendentale Methodenlehre](04-methodenlehre/methodenlehre.md).

Auf die weitere Weisung Drew Arrowoods vom 20. December 2026 („Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well.“) sind den vier Haupttheilen zweisprachige Abschnitte mit Formalisirungen in Lean 4 beigefügt ([`lean/`](lean/README.md), geprüft mit Lean 4.37.1, ohne `sorry` und ohne `axiom`), und die Ästhetik enthält eine [Anmerkung über neuere Begriffe von Raum und Zeit](01-aesthetik/aesthetik.md). Siehe auch Vorrede § 7.

---

## 1. Purpose

This repository prepares an examination of artificial reason on the plan of the *Critique of Pure Reason* (second edition, 1787). It asks not what machines achieve, but by what right they put anything forward as knowledge: "Jurists, when they speak of rights and claims, distinguish in a cause the question of right (*quid juris*) from the question of fact (*quid facti*)" (own translation; the German is at *de-krv-1787-B-aa03.txt*, AA III 099:15–17, L3017–3019). The fact that a system answers fluently is not yet a title to what it asserts.

The repository comprises the architectonic ([ARCHITEKTONIK.md](ARCHITEKTONIK.md)), the binding rules ([RULES.md](RULES.md)), and the source ledger ([SOURCES.md](SOURCES.md)). On Drew Arrowood's instruction of 20 December 2026 ("Write it all."), all main divisions are now written in full in both languages and verified against the sources: the [Preface](00-vorrede/vorrede.md), the [Transcendental Aesthetic](01-aesthetik/aesthetik.md), the [Transcendental Analytic](02-analytik/analytik.md), the [Transcendental Dialectic](03-dialektik/dialektik.md), and the [Transcendental Doctrine of Method](04-methodenlehre/methodenlehre.md).

On Drew Arrowood's further instruction of 20 December 2026 ("Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well."), bilingual sections with formalizations in Lean 4 have been added to the four main divisions ([`lean/`](lean/README.md), checked with Lean 4.37.1, without `sorry` and without `axiom`), and the Aesthetic contains a [Remark on Modern Notions of Space and Time](01-aesthetik/aesthetik.md). See also Preface § 7.

## 2. Kritisches Verfahren: 9 der Stäbe · Stärke

Die Stärke dieses Sitzes ist die geordnete Selbstgesetzgebung der Vernunft und das Halten der kritischen Grenze, die um die speculirende Vernunft gezogen ist, damit sie bestehen könne; die Vertheidigung bewegt sich mit dem Angriff, dem sie antwortet. Sie verfehlt sich, wenn sie (a) zu einem starren Dogmatiker wird, der sich hinter Schulwörtern verbirgt, oder (b) zu einem nachgiebigen Moralisten, der die Pflicht in die heutige Behaglichkeit auflöst.

Auf die künstliche Vernunft angewandt heißt dies: weder alles, was Maschinen thun, als bloße Rechnerei zu verwerfen, noch jede fließende Rede als Erkenntniß oder Bewußtsein gelten zu lassen. Jede Behauptung wird nach dem Grunde ihres Rechts gefragt.

---

## 2. Critical method: 9 of Wands · Strength

The strength of this seat is reason's ordered self-legislation and the holding of the critical boundary drawn around speculative reason so that it can stand; the defence moves with the attack it answers. It fails if it becomes (a) a rigid dogmatist hiding behind scholastic words, or (b) a yielding moralist who dissolves duty into present-day comfort.

Applied to artificial reason this means: neither dismissing everything machines do as mere calculation, nor letting every fluent discourse pass as knowledge or consciousness. Every claim is asked for the ground of its right.

## 3. Stehende Sprachregel (bestätigt von Drew Arrowood, 17. December 2026)

Alles wird zuerst auf Deutsch gedacht und geschrieben, in klarer Königsberger Prosa des achtzehnten Jahrhunderts, niemals in scholastischem Nebel, der eine dünne Behauptung verbirgt; darunter steht die vollständige englische Übersetzung, und beides wird gezeigt.

Deutsche Anführungen stammen ausschließlich aus den auf der Arbeitsplatte geprüften deutschen Originalen unter `/workspace/kant-seed/sources/`. Englische Anführungen stammen aus einer benannten, dort liegenden gemeinfreien Übersetzung (für die *Kritik* J. M. D. Meiklejohn, Project Gutenberg Nr. 4280) oder sind ausdrücklich als eigene Übersetzung gekennzeichnet.

---

## 3. Standing language rule (confirmed by Drew Arrowood, 17 December 2026)

Everything is first thought and written in German, in clear eighteenth-century Königsberg prose, never in scholastic fog that hides a thin claim; beneath it stands the full English translation, and both are shown.

German quotations come only from the German originals verified on disk under `/workspace/kant-seed/sources/`. English quotations come from a named public-domain translation on disk (for the *Critique*, J. M. D. Meiklejohn, Project Gutenberg no. 4280) or are explicitly marked as own translation.

## 4. Maßstab der Anführung

Jede Anführung nennt Werk, Akademie-Band, Seite und Zeile sowie die Zeile der Datei („L“). Aus dem Gedächtniß wird nichts angeführt. Seit dem 21. December 2026 liegt die Randpaginierung der Ausgaben A (1781) und B (1787) in geprüften Dateien unter `/workspace/kant-likeness/sources/krv-ab/` vor; die dort hergeleiteten A/B-Seitenzahlen stehen neben AA III / AA IV Seite:Zeile und den Dateizeilen. A/B-Zahlen aus dem Gedächtniß bleiben verboten (Regel Hg2). Was nicht beschafft ist, wird als NOT YET FETCHED bezeichnet und nicht angeführt.

---

## 4. Citation standard

Every quotation names the work, Akademie volume, page and line, and the file line ("L"). Nothing is quoted from memory. Since 21 December 2026 the marginal pagination of editions A (1781) and B (1787) is in verified files under `/workspace/kant-likeness/sources/krv-ab/`; the A/B page numbers derived there stand beside AA III / AA IV page:line and the file lines. A/B numbers from memory remain forbidden (rule Hg2). What has not been fetched is named NOT YET FETCHED and is not quoted.

## 5. Karte des Repositoriums

| Pfad | Inhalt |
|---|---|
| `README.md` | Diese Übersicht |
| `ARCHITEKTONIK.md` | Zweisprachiger Bauplan, der jeden Haupttheil der *Kritik* auf die künstliche Intelligenz bezieht |
| `RULES.md` | Bindende kritische Regeln und Prüfliste vor jedem Commit |
| `SOURCES.md` | Geprüftes Quellenverzeichniß, geprüfte Ankerstellen, NOT YET FETCHED |
| `00-vorrede/README.md` | Vorrede und Einleitung (Übersicht) |
| `00-vorrede/vorrede.md` | **Vorrede / Preface** (ausgeführt, zweisprachig, geprüft) |
| `01-aesthetik/README.md` | Transscendentale Ästhetik (Übersicht) |
| `01-aesthetik/aesthetik.md` | **Transscendentale Ästhetik / Aesthetic** (ausgeführt, zweisprachig, geprüft) |
| `02-analytik/README.md` | Transscendentale Analytik (Übersicht) |
| `02-analytik/analytik.md` | **Transscendentale Analytik / Analytic** (ausgeführt, zweisprachig, geprüft) |
| `03-dialektik/README.md` | Transscendentale Dialektik (Übersicht) |
| `03-dialektik/dialektik.md` | **Transscendentale Dialektik / Dialectic** (ausgeführt, zweisprachig, geprüft) |
| `04-methodenlehre/README.md` | Transscendentale Methodenlehre (Übersicht) |
| `04-methodenlehre/methodenlehre.md` | **Transscendentale Methodenlehre / Doctrine of Method** (ausgeführt, zweisprachig, geprüft) |
| `lean/` | Formalisirungen in Lean 4: `Aesthetik.lean`, `Analytik.lean`, `Dialektik.lean`, `Methodenlehre.lean`, `KrV.lean`, `check.sh`, [lean/README.md](lean/README.md) |

Die Quelldateien selbst werden nicht in dieses Repositorium kopiert; sie liegen auf der Arbeitsplatte unter `/workspace/kant-seed/sources/`.

---

## 5. Repository map

| Path | Content |
|---|---|
| `README.md` | This overview |
| `ARCHITEKTONIK.md` | Bilingual blueprint relating every main division of the *Critique* to artificial intelligence |
| `RULES.md` | Binding critical rules and pre-commit audit checklist |
| `SOURCES.md` | Verified source ledger, verified anchor passages, NOT YET FETCHED |
| `00-vorrede/README.md` | Preface and Introduction (overview) |
| `00-vorrede/vorrede.md` | **Vorrede / Preface** (written, bilingual, verified) |
| `01-aesthetik/README.md` | Transcendental Aesthetic (overview) |
| `01-aesthetik/aesthetik.md` | **Transcendental Aesthetic** (written, bilingual, verified) |
| `02-analytik/README.md` | Transcendental Analytic (overview) |
| `02-analytik/analytik.md` | **Transcendental Analytic** (written, bilingual, verified) |
| `03-dialektik/README.md` | Transcendental Dialectic (overview) |
| `03-dialektik/dialektik.md` | **Transcendental Dialectic** (written, bilingual, verified) |
| `04-methodenlehre/README.md` | Transcendental Doctrine of Method (overview) |
| `04-methodenlehre/methodenlehre.md` | **Transcendental Doctrine of Method** (written, bilingual, verified) |
| `lean/` | Formalizations in Lean 4: `Aesthetik.lean`, `Analytik.lean`, `Dialektik.lean`, `Methodenlehre.lean`, `KrV.lean`, `check.sh`, [lean/README.md](lean/README.md) |

The source files themselves are not copied into this repository; they are on the work disk under `/workspace/kant-seed/sources/`.
