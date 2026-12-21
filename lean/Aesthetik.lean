/-
  Aesthetik.lean — Transscendentale Ästhetik, in Lean 4 (Kern, ohne Mathlib) formuliert.
  Transcendental Aesthetic, formulated in Lean 4 (core, without Mathlib).

  Grundsätze dieser Formalisierung / Principles of this formalization:
  * Jedes transscendentale Argument nennt sein Gegebenes und seine behauptete Bedingung
    ausdrücklich, damit es scheitern kann (R5).
    Every transcendental argument names its given and its claimed condition explicitly,
    so that it can fail (R5).
  * Kein `axiom`, kein `sorry`: was ein Lehrsatz der Kritik ist, wird hier nicht als
    logische Tautologie eingeschmuggelt, sondern als Voraussetzung (Hypothese) geführt.
    No `axiom`, no `sorry`: what is a thesis of the Critique is not smuggled in as a
    logical tautology but carried as a hypothesis.
-/

namespace KrV.Aesthetik

/-! ## 1. Die Form eines transscendentalen Arguments (R5)
    The form of a transcendental argument (R5). -/

/--- Ein transscendentales Argument: ein bestimmtes Gegebenes und eine behauptete
    nothwendige Bedingung. Die Brücke selbst ist *nicht* Theil der Angaben; sie wird
    als eigener Satz `Bridge` ausgesprochen und kann wahr oder falsch sein.

    A transcendental argument: a specific given and a claimed necessary condition.
    The bridge itself is *not* part of the data; it is stated as a separate proposition
    `Bridge` and may be true or false. -/
structure TranscendentalArg where
  /-- Die bestimmte Erfahrung, die als gegeben angenommen wird. / The specific experience taken as given. -/
  GivenExperience : Prop
  /-- Die Bedingung, die als nothwendig für diese Erfahrung behauptet wird. / The condition claimed necessary for it. -/
  NecessaryCondition : Prop
  /-- Das Gegebene besteht. / The given holds. -/
  evidence : GivenExperience

/--- Die transscendentale Brücke: das Gegebene erfordert die Bedingung.
    The transcendental bridge: the given requires the condition. -/
def Bridge (t : TranscendentalArg) : Prop := t.GivenExperience → t.NecessaryCondition

/-- Wo die Brücke angenommen wird, folgt aus dem Gegebenen die Bedingung — mehr nicht.
    Where the bridge is assumed, the condition follows from the given — nothing more. -/
theorem condition_of_given (t : TranscendentalArg) (bridge : Bridge t) : t.NecessaryCondition :=
  bridge t.evidence

/--- Eine Widerlegung: eine alternative Bedingung besteht, sie trägt das Gegebene,
    und die behauptete Bedingung besteht nicht.
    A refutation: an alternative condition holds, it accommodates the given, and the
    claimed condition fails. -/
structure Refutation (t : TranscendentalArg) where
  /-- Die alternative Bedingung (z. B. eine andere Geometrie). / The alternative condition (e.g. another geometry). -/
  AlternativeCondition : Prop
  alternativeHolds : AlternativeCondition
  /-- Die Alternative trägt das Gegebene. / The alternative accommodates the given. -/
  alternativeAccommodatesGiven : AlternativeCondition → t.GivenExperience
  /-- Die behauptete Bedingung besteht nicht. / The claimed condition does not hold. -/
  claimedFails : ¬ t.NecessaryCondition

/--- Wo eine Widerlegung vorliegt, ist die Brücke falsch.
    Where a refutation is present, the bridge is false. -/
theorem refutation_defeats_bridge (t : TranscendentalArg) (r : Refutation t) : ¬ Bridge t :=
  fun h => r.claimedFails (h (r.alternativeAccommodatesGiven r.alternativeHolds))

/-! ### Beispiel: die Eindeutigkeit der euklidischen Geometrie (Nw1, R1)
    Example: the uniqueness of Euclidean geometry (Nw1, R1). -/

inductive Geometry where
  | euclidean
  | hyperbolic
  | elliptic
  deriving DecidableEq, Repr

/--- Gegeben: äußere Erscheinungen sind räumlich geordnet, d. h. irgendeine Geometrie
    ist anwendbar. Behauptet: die anwendbare Geometrie ist nothwendig die euklidische.
    Daß die nichteuklidischen Geometrien widerspruchsfrei sind, ist eine Einsicht der
    Mathematik nach 1787; die Formalisierung setzt nur voraus, daß sie als Möglichkeiten
    neben der euklidischen *aufgezählt* werden können.
    Given: outer appearances are spatially ordered, i.e. some geometry applies.
    Claimed: the applicable geometry is necessarily Euclidean. That the non-Euclidean
    geometries are consistent is an insight of mathematics after 1787; the formalization
    presupposes only that they can be *listed* as possibilities beside the Euclidean one. -/
