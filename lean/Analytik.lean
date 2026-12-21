/-
  Analytik.lean — Transscendentale Analytik, in Lean 4 (Kern, ohne Mathlib) formuliert.
  Transcendental Analytic, formulated in Lean 4 (core, without Mathlib).

  Kein `axiom`, kein `sorry`. Jede transscendentale Brücke ist eine ausdrückliche
  Voraussetzung eines Satzes, damit sie sichtbar bleibt und scheitern kann (R5).
  No `axiom`, no `sorry`. Every transcendental bridge is an explicit hypothesis of a
  theorem, so that it stays visible and can fail (R5).
-/

namespace KrV.Analytik

/-! ## 1. Vorstellung, Synthesis, Apperception — und die endliche Anschauung (Hd2)
    Representation, synthesis, apperception — and finite intuition (Hd2). -/

inductive IntuitionKind where
  | derivativus
  | originarius
  deriving DecidableEq, Repr

/--- Eine Vorstellung mit der Angabe, ob sie einer abgeleiteten oder einer
    ursprünglichen Anschauung angehört.
    A representation, tagged by whether it belongs to a derived or an original intuition. -/
structure Representation (Content : Type) where
  content : Content
  intuition : IntuitionKind

/--- Die menschliche Anschauung ist abgeleitet: „eben darum weil sie abgeleitet
    ( intuitus derivativus ), nicht ursprünglich ( intuitus originarius ), mithin nicht
    intellectuelle Anschauung ist“ (AA III 072:34–35, L2105–2106).
    Human intuition is derived (Hd2). -/
def human {C : Type} (c : C) : Representation C := ⟨c, IntuitionKind.derivativus⟩

theorem human_representation_is_derived {C : Type} (c : C) :
    (human c).intuition ≠ IntuitionKind.originarius := by
  intro h; cases h

/--- Synthesis: eine Verbindung eines Mannigfaltigen zu einer Vorstellung.
    Die Verbindung ist eine Handlung; sie wird hier als Function dargestellt, die ein
    Mannigfaltiges auf ein Verbundenes abbildet — ein Rechenmodell der *Form* der
    Verbindung, kein Beweis, daß ein Rechenwerk Synthesis im Sinne der Kritik vollzieht.
    Synthesis: a combination of a manifold into one representation. Combination is an
    act; it is modelled here as a function mapping a manifold to a combined result — a
    computational model of the *form* of combination, not a proof that a computing
    machine performs synthesis in the sense of the Critique. -/
structure Synthesis (Manifold Combined : Type) where
  combine : List Manifold → Combined

/--- Apperception: jede Vorstellung einer Synthesis ist auf *ein* Subject bezogen.
    „Das: Ich denke, muß alle meine Vorstellungen begleiten können;“ (AA III 108:19, L3334).
    Das Subject wird hier als Index geführt; der Index ist ein Zeichen für die Einheit,
    nicht die Einheit selbst.
    Apperception: every representation of a synthesis is related to *one* subject.
    The subject is carried here as an index; the index is a sign of the unity, not the
    unity itself. -/
structure Apperception (Content : Type) where
  subject : Nat
  representations : List (Representation Content)
  /-- Alle Vorstellungen gehören derselben abgeleiteten Anschauung an. / All belong to the same derived intuition. -/
derived : ∀ r ∈ representations, r.intuition = IntuitionKind.derivativus

/--- Die Einheit ist numerisch: zwei Vorstellungen derselben Apperception haben
    dasselbe Subject, weil es nur eines giebt.
    The unity is numerical: two representations of one apperception have the same
    subject, because there is only one. -/
theorem one_subject {C : Type} (a : Apperception C) :
    ∀ s₁ s₂, s₁ = a.subject → s₂ = a.subject → s₁ = s₂ := by
  intro s₁ s₂ h₁ h₂; rw [h₁, h₂]

