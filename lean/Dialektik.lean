/-
  Dialektik.lean — Transscendentale Dialektik, in Lean 4 (Kern, ohne Mathlib) formuliert.
  Transcendental Dialectic, formulated in Lean 4 (core, without Mathlib).

  Kein `axiom`, kein `sorry`.
-/

namespace KrV.Dialektik

/-! ## 1. Sein ist kein reales Prädicat (AA III 401; R2, Hd1)
    Being is not a real predicate (AA III 401; R2, Hd1). -/

/--- Ein Begriff als Bündel *realer* (sachhaltiger) Prädicate: jedes Prädicat ist eine
    Bestimmung, die zum Inhalt des Begriffs gehört, hier als Liste von Merkmalen.
    A concept as a bundle of *real* (content-bearing) predicates: each predicate is a
    determination belonging to the content of the concept, here a list of marks. -/
structure Concept where
  marks : List String
  deriving DecidableEq, Repr

/--- Der Begriff von hundert Thalern: Merkmal „Thaler“, hundertmal gedacht — hier
    durch das Merkmal „hundert“ vertreten.
    The concept of a hundred thalers, represented by the marks "Thaler" and "hundert". -/
def hundredThalers : Concept := ⟨["Thaler", "hundert"]⟩

/--- Die Position (Setzung) ist von den Merkmalen getrennt geführt. Sie ist kein
    Merkmal, das in die Liste eingetragen würde.
    Position (positing) is carried separately from the marks. It is not a mark entered
    into the list. -/
structure Posited where
  concept : Concept
  /-- bloß die Position: gesetzt oder nicht. / mere position: posited or not. -/
  posited : Bool

def merelyPossible : Posited := ⟨hundredThalers, false⟩
def actual : Posited := ⟨hundredThalers, true⟩

/--- Wird zu einem Begriff die Position hinzugesetzt, so ändert sich sein Inhalt nicht:
    „Sein ist offenbar kein reales Prädicat, d. i. ein Begriff von irgend etwas, was zu
    dem Begriffe eines Dinges hinzukommen könne. Es ist bloß die Position eines Dinges
    oder gewisser Bestimmungen an sich selbst.“ (AA III 401:07–09, L13328–13330).
    If position is added to a concept, its content does not change. -/
theorem position_adds_no_mark (c : Concept) (b : Bool) :
    (Posited.mk c b).concept.marks = c.marks := rfl

theorem possible_and_actual_same_content : merelyPossible.concept = actual.concept := rfl

/--- Die Setzung liefert für sich keinen Gegenstand: aus `posited = true` folgt kein
    Bewohner eines Bereichs. Modell: ein *Zeuge* (ein Gegenstand, der unter den Begriff
    fällt) muß von außen gegeben werden; die bloße Marke „gesetzt“ erzeugt ihn nicht.
    Positing by itself yields no object: from `posited = true` no inhabitant of a domain
    follows. Model: a *witness* (an object falling under the concept) must be given from
    outside; the mere tag "posited" does not produce it. -/
structure Witnessed (Domain : Type) (falls : Domain → Concept → Prop) where
  concept : Concept
  witness : Domain
  fallsUnder : falls witness concept

/--- Wenn es keinen Gegenstand giebt, der unter den Begriff fällt, giebt es auch kein
    Bezeugtes — gleichviel, ob die Marke „gesetzt“ steht.
    If there is no object falling under the concept, there is nothing witnessed —
    however the tag "posited" is set. -/
theorem tag_without_witness_gives_nothing {D : Type} (falls : D → Concept → Prop)
    (c : Concept) (none : ∀ d, ¬ falls d c) : ¬ Nonempty (Witnessed D falls) ∨
    ∀ w : Witnessed D falls, w.concept ≠ c := by
  right
  intro w hw
  exact none w.witness (hw ▸ w.fallsUnder)

/--- Grenze der Übersetzung (R2): In Lean ist `∃ x, P x` (und `Nonempty`) ein
    Quantor über einen Bereich; ein Beweis von `∃ x, P x` ist ein Zeuge. Das ist ein
    Mittel der Logik nach Frege und Russell. Die *Position* von 1781 ist nicht dieser
    Quantor: sie ist die Setzung eines Dinges *an sich selbst*, im Verhältniß zum
    Erkenntnißvermögen. Das Modell trennt daher Inhalt (`Concept.marks`), Setzung
    (`Posited.posited`) und Zeugen (`Witnessed`) und behauptet keine Gleichheit.
    Boundary of the translation (R2): in Lean `∃ x, P x` (and `Nonempty`) is a quantifier
    over a domain; a proof of `∃ x, P x` is a witness. This is a device of logic after
    Frege and Russell. The *Position* of 1781 is not this quantifier: it is the positing
    of a thing *in itself*, in relation to the cognitive faculty. The model therefore
    keeps content, positing, and witness separate and asserts no identity.

    Hd1: *wirklich* (actual) ist nicht *real* (sachhaltig). Meiklejohns „A hundred real
    dollars“ (L15151) verwischt diesen Unterschied.
    Hd1: *wirklich* (actual) is not *real* (content-bearing). -/