def euclideanUniqueness : TranscendentalArg where
  GivenExperience := ∃ _g : Geometry, True
  NecessaryCondition := ∀ g : Geometry, g = Geometry.euclidean
  evidence := ⟨Geometry.euclidean, trivial⟩

/--- Die hyperbolische Geometrie ist von der euklidischen verschieden.
    Hyperbolic geometry differs from Euclidean geometry. -/
theorem hyperbolic_ne_euclidean : Geometry.hyperbolic ≠ Geometry.euclidean := by
  intro h; cases h

/--- Die Widerlegung der Eindeutigkeit: die hyperbolische Geometrie ist eine Geometrie,
    also besteht das Gegebene (räumliche Ordnung); aber nicht jede Geometrie ist euklidisch.
    The refutation of uniqueness: hyperbolic geometry is a geometry, so the given (spatial
    order) holds; but not every geometry is Euclidean. -/
def nonEuclideanRefutation : Refutation euclideanUniqueness where
  AlternativeCondition := Geometry.hyperbolic ≠ Geometry.euclidean
  alternativeHolds := hyperbolic_ne_euclidean
  alternativeAccommodatesGiven := fun _ => ⟨Geometry.hyperbolic, trivial⟩
  claimedFails := fun h => hyperbolic_ne_euclidean (h Geometry.hyperbolic)

/--- Also: räumliche Ordnung des Gegebenen erzwingt nicht die euklidische Geometrie.
    Hence: spatial order of the given does not force Euclidean geometry. -/
theorem euclidean_uniqueness_fails : ¬ Bridge euclideanUniqueness :=
  refutation_defeats_bridge _ nonEuclideanRefutation

/-! ## 2. Form und Materie der Erscheinung
    Form and matter of appearance. -/

/--- Die Erscheinung: „In der Erscheinung nenne ich das, was der Empfindung correspondirt,
    die Materie derselben, dasjenige aber, welches macht, daß das Mannigfaltige der
    Erscheinung in gewissen Verhältnissen geordnet werden kann, nenne ich die Form
    der Erscheinung.“ (AA III 050:06–09, L1341–1344).
    The appearance: matter corresponds to sensation, form is that whereby the manifold
    can be ordered in certain relations. -/
structure Appearance (Form Matter : Type) where
  form : Form
  matter : Matter

/--- Die Materie wird *a posteriori* gegeben; die Form liegt im Gemüth *a priori* bereit.
    Hier wird das als Eigenschaft einer Ordnung ausgedrückt: dieselbe Form kann
    verschiedene Materien ordnen.
    The matter is given *a posteriori*; the form lies ready in the mind *a priori*.
    Expressed here as a property of ordering: the same form can order different matters. -/
def sameForm {F M : Type} (a b : Appearance F M) : Prop := a.form = b.form

theorem form_independent_of_matter {F M : Type} (f : F) (m₁ m₂ : M) :
    sameForm (⟨f, m₁⟩ : Appearance F M) ⟨f, m₂⟩ := rfl

/-! ## 3. Ebene und gekrümmte Geometrie: die Paralleleneigenschaft als Zusatz (Nw1, R1)
    Flat and curved geometry: the parallel property as an addition (Nw1, R1). -/

/--- Die bloße räumliche Form: eine Menge von Orten mit einem Abstandsquadrat, ohne
    Festlegung einer Krümmung. (Ganzzahlige Gitterpunkte als einfaches Modell.)
    Bare spatial form: a set of places with a squared distance, without fixing a
    curvature. (Integer lattice points as a simple model.) -/
structure BareSpatialForm where
  Place : Type
  distSq : Place → Place → Int

structure Point where
  x : Int
  y : Int
  deriving DecidableEq, Repr

def distSq (p q : Point) : Int :=
  (p.x - q.x) * (p.x - q.x) + (p.y - q.y) * (p.y - q.y)

def plane : BareSpatialForm := ⟨Point, distSq⟩

/--- Eine Geometrie ist die bloße Form *zusammen mit* einer Krümmungsangabe.
    Die Krümmung ist ein zusätzliches Feld, kein Folgesatz aus der bloßen Form.
    A geometry is the bare form *together with* a curvature specification. Curvature
    is an additional field, not a consequence of the bare form. -/
inductive Curvature where
  | flat
  | positive
  | negative
  deriving DecidableEq, Repr

structure GeometryOn (F : BareSpatialForm) where
  curvature : Curvature