/--- Prüfbares Argument zur Einheit der Apperception (R5), wie in § 5 der Analytik:
    Gegeben: ein Zusammenhang wird als *ein* Gedankengang verstanden.
    Bedingung: alle Theile sind auf ein und dasselbe „Ich denke“ beziehbar.
    Die Brücke ist Voraussetzung.
    Testable argument on the unity of apperception (R5), as in § 5 of the Analytic. -/
structure ApperceptionArg where
  GivenExperience : Prop
  NecessaryCondition : Prop
  given : GivenExperience
  bridge : GivenExperience → NecessaryCondition

theorem apperception_condition (a : ApperceptionArg) : a.NecessaryCondition := a.bridge a.given

/--- Gegenprobe: giebt es ein System, das das Gegebene ohne die Bedingung leistet,
    so fällt die Brücke.
    Counter-test: if a system achieves the given without the condition, the bridge falls. -/
theorem apperception_bridge_fails_if_counterexample (a : ApperceptionArg)
    (counterexample : a.GivenExperience ∧ ¬ a.NecessaryCondition) :
    ¬ (a.GivenExperience → a.NecessaryCondition) :=
  fun h => counterexample.2 (h counterexample.1)

/-! ## 2. Die Zweite Analogie: subjective und objective Folge (Hu1)
    The Second Analogy: subjective and objective succession (Hu1). -/

inductive Part where
  | top | bottom   -- Theile eines Hauses / parts of a house
  deriving DecidableEq, Repr

inductive Position where
  | upstream | downstream  -- Stellen eines Schiffs / positions of a ship
  deriving DecidableEq, Repr

/--- Die Ordnung der Auffassung (Apprehension) ist umkehrbar: ich kann das Haus von
    oben nach unten oder von unten nach oben auffassen.
    The order of apprehension is reversible: I can apprehend the house from top to
    bottom or from bottom to top. -/
def apprehensionOfHouse : List (List Part) := [[Part.top, Part.bottom], [Part.bottom, Part.top]]

theorem house_apprehension_reversible :
    [Part.top, Part.bottom] ∈ apprehensionOfHouse ∧ [Part.bottom, Part.top] ∈ apprehensionOfHouse := by
  constructor <;> decide

/--- Im Gegenstande aber sind die Theile des Hauses zugleich; beim Schiff, das den
    Strom hinabfährt, ist die Folge unumkehrbar.
    In the object, however, the parts of the house are simultaneous; for the ship
    sailing down the stream the succession is irreversible. -/
def objectiveShipOrder : List Position := [Position.upstream, Position.downstream]

theorem ship_succession_irreversible :
    objectiveShipOrder ≠ [Position.downstream, Position.upstream] := by
  intro h; cases h

/--- Die bloße Wahrnehmung läßt die objective Folge unbestimmt: „es bleibt durch die
    bloße Wahrnehmung das objective Verhältniß der einander folgenden Erscheinungen
    unbestimmt.“ (AA III 167:26–28, L5383–5385).
    Modell: aus einer Auffassungsliste allein läßt sich nicht ablesen, ob die Folge
    im Object umkehrbar ist; dieselbe Liste [a, b] kann eine Auffassung von
    Zugleichseiendem oder von einer objectiven Folge sein.
    Mere perception leaves the objective succession undetermined. Model: from a list
    of apprehensions alone one cannot read off whether the succession in the object
    is reversible; the same list can be an apprehension of simultaneous things or of
    an objective succession. -/
inductive ObjectiveRelation where
  | simultaneous
  | irreversibleSuccession
  deriving DecidableEq, Repr

structure Perceived (Event : Type) where
  apprehension : List Event
  objective : ObjectiveRelation

def housePerceived : Perceived Part := ⟨[Part.top, Part.bottom], ObjectiveRelation.simultaneous⟩

/--- Eine Regel, die die Folge im Object festlegt: eine Causalregel.
    A rule that fixes the succession in the object: a causal rule. -/