theorem exists_is_witnessed {D : Type} (P : D → Prop) : (∃ x, P x) ↔ Nonempty { x // P x } :=
  ⟨fun ⟨x, hx⟩ => ⟨⟨x, hx⟩⟩, fun ⟨⟨x, hx⟩⟩ => ⟨x, hx⟩⟩

/-! ## 2. Das Schema der Antinomie (R3)
    The antinomy schema (R3). -/

/--- Die Reihe der Bedingungen, als Folge von Schritten; jeder Schritt führt weiter.
    The series of conditions, as a sequence of steps; every step leads further. -/
def next (n : Nat) : Nat := n + 1

/-- Die Reihe hat kein letztes Glied. / The series has no last member. -/
theorem no_last_member : ¬ ∃ n : Nat, ∀ m : Nat, m ≤ n := by
  intro ⟨n, h⟩
  exact Nat.not_succ_le_self n (h (n + 1))

/--- Wird die Welt als vollendetes Ganzes, als Ding an sich, angenommen, so muß sie
    entweder eine erste Grenze haben (Thesis) oder keine (Antithesis).
    If the world is assumed as a completed whole, as a thing in itself, it must either
    have a first limit (thesis) or none (antithesis). -/
structure CompletedWorldWhole where
  /-- Annahme: das Ganze ist als Ding an sich gegeben. / Assumption: the whole is given as thing in itself. -/
  givenAsThingInItself : Bool
  hasFirstLimit : Bool

theorem thesis_or_antithesis (w : CompletedWorldWhole) :
    w.hasFirstLimit = true ∨ w.hasFirstLimit = false := by
  cases w.hasFirstLimit
  · exact Or.inr rfl
  · exact Or.inl rfl

/--- Widerstreit: fordert die Thesis eine Grenze und die Antithesis das Gegentheil,
    so kann kein vollendetes Ganzes beide erfüllen.
    Conflict: if the thesis demands a limit and the antithesis its opposite, no
    completed whole can satisfy both. -/
theorem no_whole_both_limited_and_unlimited (w : CompletedWorldWhole) :
    ¬ (w.hasFirstLimit = true ∧ w.hasFirstLimit = false) := by
  intro ⟨h₁, h₂⟩; rw [h₁] at h₂; cases h₂

inductive Status where
  | appearance
  | thingInItself
  deriving DecidableEq, Repr

/--- Auflösung: wird die Weltreihe als Erscheinung genommen, so ist sie nie als
    vollendetes Ganzes gegeben, sondern nur im Rückgang aufgegeben; die Frage nach
    einer ersten Grenze des Ganzen *an sich* ist dann nicht zu beantworten, sondern
    als falsch gestellt zurückzuweisen. Das Modell zeigt nur die Form: eine Reihe von
    Erscheinungen ist ein Rückgang (`regress`), kein gegebenes Ganzes.
    Resolution: taken as appearance, the world-series is never given as a completed
    whole but only set as a task in the regress. The model shows only the form: a series
    of appearances is a regress, not a given whole. -/
structure WorldSeries where
  status : Status
  givenAsCompletedWhole : Bool

def regressOfAppearances : WorldSeries := ⟨Status.appearance, false⟩

theorem appearances_not_given_as_whole : regressOfAppearances.givenAsCompletedWhole = false := rfl

/--- Eingeständniß (R3): Die Mathematik nach Cantor und Dedekind behandelt unendliche
    Mengen als vollendete Gegenstände. Das Modell einer unendlichen Menge ist hier die
    Menge aller natürlichen Zahlen, als Prädicat `fun _ => True` gegeben.
    Concession (R3): mathematics after Cantor and Dedekind treats infinite sets as
    completed objects. Here the set of all natural numbers, given as a predicate. -/
def naturals : Nat → Prop := fun _ => True

theorem naturals_completed_as_predicate : ∀ n, naturals n := fun _ => trivial

/--- Doch auch eine als Menge gegebene Unendlichkeit ist kein in der Anschauung
    durchlaufenes Weltganzes: sie hat kein größtes Glied.
    Yet even an infinity given as a set is not a world-whole traversed in intuition:
    it has no greatest member. -/
theorem completed_set_still_no_last_member : ¬ ∃ n : Nat, ∀ m : Nat, naturals m → m ≤ n := by
  intro ⟨n, h⟩
  exact Nat.not_succ_le_self n (h (n + 1) trivial)

/-! ## 3. Bericht / Audit -/

#print axioms position_adds_no_mark
#print axioms tag_without_witness_gives_nothing
#print axioms exists_is_witnessed
#print axioms no_last_member
#print axioms no_whole_both_limited_and_unlimited
#print axioms completed_set_still_no_last_member

end KrV.Dialektik
