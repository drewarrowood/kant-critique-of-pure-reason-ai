/-
  Methodenlehre.lean — Transscendentale Methodenlehre (Kanon), in Lean 4 (Kern) formuliert.
  Transcendental Doctrine of Method (Canon), formulated in Lean 4 (core).

  Kein `axiom`, kein `sorry`.
-/

namespace KrV.Methodenlehre

/--- „drei Stufen: Meinen, Glauben und Wissen. Meinen ist ein mit Bewußtsein
    sowohl subjectiv, als objectiv unzureichendes Fürwahrhalten.
    Ist das letztere nur subjectiv zureichend und wird zugleich für objectiv unzureichend
    gehalten, so heißt es Glauben. Endlich heißt das sowohl
    subjectiv als objectiv zureichende Fürwahrhalten das Wissen.“
    (AA III 533:01–05, L18022–18026).
    Three degrees: opining, believing, knowing. -/
structure HoldingForTrue where
  /-- subjectiv zureichend (Überzeugung) / subjectively sufficient (conviction) -/
  subjectivelySufficient : Bool
  /-- objectiv zureichend (Gewißheit für jedermann) / objectively sufficient (certainty for everyone) -/
  objectivelySufficient : Bool
  deriving DecidableEq, Repr

def Meinen (h : HoldingForTrue) : Prop :=
  h.subjectivelySufficient = false ∧ h.objectivelySufficient = false

def Glauben (h : HoldingForTrue) : Prop :=
  h.subjectivelySufficient = true ∧ h.objectivelySufficient = false

def Wissen (h : HoldingForTrue) : Prop :=
  h.subjectivelySufficient = true ∧ h.objectivelySufficient = true

/-- Jedes Fürwahrhalten fällt unter höchstens eine der drei Bestimmungen, soweit
    objectiv unzureichend und subjectiv zureichend unterschieden sind.
    The degrees are mutually exclusive where their marks differ. -/
theorem glauben_not_wissen (h : HoldingForTrue) : Glauben h → ¬ Wissen h := by
  intro ⟨_, ho⟩ ⟨_, ho'⟩
  rw [ho] at ho'; cases ho'

theorem meinen_not_glauben (h : HoldingForTrue) : Meinen h → ¬ Glauben h := by
  intro ⟨hs, _⟩ ⟨hs', _⟩
  rw [hs] at hs'; cases hs'

theorem meinen_not_wissen (h : HoldingForTrue) : Meinen h → ¬ Wissen h := by
  intro ⟨hs, _⟩ ⟨hs', _⟩
  rw [hs] at hs'; cases hs'

/--- Ein Grenzfall bleibt: subjectiv unzureichend, aber objectiv zureichend. Die
    Eintheilung der Kritik nennt ihn nicht; das Modell verschweigt ihn nicht.
    A boundary case remains: subjectively insufficient but objectively sufficient. The
    Critique's division does not name it; the model does not conceal it. -/
def oddCase : HoldingForTrue := ⟨false, true⟩

theorem odd_case_unclassified : ¬ Meinen oddCase ∧ ¬ Glauben oddCase ∧ ¬ Wissen oddCase := by
  refine ⟨?_, ?_, ?_⟩
  · intro ⟨_, h⟩; cases h
  · intro ⟨h, _⟩; cases h
  · intro ⟨h, _⟩; cases h

/--- Der praktische Glaube: „Es kann aber überall bloß in praktischer Beziehung das
    theoretisch unzureichende Fürwahrhalten Glauben genannt werden.“
    (AA III 533:31–32, L18052–18053).
    Practical belief: only in practical reference can a theoretically insufficient
    holding-for-true be called belief. -/
structure PracticalBelief where
  holding : HoldingForTrue
  isGlauben : Glauben holding
  /-- aus praktischem, nicht speculativem Grunde / on practical, not speculative grounds -/
  practicalGround : Bool

/--- Ein praktischer Glaube wird nicht dadurch zum Wissen, daß er subjectiv fest ist:
    ohne objectiven Grund bleibt er Glauben (N1/Hu2).
    A practical belief does not become knowledge by being subjectively firm: without an
    objective ground it remains belief (N1/Hu2). -/
theorem practical_belief_not_speculative_knowledge (b : PracticalBelief) : ¬ Wissen b.holding :=
  glauben_not_wissen b.holding b.isGlauben

/--- Nur ein hinzukommender objectiver Grund könnte aus Glauben Wissen machen; und
    dieser Grund wird durch den praktischen Gebrauch nicht geliefert.
    Only an added objective ground could turn belief into knowledge; and the practical
    use does not supply that ground. -/
def addObjectiveGround (h : HoldingForTrue) : HoldingForTrue :=
  ⟨h.subjectivelySufficient, true⟩

theorem objective_ground_needed (h : HoldingForTrue) (hg : Glauben h) :
    Wissen (addObjectiveGround h) ∧ h.objectivelySufficient = false :=
  ⟨⟨hg.1, rfl⟩, hg.2⟩

/--- Die Grenze der speculirenden Vernunft: „Ich mußte also das Wissen aufheben, um
    zum Glauben Platz zu bekommen“ (AA III 019:05–06, L455–456). Im Modell: das Wissen
    von Gegenständen jenseits möglicher Erfahrung ist nicht zu haben, weil der objective
    Grund fehlt; der Platz für den Glauben ist kein Wissen.
    The boundary of speculative reason: knowledge of objects beyond possible experience
    is not to be had because the objective ground is lacking; the room for belief is not
    knowledge. -/
theorem room_for_belief_is_not_knowledge (h : HoldingForTrue)
    (noObjectiveGround : h.objectivelySufficient = false) : ¬ Wissen h := by
  intro ⟨_, ho⟩; rw [noObjectiveGround] at ho; cases ho

/-! ## Bericht / Audit -/

#print axioms glauben_not_wissen
#print axioms practical_belief_not_speculative_knowledge
#print axioms objective_ground_needed
#print axioms room_for_belief_is_not_knowledge
#print axioms odd_case_unclassified

end KrV.Methodenlehre