structure CausalRule (Event : Type) where
  /-- `precedes a b` heißt: a geht b nach der Regel nothwendig vorher. / a necessarily precedes b by the rule. -/
  precedes : Event → Event → Prop
  asymmetric : ∀ a b, precedes a b → ¬ precedes b a

/--- Mit einer Causalregel ist die Folge bestimmt: was vorhergeht, kann nicht folgen.
    With a causal rule the succession is determined: what precedes cannot follow. -/
theorem rule_fixes_order {E : Type} (r : CausalRule E) (a b : E) (h : r.precedes a b) :
    ¬ r.precedes b a := r.asymmetric a b h

/--- Die transscendentale Brücke der Zweiten Analogie, als ausdrückliche Voraussetzung:
    *Gegeben* ist, daß eine Folge als objective, unumkehrbare Folge erfahren wird;
    *behauptet* wird, daß sie unter einer Regel der Ursache und Wirkung steht.
    The transcendental bridge of the Second Analogy as an explicit hypothesis: given
    that a succession is experienced as objective and irreversible, it is claimed to
    stand under a rule of cause and effect. -/
structure SecondAnalogy where
  /-- Gegeben: Erfahrung einer objectiven, unumkehrbaren Folge. / Given: experience of an objective, irreversible succession. -/
  GivenExperience : Prop
  /-- Behauptete Bedingung: die Folge steht unter einer Causalregel. / Claimed condition: it stands under a causal rule. -/
  NecessaryCondition : Prop
  given : GivenExperience
  /-- Die Brücke selbst: prüfbar, nicht logisch erzwungen. / The bridge itself: testable, not logically forced. -/
  causalBridge : GivenExperience → NecessaryCondition

theorem general_causal_principle (s : SecondAnalogy) : s.NecessaryCondition := s.causalBridge s.given

/--- Der allgemeine Grundsatz bestimmt kein besonderes Gesetz (Hu1). Modell:
    `general` sagt, *daß* jede Veränderung eine Ursache hat; `particular c` sagt,
    *welche* Ursache c eine bestimmte Veränderung hat. Es giebt Belegungen, in denen
    der allgemeine Satz gilt und ein bestimmtes Gesetz nicht.
    The general principle determines no particular law (Hu1). Model: `general` says
    *that* every change has a cause; `particular c` says *which* cause c a given change
    has. There are assignments in which the general statement holds and a particular
    law does not. -/
structure CausalKnowledge where
  general : Prop
  particular : Nat → Prop

def someGeneralButNotThisLaw : CausalKnowledge := ⟨True, fun _ => False⟩

theorem general_does_not_yield_particular :
    ∃ k : CausalKnowledge, k.general ∧ ¬ k.particular 0 :=
  ⟨someGeneralButNotThisLaw, trivial, fun h => h⟩

/--- Auch die Gewohnheit (Hume) wird nicht beseitigt: ein allgemeiner Grundsatz, daß
    es eine Regel giebt, sagt nicht, wie wir bestimmte Regeln auffinden.
    Custom (Hume) is not removed either: a general principle that there is a rule does
    not say how we find particular rules. -/
theorem particular_law_not_derivable_from_general :
    ¬ (∀ k : CausalKnowledge, k.general → k.particular 0) := by
  intro h
  exact h someGeneralButNotThisLaw trivial

/-! ## 3. Widerlegung des Idealismus und das Noumenon als Grenzbegriff (R4)
    Refutation of Idealism and the noumenon as limiting concept (R4). -/

/--- „Das bloße, aber empirisch bestimmte Bewußtsein meines eigenen Daseins beweiset
    das Dasein der Gegenstände im Raum außer mir.“ (AA III 191:18–20, L6245–6247).
    Modell: die Bestimmung meines Daseins in der Zeit.
    Model: the determination of my existence in time. -/