def flatPlane : GeometryOn plane := ⟨Curvature.flat⟩
def hyperbolicPlane : GeometryOn plane := ⟨Curvature.negative⟩

/-- Dieselbe bloße Form trägt eine flache und eine negativ gekrümmte Geometrie.
    The same bare form carries a flat and a negatively curved geometry. -/
theorem curvature_not_fixed_by_bare_form :
    flatPlane.curvature ≠ hyperbolicPlane.curvature := by
  intro h; cases h

/-! ## 4. Incongruente Gegenstücke und die Gegend (Nw2)
    Incongruent counterparts and orientation (Nw2). -/

/--- Der orientirte Flächeninhalt (doppelte, mit Vorzeichen): sein Vorzeichen giebt die
    Gegend (links/rechts) an.
    The signed (doubled) area: its sign indicates orientation (left/right). -/
def orient (a b c : Point) : Int :=
  (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x)

/-- Spiegelung an der x-Achse. / Reflection in the x-axis. -/
def reflect (p : Point) : Point := ⟨p.x, -p.y⟩

theorem neg_sub_neg' (a b : Int) : -a - -b = -(a - b) := by
  rw [Int.sub_eq_add_neg, Int.neg_neg, Int.sub_eq_add_neg, Int.neg_add, Int.neg_neg,
      Int.add_comm]

/--- Die Spiegelung erhält alle inneren Verhältnisse: alle Abstandsquadrate bleiben gleich.
    Reflection preserves all inner relations: all squared distances stay the same. -/
theorem reflect_preserves_dist (p q : Point) :
    distSq (reflect p) (reflect q) = distSq p q := by
  simp only [distSq, reflect, neg_sub_neg', Int.neg_mul_neg]

/--- Die Spiegelung kehrt die Gegend um: das Vorzeichen der Orientierung wechselt.
    Reflection reverses orientation: the sign of the orientation changes. -/
theorem reflect_reverses_orient (a b c : Point) :
    orient (reflect a) (reflect b) (reflect c) = - orient a b c := by
  simp only [orient, reflect, neg_sub_neg', Int.mul_neg, Int.neg_mul]

def O : Point := ⟨0, 0⟩
def A : Point := ⟨1, 0⟩
def B : Point := ⟨0, 1⟩

/-- Linkes und rechtes Dreieck: gleiche Seitenlängen (Abstandsquadrate) ...
    Left and right triangle: equal side lengths (squared distances) ... -/
theorem counterparts_same_sides :
    distSq O A = distSq (reflect O) (reflect A) ∧
    distSq O B = distSq (reflect O) (reflect B) ∧
    distSq A B = distSq (reflect A) (reflect B) := by
  refine ⟨?_, ?_, ?_⟩ <;> exact (reflect_preserves_dist _ _).symm

/--- ... und doch entgegengesetzte Gegend. Das ist das incongruente Gegenstück:
    in allen inneren Verhältnissen gleich, und doch nicht zur Deckung zu bringen.
    Die Formalisierung zeigt den Unterschied; sie entscheidet nicht, ob er auf einen
    absoluten Raum (1768) oder auf die Form der Anschauung (1781/1787) verweist (Nw2).
    ... and yet opposite orientation. This is the incongruent counterpart: equal in all
    inner relations, and yet not superposable. The formalization shows the difference;
    it does not decide whether it points to an absolute space (1768) or to the form
    of intuition (1781/1787) (Nw2). -/
theorem counterparts_opposite_handedness :
    orient O A B = 1 ∧ orient (reflect O) (reflect A) (reflect B) = -1 := by
  constructor <;> decide

/-! ## 5. Anschauung endlicher Wesen / Intuition of finite beings (Hd2) -/

inductive IntuitionKind where
  /-- abgeleitet: hängt vom Dasein des Objects ab. / derived: depends on the existence of the object. -/
  | derivativus
  /-- ursprünglich: giebt selbst das Dasein des Objects. / original: itself gives the object's existence. -/
  | originarius
  deriving DecidableEq, Repr

def humanIntuition : IntuitionKind := IntuitionKind.derivativus

theorem human_intuition_not_original : humanIntuition ≠ IntuitionKind.originarius := by
  intro h; cases h

/-! ## 6. Bericht der verwendeten Grundsätze / Audit of the principles used -/

#print axioms refutation_defeats_bridge
#print axioms euclidean_uniqueness_fails
#print axioms curvature_not_fixed_by_bare_form
#print axioms reflect_preserves_dist
#print axioms reflect_reverses_orient
#print axioms counterparts_opposite_handedness

end KrV.Aesthetik
