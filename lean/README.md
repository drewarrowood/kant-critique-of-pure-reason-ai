# Lean 4 — Formalisirungen der Argumente / Formalizations of the arguments

Auf die Weisung Drew Arrowoods vom 20. December 2026 („Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well.“).

---

*On Drew Arrowood's instruction of 20 December 2026 ("Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well.").*

## Dateien / Files

| Datei / File | Inhalt / Content | Erläutert in / Explained in |
|---|---|---|
| `Aesthetik.lean` | Form des transscendentalen Arguments und seine Widerlegung; Eindeutigkeit der euklidischen Geometrie; Krümmung als Zusatz; incongruente Gegenstücke; Form und Materie; endliche Anschauung / Form of the transcendental argument and its refutation; uniqueness of Euclidean geometry; curvature as an addition; incongruent counterparts; form and matter; finite intuition | [Ästhetik § 9](../01-aesthetik/aesthetik.md) |
| `Analytik.lean` | Vorstellung, Synthesis, Apperception; Zweite Analogie und Hume; Widerlegung des Idealismus; Noumenon als Grenzbegriff / Representation, synthesis, apperception; Second Analogy and Hume; Refutation of Idealism; noumenon as limiting concept | [Analytik § 10](../02-analytik/analytik.md) |
| `Dialektik.lean` | Sein ist kein reales Prädicat; Schema der Antinomie; Cantor–Dedekind / Being is not a real predicate; antinomy schema; Cantor–Dedekind | [Dialektik § 7](../03-dialektik/dialektik.md) |
| `Methodenlehre.lean` | Meinen, Glauben, Wissen; praktischer Glaube ist kein speculatives Wissen / Opinion, belief, knowledge; practical belief is not speculative knowledge | [Methodenlehre § 7](../04-methodenlehre/methodenlehre.md) |
| `KrV.lean` | Sammeldatei, die alle vier einbindet / Master file importing all four |
| `check.sh` | Prüft alle Dateien und sucht nach `sorry` und `axiom` / Checks all files and searches for `sorry` and `axiom` |

## Prüfung / Verification

Lean 4.37.1, nur der Kern, ohne Mathlib. Im Verzeichniß `lean/`:

```
lean Aesthetik.lean
lean Analytik.lean
lean Dialektik.lean
lean Methodenlehre.lean
for f in Aesthetik Analytik Dialektik Methodenlehre; do lean -o $f.olean $f.lean; done
LEAN_PATH=. lean KrV.lean
```

oder einfach `sh check.sh`. `KrV.lean` braucht die übersetzten `.olean`-Dateien im selben Verzeichniß; diese werden nicht in das Repositorium aufgenommen.

---

Lean 4.37.1, core only, without Mathlib. In the directory `lean/`, run the commands above, or simply `sh check.sh`. `KrV.lean` needs the compiled `.olean` files in the same directory; these are not committed to the repository.

## Was die Formalisirung leistet / What the formalization achieves

Lean prüft, ob ein Satz aus den angegebenen Voraussetzungen folgt. Jedes transscendentale Argument nennt darum sein Gegebenes (`GivenExperience`) und seine behauptete nothwendige Bedingung (`NecessaryCondition`) als eigene Felder, und die Brücke zwischen beiden steht als eigener Satz oder als Voraussetzung, die scheitern kann (R5). Kein `axiom` führt eine Lehre der Kritik als Grundsatz ein. Die Sprache ist die abhängige Typentheorie nach Frege, Peano und Russell; sie ist eine Übersetzung, nicht die syllogistische Logik von 1781/1787 (R2, R3).

---

Lean checks whether a proposition follows from the stated premises. Every transcendental argument therefore names its given (`GivenExperience`) and its claimed necessary condition (`NecessaryCondition`) as separate fields, and the bridge between them stands as a separate proposition or hypothesis that can fail (R5). No `axiom` introduces a doctrine of the Critique as a principle. The language is dependent type theory after Frege, Peano, and Russell; it is a translation, not the syllogistic logic of 1781/1787 (R2, R3).