structure RefutationOfIdealism where
  /-- Gegeben: empirisch bestimmtes Bewußtsein meines Daseins in der Zeit. / Given: empirically determined consciousness of my existence in time. -/
  GivenExperience : Prop
  /-- Behauptete Bedingung: etwas Beharrliches in der Wahrnehmung außer mir. / Claimed condition: something permanent in perception outside me. -/
  NecessaryCondition : Prop
  given : GivenExperience
  /-- „Dieses Beharrliche aber kann nicht etwas in mir sein, weil eben mein Dasein in
      der Zeit durch dieses Beharrliche allererst bestimmt werden kann.“
      (AA III 191:24–25, L6251–6252). Als Voraussetzung geführt. / Carried as a hypothesis. -/
  permanenceBridge : GivenExperience → NecessaryCondition

theorem permanent_outside (r : RefutationOfIdealism) : r.NecessaryCondition :=
  r.permanenceBridge r.given

/--- Das Beharrliche ist *Erscheinung* außer mir, nicht Ding an sich. Um dies im
    Modell festzuhalten, unterscheiden wir die Art des Gegenstandes.
    The permanent is an *appearance* outside me, not a thing in itself. To keep this
    in the model we distinguish the kind of object. -/
inductive ObjectKind where
  | appearance
  | thingInItself
  deriving DecidableEq, Repr

structure Permanent where
  kind : ObjectKind

def permanentInPerception : Permanent := ⟨ObjectKind.appearance⟩

theorem permanent_is_appearance : permanentInPerception.kind = ObjectKind.appearance := rfl

/--- Das Noumenon im negativen Verstande als Grenzbegriff: „Der Begriff eines Noumenon
    ist also bloß ein Grenzbegriff, um die Anmaßung der Sinnlichkeit einzuschränken,
    und also nur von negativem Gebrauche.“ (AA III 211:34–36, L6957–6959).
    Modell: ein Typ ohne Constructor. Man kann von ihm sprechen, aber kein Exemplar
    aufweisen; jeder angebliche Bewohner führt auf das Falsche.
    The noumenon in the negative sense as boundary concept. Model: a type without
    constructor. One can speak of it, but exhibit no instance; any alleged inhabitant
    yields falsehood.

    Jacobis Einwand (NOT YET FETCHED, nur benannt): wie können Dinge an sich die
    Sinnlichkeit afficiren, wenn Causalität nur für Erscheinungen gilt? Die
    Formalisierung beantwortet ihn nicht; sie hält nur fest, daß das Noumenon hier
    keinen positiven Inhalt und keine Causalrolle erhält.
    Jacobi's objection (NOT YET FETCHED, only named) is not answered by the
    formalization; it only records that the noumenon receives here no positive content
    and no causal role. -/
inductive Noumenon : Type where

/-- Vom Noumenon läßt sich kein Erkenntnißinhalt gewinnen: es giebt kein Exemplar.
    No cognitive content can be gained from the noumenon: there is no instance. -/
theorem noumenon_no_instance (n : Noumenon) : False := nomatch n

/--- Daher kann das Noumenon auch nicht als Ursache in der Widerlegung auftreten:
    eine Function, die ein Noumenon als Beharrliches lieferte, hat keinen Anwendungsfall.
    Hence the noumenon cannot figure as a cause in the Refutation either: a function
    that delivered a noumenon as the permanent has no case of application. -/
theorem noumenon_not_the_permanent (_f : Noumenon → Permanent) (n : Noumenon) : False :=
  nomatch n

theorem noumenon_not_thing_in_itself_known : ¬ Nonempty Noumenon :=
  fun ⟨n⟩ => nomatch n

/-! ## 4. Bericht / Audit -/

#print axioms one_subject
#print axioms house_apprehension_reversible
#print axioms rule_fixes_order
#print axioms general_does_not_yield_particular
#print axioms particular_law_not_derivable_from_general
#print axioms permanent_outside
#print axioms noumenon_no_instance

end KrV.Analytik
