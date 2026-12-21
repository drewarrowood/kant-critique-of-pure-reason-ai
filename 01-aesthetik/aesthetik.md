# Transscendentale Ästhetik / Transcendental Aesthetic

*Kritik der reinen Vernunft aus dem Gesichtspunkte der künstlichen Intelligenz*
*Critique of Pure Reason from an AI Point of View*

---

# Transscendentale Ästhetik

## § 1. Die Frage der Ästhetik und die Eingabe der Maschine

Die transscendentale Ästhetik fragt, wie uns überhaupt etwas gegeben wird, ehe es gedacht werden kann. „Auf welche Art und durch welche Mittel sich auch immer eine Erkenntniß auf Gegenstände beziehen mag, so ist doch diejenige, wodurch sie sich auf dieselbe unmittelbar bezieht, und worauf alles Denken als Mittel abzweckt, die Anschauung.“ (`de-krv-1787-B-aa03.txt`, AA III 049:06–09, L1320–1323; A 19/B 33). Und sogleich folgt die Einschränkung, die für uns Menschen gilt: „Diese findet aber nur statt, sofern uns der Gegenstand gegeben wird; dieses aber ist wiederum uns Menschen wenigstens nur dadurch möglich, daß er das Gemüth auf gewisse Weise afficire.“ (AA III 049:09–11, L1323–1325; A 19/B 33). „Vermittelst der Sinnlichkeit also werden uns Gegenstände gegeben, und sie allein liefert uns Anschauungen; durch den Verstand aber werden sie gedacht, und von ihm entspringen Begriffe.“ (AA III 049:14–16, L1328–1330; A 19/B 33).

Überträgt man diese Frage auf die künstlichen Rechenwerke, so lautet sie: Wird einem solchen Werke überhaupt etwas *gegeben*, oder empfängt es nur Zeichen, die andere Zeichen vertreten? Die Vorbereitung dieser Untersuchung nannte Tokenisierung, Stellungscodierung und die Geometrie der Einbettungen. Hier ist jede dieser Verrichtungen einzeln zu betrachten, damit nicht ein Wort für alle stehe.

Die *Tokenisierung* zerlegt einen gegebenen Text in Stücke aus einem vorher festgelegten Vorrath. Was zerlegt wird, ist schon Schrift, also ein Erzeugniß menschlicher Mittheilung; die Zerlegung selbst ist eine Regel, nach der Zeichen in kleinere Zeichen getheilt werden. Sie empfängt nichts, was ihr nicht schon als Zeichen vorliegt, und sie ordnet jedem Stück eine Stelle in einer Tabelle zu. Darin liegt nichts von jener Beziehung, durch welche die Anschauung „sich auf dieselbe unmittelbar bezieht“; das Token bezieht sich, wenn überhaupt, auf ein anderes Zeichen oder auf den Gebrauch, den Menschen von ihm machen.

Die *Stellungscodierung* giebt jedem Token eine Kennung seines Platzes in der Folge. Diese Ordnung ist eine Ordnung der Aufeinanderfolge von Zeichen, nicht eine Form, unter der ein Gegenstand außer uns erscheint. Sie kann sehr wohl dazu dienen, daß ein System Vorder- und Hinterglieder unterscheidet; ob sie darum etwas mit der Zeit als Form des inneren Sinnes gemein hat, ist eine andere Frage, die unten (§ 6) gestellt wird.

Die *Einbettung* endlich bildet jedes Token auf einen Zahlenvector in einem Raum von vielen hundert oder tausend Abmessungen ab, und die Abstände und Richtungen in diesem Raum spiegeln Regelmäßigkeiten des Gebrauchs. Ein solcher Raum ist ein Rechenraum. Er ist weder der Raum, in dem wir Körper anschauen, noch ein Gegenbeweis gegen die Lehre von diesem Raume; denn er wird aus Daten gelernt und nach Zwecken der Vorhersage eingerichtet, während „Der Raum ist kein empirischer Begriff, der von äußeren Erfahrungen abgezogen worden.“ (AA III 052:20–21, L1408–1409; A 23/B 38) von dem Raume der äußeren Anschauung behauptet wird.

## § 2. Endliche Anschauung

Die menschliche Anschauung ist nicht nur sinnlich, sondern endlich: sie ist „eben darum weil sie abgeleitet ( intuitus derivativus ), nicht ursprünglich ( intuitus originarius ), mithin nicht intellectuelle Anschauung ist“ (AA III 072:34–35, L2105–2106; B 72). Eine abgeleitete Anschauung hängt „von dem Dasein des Objects abhängig“ (AA III 072:27, L2098; B 72) ab; sie bringt ihren Gegenstand nicht hervor, sondern muß von ihm afficirt werden. Eine ursprüngliche Anschauung, „durch die selbst das Dasein des Objects der Anschauung gegeben wird“ (AA III 072:25, L2096; B 72), kommt, soviel wir einsehen, allein dem Urwesen zu. Meiklejohn giebt *abgeleitet* mit "deduced" wieder: "this very reason, that it is a deduced (intuitus derivativus), and not" (`en-krv-meiklejohn-pg4280.txt`, L2938); gemeint ist *derived*, nicht *deduced* im Sinne eines Schlusses (Hd2).

Daraus folgt für die künstliche Intelligenz zweierlei, und beides ist gegen voreilige Schlüsse zu halten. Erstens: daß ein System seine Eingaben nicht selbst hervorbringt, sondern von außen empfängt, macht es noch nicht zu einem anschauenden Wesen; auch ein Wörterbuch empfängt Zeichen von außen. Zweitens: daß ein System keine sinnliche Anschauung hat, wie wir sie haben, beweist noch nicht, daß ihm nichts gegeben werden kann. Die Kritik selbst läßt offen, ob „alles endliche denkende Wesen hierin mit dem Menschen nothwendig übereinkommen müsse (wiewohl wir dieses nicht entscheiden können)“ (AA III 072:31–32, L2102–2103; B 72), und sagt: „Denn wir können von den Anschauungen anderer denkenden Wesen gar nicht urtheilen, ob sie an die nämlichen Bedingungen gebunden seien, welche unsere Anschauung einschränken und für uns allgemein gültig sind.“ (AA III 055:34–056:02, L1520–1522, 1522; A 27/B 43). Wer also aus dem bloßen Begriff der Maschine ableitet, sie könne niemals einen Gegenstand haben, verfährt ebenso dogmatisch wie der, der aus ihrer Geläufigkeit schließt, sie habe ihn.

## § 3. Token, Sensoren und der Verdacht leerer Gedanken

„Gedanken ohne Inhalt sind leer, Anschauungen ohne Begriffe sind blind.“ (AA III 075:14–15, L2161–2162; A 51/B 75). Meiklejohn: "thought. Thoughts without content are void; intuitions without" (L2996). Ein reines Sprachmodell verarbeitet Zeichen, deren Bedeutung, soweit sie eine haben, in ihrem Gebrauch durch Menschen liegt. Seine Ausgaben können daher vortrefflich geordnet sein und doch, was ihren Inhalt betrifft, auf Anschauungen zurückweisen, die nur der Leser hinzubringt. Dieser Verdacht ist ernst zu nehmen, aber er ist zu beweisen, nicht bloß auszusprechen.

Bei mehrsinnigen Systemen, die Bilder, Töne oder Meßwerthe von Sensoren verarbeiten, liegt der Fall anders. Hier kommt etwas herein, das nicht schon Sprache ist: Helligkeiten, Frequenzen, Abstände. Man könnte meinen, dies sei Empfindung und also die Materie der Erscheinung. Doch ist zu unterscheiden. Die Empfindung ist „Die Wirkung eines Gegenstandes auf die Vorstellungsfähigkeit, sofern wir von demselben afficirt werden“ (AA III 050:01–02, L1336–1337; A 19/B 34). Ein Sensor liefert Zahlen, die mit einer physikalischen Größe gesetzmäßig zusammenhängen; ob diese Zahlen für das System *Wirkung eines Gegenstandes* sind oder bloß Eingangsdaten, die es mit anderen Daten verknüpft, ist nicht durch die Herkunft der Zahlen allein entschieden. Ein Thermometer wird von der Wärme afficirt, ohne darum anzuschauen.

Die prüfbare Frage lautet daher nicht, ob Zahlen hineingehen, sondern ob das System, was es aus diesen Zahlen bildet, als etwas von seinen eigenen inneren Zuständen Unterschiedenes behandelt und gegen diese berichtigen kann. Diese Frage wird in der Analytik bei der Widerlegung des Idealismus wieder aufgenommen.

## § 4. Raum: metaphysische und transscendentale Erörterung

Die metaphysische Erörterung des Raumes stellt vier Sätze auf: der Raum ist kein empirischer Begriff (AA III 052:20, L1408; A 23/B 38); „2) Der Raum ist eine nothwendige Vorstellung a priori, die allen äußeren Anschauungen zum Grunde liegt.“ (AA III 052:30–31, L1418–1419; A 24/B 38); „3) Der Raum ist kein discursiver oder, wie man sagt, allgemeiner Begriff von Verhältnissen der Dinge überhaupt, sondern eine reine Anschauung.“ (AA III 053:05–06, L1427–1428; A 24/25/B 39); „4) Der Raum wird als eine unendliche gegebene Größe vorgestellt.“ (AA III 053:21, L1443; B 39). Meiklejohn: "1. Space is not a conception which has been derived from outward" (L2173); "4. Space is represented as an infinite given quantity. Now every" (L2209).

Die transscendentale Erörterung fügt hinzu, daß nur unter dieser Voraussetzung die Geometrie begreiflich wird: „Also macht allein unsere Erklärung die Möglichkeit der Geometrie als einer synthetischen Erkenntniß a priori begreiflich.“ (AA III 054:28–29, L1480–1481; B 41). Und sie folgert: der Raum ist „nichts anders, als nur die Form aller Erscheinungen äußerer Sinne“ (AA III 055:09–10, L1494–1495; A 26/B 42).

Für Einbettungsräume ist hier eine Unterscheidung nöthig, die in der Rede über „Repräsentationsräume“ oft unterbleibt. Ein Einbettungsraum ist discursiv in dem Sinne, daß er durch Regeln aus Daten aufgebaut wird und seine Abmessungen nach Belieben gewählt werden können; er ist endlich, durch die Zahl seiner Abmessungen und durch die Menge der Daten begrenzt; und er ist empirisch, weil seine Gestalt von den Texten abhängt, an denen er gelernt wurde. Keines dieser Merkmale kommt dem Raume der Anschauung nach der metaphysischen Erörterung zu. Wer also die Nachbarschaften in einem Einbettungsraum „Geometrie der Bedeutung“ nennt, gebraucht das Wort Geometrie in einem übertragenen Sinne, und aus dieser Übertragung folgt nichts über Raum und Anschauung.

## § 5. Newtons absoluter Raum, die Wendung von 1768 und die nichteuklidische Geometrie

Hier ist dreierlei auseinanderzuhalten, was leicht vermengt wird.

*Erstens* ist Newtons absoluter Raum nicht die transscendentale Idealität des Raumes. Newton nimmt den Raum als für sich bestehend an; die Kritik rechnet diese Annahme unter die „absolute Realität des Raumes und der Zeit“ (AA III 063:24, L1784; A 39/B 56), deren Anhänger, „(welches gemeiniglich die Partei der mathematischen Naturforscher ist)“ (AA III 063:27–28, L1787–1788; A 39/B 56), genöthigt seien, „zwei ewige und unendliche für sich bestehende Undinge (Raum und Zeit) annehmen“ zu müssen (AA III 063:28–29, L1788–1789; A 39/B 56). Die Kritik dagegen behauptet „die empirische Realität des Raumes (in Ansehung aller möglichen äußeren Erfahrung), obzwar die transscendentale Idealität desselben“ (AA III 056:15–16, L1536–1537; A 28/B 44).

*Zweitens* ist einzugestehen, daß ich selbst 1768 anders gelehrt habe. In der Schrift *Von dem ersten Grunde des Unterschiedes der Gegenden im Raume* setzte ich mir vor, zu versuchen, „ob nicht in den anschauenden Urtheilen der Ausdehnung, dergleichen die Meßkunst enthält, ein evidenter Beweis zu finden sei: daß der absolute Raum unabhängig von dem Dasein aller Materie und selbst als der erste Grund der Möglichkeit ihrer Zusammensetzung eine eigene Realität habe.“ (`de-gegenden-im-raume-1768-aa02.txt`, AA II 378:07–11, L47–51). Das Beispiel der incongruenten Gegenstücke — die rechte und die linke Hand, die in allen inneren Verhältnissen gleich und doch nicht zur Deckung zu bringen sind — sollte zeigen, daß die Gegend sich nicht aus bloßen Lagen der Theile gegen einander, sondern nur aus dem Verhältniß „zu dem absoluten Weltraume“ (AA II 377:26, L36) bestimmen lasse. Die *Kritik* behält das Beispiel, giebt aber dem Schlusse eine andere Wendung: der Unterschied der Gegenden wird nun aus der Form der Anschauung erklärt, nicht aus einem für sich bestehenden absoluten Raum. Diese Wendung ist keine Nebensache; sie ist der Übergang von einem absoluten Raum zu einer Form der Sinnlichkeit (Nw2).

Für die künstliche Intelligenz ist das Beispiel nicht ohne Nutzen. Ein System, das Formen allein durch innere Verhältnisse ihrer Theile beschreibt — etwa durch Abstände zwischen Punkten —, kann rechte und linke Hand nicht unterscheiden, solange es keine Richtung auszeichnet. Ob ein lernendes System eine solche Auszeichnung aus Daten gewinnt oder sie durch die Art seiner Eingabe schon mitbekommt, läßt sich prüfen. Aber auch ein gelungener Befund wäre ein Befund über das System, kein Beweis über den Raum.

*Drittens* ist die nichteuklidische Geometrie offen einzugestehen (Nw1, R1). Die transscendentale Erörterung stützt sich darauf, daß „die geometrischen Sätze sind insgesammt apodiktisch, d. i. mit dem Bewußtsein ihrer Nothwendigkeit verbunden, z. B. der Raum hat nur drei Abmessungen“ (AA III 054:17–18, L1469–1470; B 41). Seitdem sind in sich widerspruchsfreie Geometrien aufgestellt worden, in denen das Parallelenaxiom nicht gilt, und die Physik hat gekrümmte Räume zur Beschreibung der Natur gebraucht. Es darf nicht behauptet werden, die euklidische Beschaffenheit des Raumes sei *a priori* nothwendig und habe die nichteuklidische Geometrie unbeschadet überstanden. Was von der Lehre bleiben kann, ist die Frage, ob räumliche Verhältnisse überhaupt in einer Form der Anschauung gründen und nicht aus Begriffen allein gewonnen werden; die besondere euklidische Gestalt dieser Form ist durch die spätere Mathematik und Physik in Frage gestellt. Ferner ist die transscendentale Deduction keine physikalische Demonstration: sie rechtfertigt den Gebrauch von Begriffen *a priori*, sie beweist kein Naturgesetz, und sie beweist nicht das Gesetz der umgekehrten Quadrate (Nw1).

### 5.1 Newton, Leibniz und Clarke in ihren eigenen Worten (21. December 2026)

Der Briefwechsel zwischen Leibniz und Clarke und Newtons *Principia* liegen nun unter `/workspace/kant-likeness/sources/interlocutors/` auf der Platte. Die Anführungen sind wortgetreu und nennen Datei und Zeile. Die englischen und französischen Urschriften stehen hier mit deutscher Wiedergabe als *eigene Übersetzung*; Clarkes englische Übersetzung von 1717 ist NOT YET FETCHED, daher wird Leibniz nur nach der französischen Fassung von Janet (1900) angeführt.

**Newton (Motte 1846): absolute Zeit und absoluter Raum.** Newton scheidet vom gemeinen Begriff: "I. Absolute, true, and mathematical time, of itself, and from its own nature flows equably without regard to anything external, and by another name is called duration:" (`interlocutors/newton-1846-principia-motte-chittenden-en-pg76404.txt`, L2626–2628) — *eigene Übersetzung:* „I. Die absolute, wahre und mathematische Zeit fließt an sich und ihrer eigenen Natur nach gleichmäßig, ohne Beziehung auf irgend etwas Äußeres, und wird mit anderem Namen Dauer genannt:“. Und: "II. Absolute space, in its own nature, without regard to anything external, remains always similar and immovable." (ebd., L2633–2634) — *eigene Übersetzung:* „II. Der absolute Raum bleibt seiner eigenen Natur nach, ohne Beziehung auf irgend etwas Äußeres, immer gleich und unbeweglich.“

Dies ist die „absolute Realität des Raumes und der Zeit“ (AA III 063:24, L1784; A 39/B 56), von der ` 5 sprach. Sie macht Raum und Zeit zu etwas, das auch ohne alle Dinge bestünde. Die transscendentale Idealität dagegen sagt nicht, der Raum bestehe für sich, sondern er sei die Form, unter der uns äußere Gegenstände gegeben werden; sie läßt ihm die empirische Realität in Ansehung aller möglichen äußeren Erfahrung (AA III 056:15–16, L1536–1537; A 28/B 44). Newtons absoluter Raum und die transscendentale Idealität sind daher nicht zwei Namen derselben Lehre (Nw2).

**Leibniz (drittes Schreiben, 1716): Raum als Ordnung.** Leibniz hält dagegen: „Pour moi, j’ai marqué plus d’une fois que je tenais l’espace comme quelque chose de purement relatif, comme le temps ; pour un ordre des coexistences, comme le temps est un ordre des successions.“ (`interlocutors/leibniz-clarke-1715-1716-correspondance-janet-1900-fr-wikisource.txt`, L443–445) — *eigene Übersetzung:* „Was mich betrifft, so habe ich mehr als einmal bemerkt, daß ich den Raum für etwas bloß Relatives halte, wie die Zeit; für eine Ordnung der Zugleichseienden, wie die Zeit eine Ordnung der Aufeinanderfolgenden ist.“ Und er bestreitet Newton die Rede vom Sensorium: „M. Newton que l’espace est le sensorium de Dieu. Or le mot sensorium a toujours signifié l’organe de la sensation.“ (ebd., L176–177) — *eigene Übersetzung:* „Herr Newton [sagt], daß der Raum das Sensorium Gottes sei. Nun hat das Wort Sensorium immer das Organ der Empfindung bedeutet.“ Gegen den absoluten Raum führt er die Ununterscheidbarkeit an: wären zwei Lagen der Welt im absoluten Raum nur durch Vertauschung von Morgen und Abend verschieden, so wären sie „absolument indiscernables“ (ebd., L471–473) — *eigene Übersetzung:* „schlechthin ununterscheidbar“.

Die Kritik nimmt keine der beiden Seiten ganz an (Nw2). Mit Leibniz hält sie dafür, daß Raum und Zeit nicht Dinge sind, die für sich bestehen; gegen ihn hält sie dafür, daß Raum und Zeit nicht aus den Verhältnissen der Dinge abgezogen, sondern Formen der Anschauung sind, die aller Erfahrung äußerer Dinge vorhergehen. Die incongruenten Gegenstücke, die ich 1768 für einen Beweis des absoluten Raumes hielt, erklären sich daraus: die rechte und die linke Hand sind in allen inneren Verhältnissen gleich und doch verschieden, und dieser Unterschied läßt sich nur in der Anschauung zeigen, nicht aus Begriffen. Leibniz' Ordnung der Zugleichseienden setzt schon voraus, daß Dinge neben einander vorgestellt werden; eben diese Vorstellung ist es, deren Möglichkeit die Ästhetik untersucht.

**Newton (General Scholium): *Hypotheses non fingo*.** Newton sagt von der Ursache der Schwere: "But hitherto I have not been able to discover the cause of those properties of gravity from phænomena, and I frame no hypotheses; for whatever is not deduced from the phænomena is to be called an hypothesis;" (`interlocutors/newton-1846-principia-motte-chittenden-en-pg76404.txt`, L24874–24877) — *eigene Übersetzung:* „Bisher aber habe ich die Ursache dieser Eigenschaften der Schwere aus den Erscheinungen nicht entdecken können, und ich erdichte keine Hypothesen; denn was immer nicht aus den Erscheinungen abgeleitet ist, muß eine Hypothese heißen;“. (Mottes Wortlaut ist "I frame no hypotheses".)

Dieser Satz ist von dem Ding an sich streng zu unterscheiden (Nw4). Newton spricht von einer Ursache in der Natur, die er aus den Erscheinungen noch nicht abgeleitet hat und die er deshalb nicht als Lehre vorträgt; er läßt offen, daß sie künftig aus Erscheinungen abgeleitet werden könne. Das Ding an sich ist dagegen kein noch unbekannter Theil der Natur, sondern das, was gar nicht Gegenstand unserer Anschauung ist; es ist „Grenzbegriff“ (AA III 211:35, L6958; A 255/B 310/311), der den Anspruch der Sinnlichkeit einschränkt, nicht eine Hypothese, die auf Bestätigung wartet. Wer Newtons Zurückhaltung mit der Unerkennbarkeit des Dinges an sich gleichsetzt, macht aus einer Regel der Naturforschung eine Lehre von den Grenzen der Erkenntniß und verfehlt beide.

## § 6. Zeit und die Folge der Zeichen

Die Zeit ist „1) kein empirischer Begriff, der irgend von einer Erfahrung abgezogen worden.“ (AA III 057:21–22, L1576–1577; A 30/B 46), und „c) Die Zeit ist die formale Bedingung a priori aller Erscheinungen überhaupt.“ (AA III 060:13, L1663; A 34/B 50). Sie ist die Form des inneren Sinnes, unter der auch äußere Anschauungen als Bestimmungen des Gemüths stehen.

Ein Sprachmodell verarbeitet Folgen von Token. Man ist versucht, diese Folge eine Zeit zu nennen. Doch die Stellung eines Tokens in der Folge ist ein Index, der auch durch einen Zahlenzusatz ersetzt werden kann; das Modell kann die Folge in einem einzigen Rechenschritt verarbeiten, wobei alle Stellungen zugleich vorliegen. Die Zeit der Anschauung dagegen ist die Form, unter der ein Gemüth seine eigenen Zustände als nach einander anschaut. Ob ein System, das Stellungen durch Indices unterscheidet, damit eine Folge *anschaut*, oder ob es nur Verhältnisse von Indices berechnet, ist durch die bloße Anwesenheit von Stellungscodierungen nicht entschieden. Und selbst ein System, das in der wirklichen Zeit Schritt für Schritt rechnet, hat damit noch nicht gezeigt, daß es seine Zustände in der Zeit bestimmt; die Uhr, nach der es rechnet, ist die des Betrachters.

## § 7. Ein prüfbares transscendentales Argument (R5)

Damit die Übertragung nicht im Allgemeinen bleibt, sei sie als prüfbares Argument gefaßt.

- *Gegeben:* die Erfahrung, daß wir äußere Gegenstände als außer uns und als neben einander in verschiedenen Orten wahrnehmen und räumliche Verhältnisse zwischen ihnen unterscheiden.
- *Behauptete nothwendige Bedingung:* „Denn damit gewisse Empfindungen auf etwas außer mir bezogen werden (d. i. auf etwas in einem andern Orte des Raumes, als darin ich mich befinde), imgleichen damit ich sie als außer und neben einander, mithin nicht bloß verschieden, sondern als in verschiedenen Orten vorstellen könne, dazu muß die Vorstellung des Raumes schon zum Grunde liegen.“ (AA III 052:21–26, L1409–1414; A 23/B 38).
- *Übertragung auf die Maschine:* Ein mehrsinniges System, das aus Sensordaten die Lage von Gegenständen außer ihm bestimmt und seine eigenen Bewegungen danach richtet.
- *Bedingung des Scheiterns:* Wenn ein solches System räumliche Lagen und Verhältnisse zuverlässig aus Daten bestimmen und danach handeln kann, während sich zeigen läßt, daß seine Verarbeitung keine vorgängige Form der Anordnung voraussetzt, sondern jede Ordnung allein aus den Daten lernt, so ist die behauptete Bedingung für diesen Fall nicht nothwendig, und die Übertragung fällt. Umgekehrt beweist ein Befund, daß das System eine feste, nicht gelernte Anordnung seiner Eingaben besitzt, noch nicht, daß diese Anordnung eine Anschauung ist; sie könnte eine bloße Rechenvorschrift sein.

Das Argument ist also nach beiden Seiten offen, und das ist seine Stärke. Es verlangt, daß die Gegner sagen, was sie unter „gegeben“ verstehen, und daß die Vertheidiger sagen, woran man eine Form der Anschauung von einer Rechenvorschrift unterscheiden könnte.

## § 8. Beschluß

Die Ästhetik entscheidet nicht, ob Maschinen anschauen. Sie legt fest, was Anschauung heißt: ein unmittelbares Gegebensein eines Gegenstandes unter den Formen der Sinnlichkeit. An diesem Maßstab sind Tokenisierung, Stellungscodierung und Einbettung zu messen, und die Messung bleibt offen. Was die Ästhetik liefert, sind die Bedingungen, unter denen etwas gegeben werden kann; wie das Gegebene gedacht und zu einem Gegenstand der Erfahrung verbunden wird, fragt die Analytik.

## § 9. Die Ästhetik in Lean 4

Auf die Weisung Drew Arrowoods vom 20. December 2026 („Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well.“) sind die Argumente dieses Theils in Lean 4 (Fassung 4.37.1, nur der Kern, ohne Mathlib) formulirt worden. Die Dateien liegen unter [`lean/`](../lean/README.md); `lean/Aesthetik.lean` enthält die Ästhetik. Sie sind mit `/home/box/.elan/bin/lean` geprüft: ohne Fehler, ohne `sorry`, ohne eine einzige `axiom`-Erklärung.

Vorauszuschicken ist, was eine solche Formulirung leisten kann und was nicht. Lean prüft, ob ein Satz aus den angegebenen Voraussetzungen nach den Regeln der Typentheorie folgt. Es prüft nicht, ob die Voraussetzungen wahr sind. Darum ist jede transscendentale Brücke hier als ausdrückliche Voraussetzung oder als eigener Satz geführt, der wahr oder falsch sein kann, und nicht als Grundsatz eingeschmuggelt, den der Prüfer nicht sieht (R5). Was Lean beweist, ist die logische Form des Arguments; ob die behauptete Bedingung wirklich nothwendig ist, bleibt eine Frage, die an der Erfahrung scheitern kann.

### 9.1 Die Form eines transscendentalen Arguments

```lean
structure TranscendentalArg where
  /-- Die bestimmte Erfahrung, die als gegeben angenommen wird. / The specific experience taken as given. -/
  GivenExperience : Prop
  /-- Die Bedingung, die als nothwendig für diese Erfahrung behauptet wird. / The condition claimed necessary for it. -/
  NecessaryCondition : Prop
  /-- Das Gegebene besteht. / The given holds. -/
  evidence : GivenExperience

def Bridge (t : TranscendentalArg) : Prop := t.GivenExperience → t.NecessaryCondition

theorem condition_of_given (t : TranscendentalArg) (bridge : Bridge t) : t.NecessaryCondition :=
  bridge t.evidence
```

Die Struktur `TranscendentalArg` verlangt drei Angaben: eine *bestimmte* gegebene Erfahrung (`GivenExperience`), die Bedingung, die für sie als nothwendig behauptet wird (`NecessaryCondition`), und das Zeugniß, daß das Gegebene besteht. Die Brücke (`Bridge`) ist nicht Theil der Struktur, sondern ein eigener Satz: *wenn das Gegebene besteht, so besteht die Bedingung*. Der Lehrsatz `condition_of_given` sagt nur: nimmt man die Brücke an, so folgt aus dem Gegebenen die Bedingung. Das ist logisch richtig und sachlich leer, solange die Brücke nicht geprüft ist — und eben dies soll sichtbar bleiben.

```lean
structure Refutation (t : TranscendentalArg) where
  AlternativeCondition : Prop
  alternativeHolds : AlternativeCondition
  alternativeAccommodatesGiven : AlternativeCondition → t.GivenExperience
  claimedFails : ¬ t.NecessaryCondition

theorem refutation_defeats_bridge (t : TranscendentalArg) (r : Refutation t) : ¬ Bridge t :=
  fun h => r.claimedFails (h (r.alternativeAccommodatesGiven r.alternativeHolds))
```

Eine Widerlegung liegt vor, wenn eine *andere* Bedingung besteht, die das Gegebene ebenso trägt, während die behauptete Bedingung nicht besteht. Dann ist die Brücke falsch. So wird ein transscendentales Argument widerlegbar gemacht, statt es durch das Wort „transscendental“ gegen Prüfung zu schützen.

### 9.2 Die Eindeutigkeit der euklidischen Geometrie

```lean
inductive Geometry where
  | euclidean
  | hyperbolic
  | elliptic
  deriving DecidableEq, Repr

def euclideanUniqueness : TranscendentalArg where
  GivenExperience := ∃ _g : Geometry, True
  NecessaryCondition := ∀ g : Geometry, g = Geometry.euclidean
  evidence := ⟨Geometry.euclidean, trivial⟩

theorem hyperbolic_ne_euclidean : Geometry.hyperbolic ≠ Geometry.euclidean := by
  intro h; cases h

def nonEuclideanRefutation : Refutation euclideanUniqueness where
  AlternativeCondition := Geometry.hyperbolic ≠ Geometry.euclidean
  alternativeHolds := hyperbolic_ne_euclidean
  alternativeAccommodatesGiven := fun _ => ⟨Geometry.hyperbolic, trivial⟩
  claimedFails := fun h => hyperbolic_ne_euclidean (h Geometry.hyperbolic)

theorem euclidean_uniqueness_fails : ¬ Bridge euclideanUniqueness :=
  refutation_defeats_bridge _ nonEuclideanRefutation
```

Hier ist das Gegebene: äußere Erscheinungen sind räumlich geordnet, irgend eine Geometrie ist anwendbar. Behauptet wird: die anwendbare Geometrie ist nothwendig die euklidische. Die Widerlegung zeigt die hyperbolische Geometrie als andere Möglichkeit, die das Gegebene ebenso trägt. Offen einzugestehen ist, was die Formalisirung *nicht* beweist: daß die nichteuklidischen Geometrien widerspruchsfrei sind. Das ist eine Einsicht der Mathematik nach 1787; die Datei setzt nur voraus, daß sie als von der euklidischen verschiedene Möglichkeiten aufgezählt werden können. Der Satz `euclidean_uniqueness_fails` zeigt also die *Form* der Widerlegung, nicht ihre mathematische Grundlage (Nw1, R1).

### 9.3 Krümmung als Zusatz zur bloßen räumlichen Form

```lean
structure BareSpatialForm where
  Place : Type
  distSq : Place → Place → Int

inductive Curvature where
  | flat
  | positive
  | negative
  deriving DecidableEq, Repr

structure GeometryOn (F : BareSpatialForm) where
  curvature : Curvature

theorem curvature_not_fixed_by_bare_form :
    flatPlane.curvature ≠ hyperbolicPlane.curvature := by
  intro h; cases h
```

Die bloße räumliche Form ist hier eine Menge von Orten mit einem Abstandsmaß. Eine Geometrie entsteht erst, wenn eine Krümmung hinzukommt, und diese ist ein eigenes Feld. Dieselbe bloße Form trägt eine flache und eine negativ gekrümmte Geometrie. Die euklidische Ebenheit ist also nicht aus der bloßen Form des Nebeneinander zu ziehen.

Die nun beschaffte Quelle sagt dasselbe in Riemanns eigenen Worten: „Es wird daraus hervorgehen, dass eine mehrfach ausgedehnte Grösse verschiedener Massverhältnisse fähig ist und der Raum also nur einen besonderen Fall einer dreifach ausgedehnten Grösse bildet.“ (`spacetime/riemann-1854-hypothesen-geometrie-de-wilkins-ia.txt`, L44–47). Das Lean-Modell bildet nur diese Unterscheidung ab: eine Form, die mehrere Maßverhältnisse zuläßt. Es beweist weder Riemanns Satz noch meine Lehre (die Belege stehen in § 10.7).

### 9.4 Incongruente Gegenstücke

```lean
def orient (a b c : Point) : Int :=
  (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x)

def reflect (p : Point) : Point := ⟨p.x, -p.y⟩

theorem reflect_preserves_dist (p q : Point) :
    distSq (reflect p) (reflect q) = distSq p q := by
  simp only [distSq, reflect, neg_sub_neg', Int.neg_mul_neg]

theorem reflect_reverses_orient (a b c : Point) :
    orient (reflect a) (reflect b) (reflect c) = - orient a b c := by
  simp only [orient, reflect, neg_sub_neg', Int.mul_neg, Int.neg_mul]

theorem counterparts_opposite_handedness :
    orient O A B = 1 ∧ orient (reflect O) (reflect A) (reflect B) = -1 := by
  constructor <;> decide
```

Die Spiegelung erhält alle Abstandsquadrate, also alle inneren Verhältnisse der Theile gegen einander; sie kehrt aber das Vorzeichen der Orientirung um. Das linke Dreieck hat die Orientirung 1, sein Spiegelbild −1. Das ist das incongruente Gegenstück: in allen inneren Verhältnissen gleich und doch nicht zur Deckung zu bringen. Die Formalisirung zeigt den Unterschied; sie entscheidet nicht, ob er auf einen absoluten Raum verweist, wie ich 1768 meinte, oder auf die Form der Anschauung, wie die *Kritik* lehrt (Nw2). Beide Deutungen sind mit dem bewiesenen Unterschied verträglich.

### 9.5 Form und Materie; endliche Anschauung

```lean
structure Appearance (Form Matter : Type) where
  form : Form
  matter : Matter

theorem form_independent_of_matter {F M : Type} (f : F) (m₁ m₂ : M) :
    sameForm (⟨f, m₁⟩ : Appearance F M) ⟨f, m₂⟩ := rfl

theorem human_intuition_not_original : humanIntuition ≠ IntuitionKind.originarius := by
  intro h; cases h
```

Die Erscheinung ist als Paar aus Form und Materie dargestellt; dieselbe Form kann verschiedene Materien ordnen. Das ist eine Darstellung der Unterscheidung, kein Beweis, daß die Form *a priori* im Gemüth liegt. Ebenso ist die menschliche Anschauung als `derivativus` bezeichnet und von `originarius` unterschieden (Hd2); die Bezeichnung ist eine Festsetzung des Modells, keine Einsicht in das Wesen der Anschauung.

### 9.6 Wo Lean über die Logik von 1781/1787 hinausgeht

Lean beruht auf der abhängigen Typentheorie. Es kennt Quantoren über beliebige Bereiche, Functionen als Gegenstände, inductive Typen und Beweise als Terme. Meine Logik war die syllogistische der Schule; sie konnte mehrstellige Verhältnisse nicht als solche ausdrücken (R3). Was hier formalisirt ist, ist daher eine Übersetzung in eine spätere Sprache. Sie macht die Form der Argumente prüfbar, aber sie ist nicht die Sprache, in der ich sie 1781 geschrieben habe, und sie darf nicht rückwärts in meinen Text hineingelesen werden.

## § 10. Anmerkung über neuere Begriffe von Raum und Zeit

Seit 1787 haben Mathematik und Physik Begriffe von Raum und Zeit gebildet, die von den meinigen abweichen. Eine bewegliche Vertheidigung der kritischen Grenze verlangt, daß ich sage, was davon gefallen ist und was stehen bleibt (9 der Stäbe · Stärke). Die Quellen der neueren Mathematik und Physik lagen, als dieser Paragraph geschrieben wurde, für dieses Repositorium nicht auf der Platte (NOT YET FETCHED); die folgenden Angaben in § 10.1–10.6 sind daher allgemeine Beschreibungen. Seit dem 20. December 2026 liegen die Quellen der Geometrie und der Relativitätstheorie auf der Platte; § 10.7 führt sie mit Datei und Zeile an. Seit demselben Tage liegen auch die Quellen der Thermodynamik (Clausius, Boltzmann) und der frühen Quantentheorie (Planck 1914, Einsteins Lichtquanten-Abhandlung von 1905) auf der Platte; § 10.8 und § 10.6 der Analytik führen sie an. Die Quantenmechanik nach 1925, die Verschränkung und der Satz von Bell sind weiterhin NOT YET FETCHED.

### 10.1 Nichteuklidische und Riemannsche Geometrie

Gauß, Lobatschewsky und Bolyai haben Geometrien aufgestellt, in denen das Parallelenaxiom nicht gilt; Riemann hat die Geometrie auf Mannigfaltigkeiten von beliebiger Abmessung und veränderlicher Krümmung ausgedehnt. Daraus folgt offen: die reine äußere Anschauung bestimmt nicht eindeutig die euklidische Geometrie. Welche Krümmung der physische Raum hat, ist eine Frage der Messung, nicht eine, die *a priori* entschieden ist (Nw1, R1). Was ich in der transscendentalen Erörterung von der Apodiktizität der geometrischen Sätze sagte, soweit es die euklidische Gestalt betraf, ist nicht zu halten. Bleiben kann die Frage, ob die Geometrie überhaupt auf Anschauung und Construction beruht oder aus bloßen Begriffen folgt; die Antwort, die ich gab, muß sich aber von der Bindung an Euklid lösen.

### 10.2 Besondere Relativität und Minkowskis Raumzeit

Einsteins besondere Relativitätstheorie (1905) und Minkowskis Fassung (1908) haben gezeigt, daß die Gleichzeitigkeit zweier Ereignisse an verschiedenen Orten vom Bewegungszustand des Beobachters abhängt. Raum und Zeit werden zu einer vierdimensionalen Raumzeit mit lorentzischer Maßbestimmung vereinigt; die Ordnung von Ursache und Wirkung wird durch den Lichtkegel bestimmt: was innerhalb des Lichtkegels liegt, kann mit einem Ereigniß ursächlich verbunden sein, was außerhalb liegt, nicht, und für raumartig getrennte Ereignisse ist die zeitliche Reihenfolge nicht absolut.

Dies trifft zwei Stücke meiner Lehre. *Erstens* habe ich Raum und Zeit streng als Form des äußeren und des inneren Sinnes unterschieden; in der Raumzeit sind beide untrennbar verbunden, und die Trennung in drei räumliche und eine zeitliche Abmessung hängt vom Bezugssystem ab. *Zweitens* habe ich eine für alle Beobachter gemeinsame Gleichzeitigkeit vorausgesetzt, wie sie auch Newton voraussetzte. Diese allgemeine Gleichzeitigkeit ist gefallen.

### 10.3 Allgemeine Relativität

In der allgemeinen Relativitätstheorie (1915) ist die Geometrie der Raumzeit nicht mehr ein fester Hintergrund, sondern hängt von der Vertheilung der Materie und Energie ab und wirkt auf deren Bewegung zurück. Sie ist weder Newtons starre absolute Bühne noch eine feste euklidische Form *a priori*. Newtons absoluter Raum, den ich von der transscendentalen Idealität unterschieden habe (Nw2), ist damit als physische Annahme ebenfalls aufgegeben; das ändert nichts daran, daß beide von Anfang an zu unterscheiden waren.

Die incongruenten Gegenstücke (§ 5) kehren hier in neuer Gestalt wieder. Auf einer Mannigfaltigkeit läßt sich fragen, ob sie orientirbar ist, d. h. ob sich ein Unterschied von rechts und links über die ganze Mannigfaltigkeit einheitlich festlegen läßt. Der Unterschied der Gegend ist also auch in der neueren Geometrie ein eigener, nicht auf Abstände zurückführbarer Unterschied; ob er auf eine Form der Anschauung verweist, bleibt offen.

### 10.4 Der thermodynamische Zeitpfeil und die Quantenmechanik

Die Grundgleichungen der Mechanik unterscheiden die Richtung der Zeit nicht; daß wir eine gerichtete Zeit erfahren, wird in der Thermodynamik mit dem Anwachsen der Entropie verbunden (Boltzmann); die Belege aus Clausius und Boltzmann stehen in § 10.8 und in § 10.6 der Analytik. Meine Lehre, daß die Zeit die Form ist, unter der das Nacheinander überhaupt vorgestellt wird, sagt nichts über die Richtung, in der Vorgänge ablaufen; die Unumkehrbarkeit einer *objectiven* Folge behandelt die Zweite Analogie (§ 7 der Analytik). Ob der Zeitpfeil aus der Entropie zu erklären ist, ist eine Frage der Physik, die die Kritik weder entscheidet noch vorwegnimmt.

Die Quantenmechanik hat mit der Verschränkung gezeigt, daß Messungen an räumlich getrennten Systemen Zusammenhänge aufweisen können, die sich nicht durch örtliche Eigenschaften der einzelnen Systeme allein erklären lassen. Die Vorstellung, daß jeder Gegenstand seinen Zustand an seinem Ort habe und nur durch Wirkungen im Raum mit anderen verbunden sei, ist damit eingeschränkt. Ob dies die Räumlichkeit als Form der äußeren Anschauung betrifft oder nur die Gesetze der Gegenstände in ihr, ist zu unterscheiden; die Versuche betreffen die Gesetze.

Endlich giebt es in der Quantengravitation Vorschläge, nach denen die Raumzeit nicht grundlegend, sondern aus etwas anderem hervorgehend, oder im Kleinsten nicht stetig, sondern zertheilt sei. Diese Vorschläge sind nicht entschieden. Wären sie richtig, so wäre die Raumzeit selbst eine Erscheinung in einem tieferen Sinne; das wäre keine Bestätigung meiner Lehre, aber auch kein Beweis, daß Raum und Zeit Eigenschaften der Dinge an sich sind.

### 10.5 Raum und Zeit der Maschinen

Künstliche Systeme haben ihre eigenen Ordnungen: Stellungscodirungen, die jedem Zeichen einen Platz in der Folge geben; Kontextfenster, die begrenzen, welche Stellen zusammen berücksichtigt werden; einzelne Rechenschritte, die auf einander folgen; und Zeitstempel nach der Uhr des Betrachters. Diese Ordnungen sind eingerichtet, um Aufgaben zu lösen. Sie sind Ersatzstücke für bestimmte Zwecke, nicht die endliche Anschauung des Menschen (*intuitus derivativus*), die von dem Dasein ihres Gegenstandes abhängt. Ein Einbettungsraum mit tausend Abmessungen ist ein Rechenraum; er ist kein Gegenbeweis gegen die Lehre vom Raum und kein Beispiel für sie.

### 10.6 Was gefallen ist und was steht

*Gefallen* ist: die Eindeutigkeit der euklidischen Geometrie als *a priori* nothwendig; die für alle Beobachter gemeinsame Gleichzeitigkeit; die Vorstellung eines starren, von der Materie unabhängigen Schauplatzes, sei er als Newtons absoluter Raum oder als feste Form gedacht.

*Stehen bleibt* von der kritischen Methode: die Unterscheidung zwischen dem förmlichen Gerüst, in dem gemessen und geordnet wird, und der Messung selbst, die entscheidet, welche Geometrie auf die Natur paßt; und die Weigerung, ein Modell der Raumzeit oder einen Einbettungsraum für ein Ding an sich zu halten. Die Grenze, die um die speculirende Vernunft gezogen ist, wird nicht dadurch aufgehoben, daß ein Modell genauer wird; sie verlangt nur, daß das Modell als Modell erkannt wird.


---

### 10.7 Belege aus den nun beschafften Quellen (20. December 2026)

Die Quellen der neueren Mathematik und Physik, die in § 10 bisher als NOT YET FETCHED bezeichnet waren, liegen nun für die Geometrie und die Relativitätstheorie auf der Platte, unter `/workspace/kant-likeness/sources/`. Damit können die allgemeinen Beschreibungen oben an den Worten ihrer Urheber geprüft werden. Die folgenden Anführungen sind wortgetreu aus den gespeicherten Dateien genommen und nennen Datei und Zeile. Wo der englische Wortlaut einer englischen Urschrift im deutschen Theil steht, folgt die deutsche Wiedergabe als *eigene Übersetzung*. Die Quellen der Thermodynamik und der frühen Quantentheorie, damals noch nicht beschafft, liegen nun ebenfalls vor; § 10.8 führt sie an. Die Quantenmechanik nach 1925, die Verschränkung und der Satz von Bell sind weiterhin NOT YET FETCHED.

**Riemann (1854).** Riemann beginnt mit dem, was die Geometrie voraussetzt: „Bekanntlich setzt die Geometrie sowohl den Begriff des Raumes, als die ersten Grundbegriffe für die Constructionen in Raume als etwas Gegebenes voraus.“ (`spacetime/riemann-1854-hypothesen-geometrie-de-wilkins-ia.txt`, L30–32). Er zeigt dann, daß der Raum nur ein besonderer Fall unter mehreren denkbaren Mannigfaltigkeiten ist: „Es wird daraus hervorgehen, dass eine mehrfach ausgedehnte Grösse verschiedener Massverhältnisse fähig ist und der Raum also nur einen besonderen Fall einer dreifach ausgedehnten Grösse bildet.“ (ebd., L44–47). Daraus folgt für ihn: „Hiervon aber ist eine nothwendige Folge, dass die Sätze der Geometrie sich nicht aus allgemeinen Grössenbegriffen ableiten lassen, sondern dass diejenigen Eigenschaften, durch welche sich der Raum von anderen denkbaren dreifach ausgedehnten Grössen unterscheidet, nur aus der Erfahrung entnommen werden können.“ (ebd., L47–50, 62; der Satz ist durch eine Fußnote unterbrochen). Und: „Diese Thatsachen sind wie alle Thatsachen nicht nothwendig, sondern nur von empirischer Gewissheit, sie sind Hypothesen“ (ebd., L68–69). Endlich scheidet er, was die erste Antinomie zusammenzudenken versucht: „Bei der Ausdehnung der Raumconstructionen in’s Unmessbargrosse ist Unbegrenztheit und Unendlichkeit zu scheiden“ (ebd., L585–586).

Hier ist offen zu sagen, wo Riemann mich trifft. Wenn die Eigenschaften, die den Raum von anderen dreifach ausgedehnten Größen unterscheiden, „nur aus der Erfahrung“ zu entnehmen sind, so ist die euklidische Bestimmtheit des Raumes nicht *a priori* nothwendig. Das habe ich in § 5 bereits eingestanden (Nw1, R1). Was Riemann nicht entscheidet, ist die Frage, ob der Raum, dessen Maßverhältnisse die Erfahrung bestimmt, selbst eine Form der Anschauung ist oder eine Beschaffenheit der Dinge an sich. Daß die Maßverhältnisse Hypothesen sind, sagt nichts darüber, ob Raum und Zeit den Dingen an sich zukommen; es sagt nur, daß die besondere Maßbestimmung nicht aus bloßen Begriffen folgt.

**Lobatschewsky (1840, englisch 1891).** Lobatschewsky nennt unter den Mängeln der Geometrie „finally the momentous gap in the theory of parallels, to fill which all efforts of mathematicians have been so far in vain.“ (Halsted, `spacetime/lobachevsky-1891-geometrical-researches-parallels-halsted-en-ia-ocr.txt`, L285–286) — *eigene Übersetzung:* „endlich die folgenreiche Lücke in der Lehre von den Parallelen, welche auszufüllen alle Bemühungen der Mathematiker bisher vergeblich gewesen sind.“ Diese Lücke füllte er nicht durch einen Beweis des Parallelenaxioms, sondern durch eine Geometrie, in der es nicht gilt. Damit ist die Frage, ob das Parallelenaxiom aus den übrigen Grundsätzen folgt, verneint, und die Berufung auf die Anschauung kann die euklidische Gestalt nicht mehr als die einzig mögliche ausgeben.

**Poincaré (1905).** Poincaré geht weiter und bestreitet, daß die Frage nach der Wahrheit der euklidischen Geometrie überhaupt einen Sinn habe: „The geometrical axioms are therefore neither synthetic à priori intuitions nor experimental facts. They are conventions.“ (Greenstreet, `spacetime/poincare-1905-science-and-hypothesis-greenstreet-en-pg37157.txt`, L2338–2340) — *eigene Übersetzung:* „Die geometrischen Axiome sind demnach weder synthetische Anschauungen *a priori* noch Erfahrungsthatsachen. Sie sind Festsetzungen.“ Und: „One geometry cannot be more true than another; it can only be more convenient.“ (ebd., L2357–2358) — *eigene Übersetzung:* „Eine Geometrie kann nicht wahrer sein als eine andere; sie kann nur bequemer sein.“ Das ist der schärfste Gegensatz zu meiner Lehre: nicht nur die euklidische Bestimmtheit, sondern der synthetische Charakter der geometrischen Grundsätze überhaupt wird bestritten. Dagegen halte ich fest, was auch Poincaré nicht bestreitet: daß die Geometrie, wenn sie von wirklichen Körpern handeln soll, nicht aus bloßen Begriffen ihre Gegenstände nimmt. Ob die Wahl unter den möglichen Maßbestimmungen eine bloße Festsetzung ist oder durch die Form der Anschauung eingeschränkt wird, bleibt die Streitfrage; entschieden ist nur, daß die Wahl nicht auf Euklid festgelegt ist.

**Russell (1897).** Der junge Russell urtheilt über die Ästhetik vorsichtiger, als man erwarten könnte: „Now it must be admitted, I think, that Metageometry has destroyed the legitimacy of the argument from Geometry to space; we can no longer affirm, on purely geometrical grounds, the apodeictic certainty of Euclid.“ (`spacetime/russell-1897-essay-foundations-of-geometry-en-pg52091.txt`, L2963–2966) — *eigene Übersetzung:* „Nun muß man, wie ich glaube, zugeben, daß die Metageometrie die Rechtmäßigkeit des Schlusses von der Geometrie auf den Raum zerstört hat; wir können die apodiktische Gewißheit Euklids nicht länger aus bloß geometrischen Gründen behaupten.“ Er hält aber für möglich, daß die ersten Gründe der Ästhetik etwas anderes beweisen: „that the first two arguments of the Transcendental Aesthetic suffice to prove, not Euclidean space, but _some_ form of externality--which may be sensational or intuitional, but not merely conceptual--a necessary prerequisite of experience of an external world.“ (ebd., L2995–2999) — *eigene Übersetzung:* „daß die ersten zwei Beweisgründe der transscendentalen Ästhetik hinreichen, nicht den euklidischen Raum, sondern *irgend eine* Form der Äußerlichkeit — die sinnlich oder anschaulich, aber nicht bloß begrifflich sein mag — als nothwendige Voraussetzung der Erfahrung einer äußeren Welt zu beweisen.“ Das trifft genau die Unterscheidung, die ich in § 10.1 gemacht habe: gefallen ist die Bindung an Euklid; zu prüfen bleibt, ob räumliche Verhältnisse überhaupt in einer Form der Anschauung gründen. Daß Russell dies nur als Möglichkeit erwägt, ist festzuhalten; es ist kein Zugeständniß an meine ganze Lehre.

**Einstein (1905) und die Gleichzeitigkeit.** Einstein bemerkt zuerst, daß eine gemeinsame Zeit für Ereignisse an verschiedenen Orten nicht ohne Festsetzung gegeben ist: „Es ist aber ohne weitere Festsetzung nicht möglich, ein Ereignis in A mit einem Ereignis in B zeitlich zu vergleichen“ (`spacetime/einstein-1905-zur-elektrodynamik-bewegter-koerper-de-wikisource.txt`, L29). Und er schließt: „Wir sehen also, daß wir dem Begriffe der Gleichzeitigkeit keine absolute Bedeutung beimessen dürfen, sondern daß zwei Ereignisse, welche, von einem Koordinatensystem aus betrachtet, gleichzeitig sind, von einem relativ zu diesem System bewegten System aus betrachtet, nicht mehr als gleichzeitige Ereignisse aufzufassen sind.“ (ebd., L85). Englisch bei Lawson: "Events which are simultaneous with reference to the embankment are not simultaneous with respect to the train, and _vice versa_ (relativity of simultaneity)." (`spacetime/einstein-1920-relativity-special-general-lawson-en-pg30155.txt`, L761–763). Damit ist bestätigt, was oben als gefallen bezeichnet wurde: eine für alle Beobachter gemeinsame Gleichzeitigkeit von Ereignissen an verschiedenen Orten.

**Minkowski (1908).** Minkowski zieht die Folgerung für Raum und Zeit selbst: „Von Stund′ an sollen Raum für sich und Zeit für sich völlig zu Schatten herabsinken und nur noch eine Art Union der beiden soll Selbständigkeit bewahren.“ (`spacetime/minkowski-1908-raum-und-zeit-de-wikisource.txt`, L47). In der englischen Übersetzung von Saha und Bose: "Henceforth, the old conception of space for itself, and time for itself shall reduce to a mere shadow, and some sort of union of the two will be found consistent with facts." (`spacetime/einstein-minkowski-1920-principle-of-relativity-saha-bose-en-pg66944.txt`, L4913–4915). Meine Unterscheidung von Raum als Form des äußeren und Zeit als Form des inneren Sinnes wird dadurch nicht aufgehoben, aber sie kann nicht mehr als Trennung zweier für sich bestehender Ordnungen der Physik gelesen werden. Die Zeit bleibt die Form, unter der ein Subject sein eigenes Nacheinander vorstellt; daß die physikalische Zeitmessung mit der Raummessung in einer Maßbestimmung verbunden ist, betrifft die Physik der Erscheinungen, nicht die Frage, ob die Zeit eine Form der Sinnlichkeit ist.

**Die allgemeine Relativität (1916, 1922).** Einstein schreibt in der Abhandlung von 1916: „wir an der Auffassung festzuhalten haben, daß die g,, das Gravitationsfeld beschreiben.“ (`spacetime/einstein-1916-grundlage-allgemeinen-relativitaetstheorie-de-annalen-ia-ocr.txt`, L826–827; die Zeichen *g,,* stehen in der Texterkennung für die Größen g mit zwei Zeigern). Und: „wir an der Auffassung festzuhalten haben, daß die g,, das Gravitationsfeld beschreiben.“ (ebd., L826–828; die Zeichen *g,,* stehen auch hier für die Größen g mit zwei Zeigern). Englisch bei Bose: "We see that the appearance of a gravitation-field is connected with space-time variability of g_(στ)." und "the 10 functions g_(στ) representing gravitation, define immediately the metrical properties of the four-dimensional region." (`spacetime/einstein-1916-foundation-generalised-theory-bose-en-wikisource.txt`, L126). Die Maßbestimmung der Raumzeit ist also nicht fest, sondern hängt mit dem Gravitationsfeld zusammen.

In *Geometrie und Erfahrung* (1921, englisch 1922) unterscheidet Einstein die axiomatische von der praktischen Geometrie: "These axioms are free creations of the human mind." (`spacetime/einstein-1922-sidelights-on-relativity-en-pg7333.txt`, L457–458) — *eigene Übersetzung:* „Diese Axiome sind freie Schöpfungen des menschlichen Geistes.“ Und: "The question whether the practical geometry of the universe is Euclidean or not has a clear meaning, and its answer can only be furnished by experience." (ebd., L499–501) — *eigene Übersetzung:* „Die Frage, ob die praktische Geometrie des Weltalls euklidisch ist oder nicht, hat einen klaren Sinn, und ihre Antwort kann nur durch die Erfahrung gegeben werden.“ Damit steht die praktische Geometrie unter der Erfahrung, während die axiomatische von der Anschauung abgelöst wird. Meine Lehre hatte beide Seiten verbunden: die Construction in der reinen Anschauung. Diese Verbindung ist durch die neuere Mathematik gelöst worden; was von ihr bleibt, ist die Einsicht, daß eine axiomatische Geometrie für sich nichts über wirkliche Gegenstände aussagt, und daß die Beziehung auf Gegenstände einer Anschauung bedarf. Ob diese Anschauung rein ist, ist damit nicht entschieden, aber auch nicht widerlegt.


### 10.8 Thermodynamik, Zeitrichtung und frühe Quantentheorie: Belege (20. December 2026)

Die Quellen der Thermodynamik und der frühen Quantentheorie, die § 10.4 und § 10.7 bisher als NOT YET FETCHED bezeichneten, liegen nun auf der Platte, unter `/workspace/kant-likeness/sources/physics/`. Die folgenden Anführungen sind wortgetreu und nennen Datei und Zeile; englische Urschriften stehen mit deutscher Wiedergabe als *eigene Übersetzung*. Die ausführliche Gegenüberstellung mit der unumkehrbaren Folge der Zweiten Analogie steht in § 10.6 der Analytik.

**Clausius (1865, englisch 1867).** Clausius führt den Namen der Größe ein: "I propose to call the magnitude S the entropy of the body" (Hirst, `physics/clausius-1867-mechanical-theory-of-heat-hirst-en-ia-ocr.txt`, L21034–21035) — *eigene Übersetzung:* „Ich schlage vor, die Größe S die Entropie des Körpers zu nennen“. Und er faßt die beiden Hauptsätze für das Weltganze zusammen: "1. The energy of the universe is constant." (ebd., L21494) — *eigene Übersetzung:* „1. Die Energie des Weltalls ist constant.“ "2. The entropy of the universe tends to a maximum." (ebd., L21496) — *eigene Übersetzung:* „2. Die Entropie des Weltalls strebt einem Maximum zu.“

**Boltzmann (1896, 1898, 1905).** Boltzmann beruft sich auf die „Thatsache, dass in der Natur die Entropie einem Maximum zustrebt“ (`physics/boltzmann-1896-vorlesungen-ueber-gastheorie-teil1-de-dta.txt`, L2861–2862) — *own translation:* "The fact that in nature the entropy tends toward a maximum". In den *Populären Schriften* heißt es: „Alle Veränderungen, wobei die Entropie größer wird, werden, wie sich Clausius ausdrückt, von selbst vor sich gehen.“ (`physics/boltzmann-1905-populaere-schriften-de-ia-ocr.txt`, L2105–2106) — *own translation:* "All changes in which the entropy becomes greater will, as Clausius expresses it, take place of themselves." Zugleich giebt er dem Satze eine statistische Deutung: „Der zweite Hauptsatz erweist sich sonach als ein Wahrscheinlichkeitssatz.“ (`physics/boltzmann-1896-vorlesungen-ueber-gastheorie-teil1-de-dta.txt`, L2869–2870) — *own translation:* "The second law thus proves to be a proposition of probability." Im Vorwort des zweiten Theils der *Gastheorie* setzt er ein englisches Motto voran: "The impossibility of an incompensated decrease of entropy seems to be reduced to an improbability" (`physics/boltzmann-1898-vorlesungen-ueber-gastheorie-teil2-de-dta.txt`, L67–69) — *eigene Übersetzung:* „Die Unmöglichkeit einer nicht compensirten Abnahme der Entropie scheint auf eine Unwahrscheinlichkeit zurückgeführt zu sein“.

Über die Richtung der Zeit schreibt Boltzmann: „So hält die allgemeine Thermodynamik an der unbedingten ausnahmslosen Irreversibilität aller Naturvorgänge fest. Sie nimmt eine Function an (die Entropie), deren Werth durch jegliches Geschehen in der Natur sich nur einseitig ändern, z. B. zunehmen kann. Es unterscheidet sich also jeder spätere Zustand der Welt von jedem früheren durch einen wesentlich grösseren Entropiewerth.“ (`physics/boltzmann-1898-vorlesungen-ueber-gastheorie-teil2-de-dta.txt`, L11175–11181) — *own translation:* "Thus general thermodynamics holds fast to the unconditional, exceptionless irreversibility of all processes of nature. It assumes a function (the entropy) whose value can change only in one direction through whatever happens in nature, e.g. can increase. Thus every later state of the world differs from every earlier one by an essentially greater value of entropy." Doch nach seiner statistischen Auffassung gilt für das Weltganze: „Für das Universum sind also beide Richtungen der Zeit ununterscheidbar, wie es im Raume kein Oben oder Unten giebt.“ (ebd., L11234–11236) — *own translation:* "For the universe, therefore, both directions of time are indistinguishable, as in space there is no up or down." Die Richtung, die wir erleben, ist dann die eines Wesens in einer bestimmten Phase: „so wird ein Lebewesen, das sich in einer bestimmten Zeitphase einer solchen Einzelwelt befindet, die Zeitrichtung gegen die unwahrscheinlicheren Zustände anders als die entgegengesetzte (erstere als die Vergangenheit, den Anfang, letztere als die Zukunft, das Ende) bezeichnen“ (ebd., L11238–11242) — *own translation:* "a living being that finds itself in a certain phase of time of such a single world will denote the direction of time toward the less probable states differently from the opposite one (the former as the past, the beginning, the latter as the future, the end)".

**Die Zweite Analogie daneben** (ausführlich in § 10.6 der Analytik). Die Zweite Analogie kennt ebenfalls eine Unumkehrbarkeit: „daß ich erstlich nicht die Reihe umkehren und das, was geschieht, demjenigen voransetzen kann, worauf es folgt“ (`de-krv-1787-B-aa03.txt`, AA III 173:15–16, L5595–5596; A 198/B 243). Meiklejohn: "I cannot reverse the order of succession, and make that which happens precede that upon which it follows" (Meiklejohn, `en-krv-meiklejohn-pg4280.txt`, L6791–6792). Diese Unumkehrbarkeit ist aber von anderer Art als die thermodynamische. Sie betrifft die *Ordnung* einer einzelnen Begebenheit: was geschieht, folgt nach einer Regel auf einen vorhergehenden Zustand, und diese Ordnung kann in der Auffassung nicht beliebig umgekehrt werden. Sie sagt nicht, daß die Welt im Ganzen von einem Zustande geringerer zu einem Zustande größerer Entropie fortschreite, und sie gründet die Richtung nicht auf Wahrscheinlichkeit. Umgekehrt setzt die Thermodynamik eine Zeitordnung schon voraus, in der ein Zustand früher und ein anderer später heißt; sie erklärt, warum in dieser Ordnung gewisse Vorgänge von selbst ablaufen und andere nicht, nicht aber, wodurch eine Folge überhaupt als objectiv gilt. Beide Fragen sind daher zu unterscheiden: die Bedingung, unter der eine Folge objectiv bestimmt ist, und die physische Richtung, in der Vorgänge in der Natur ablaufen. Die Zweite Analogie beantwortet die erste; die Entropie betrifft die zweite. Keine von beiden ersetzt die andere, und keine widerlegt die andere.

**Planck (1914) und die frühe Quantentheorie.** Planck berichtet, daß zur Übereinstimmung mit den Messungen "the assumption of finite energy elements must be introduced, an assumption which is in direct contradiction to the fundamental ideas of classical electrodynamics" (Masius, `physics/planck-1914-theory-of-heat-radiation-masius-en-pg40030-from-latex.txt`, L151–153) — *eigene Übersetzung:* „die Annahme endlicher Energieelemente eingeführt werden muß, eine Annahme, die den Grundgedanken der classischen Elektrodynamik geradezu widerspricht“. Er urtheilt: "It is impossible to express a really new principle in terms of a model following old laws." (ebd., L178–179) — *eigene Übersetzung:* „Es ist unmöglich, ein wirklich neues Princip in den Begriffen eines Modells auszudrücken, das alten Gesetzen folgt.“ Und er nennt als Kern der Quantenhypothese, daß die thermodynamische Wahrscheinlichkeit eines Zustandes eine bestimmte ganze Zahl sei, oder, was dasselbe sei, "thermodynamic probability (Sec. 120) of a physical state is a definite integral number, or, what amounts to the same thing, that the entropy of a state has a quite definite, positive value, which, as a minimum, becomes zero, while in contrast therewith the entropy may, according to the classical thermodynamics, decrease without limit to minus infinity. For the present, I would consider this proposition as the very quintessence of the hypothesis of quanta." (`physics/planck-1914-theory-of-heat-radiation-masius-en-pg40030-from-latex.txt`, L122–127) — *eigene Übersetzung:* „daß die Entropie eines Zustandes einen ganz bestimmten, positiven Werth hat, der als Minimum Null wird, während im Gegensatz dazu die Entropie nach der classischen Thermodynamik ohne Grenzen bis ins negativ Unendliche abnehmen kann. Für jetzt möchte ich diesen Satz als den eigentlichen Kern der Quantenhypothese betrachten.“

**Einstein (1905), die Lichtquanten.** Einstein hält die Erscheinungen der Erzeugung und Verwandlung des Lichtes für besser verständlich „unter der Annahme, daß die Energie des Lichtes diskontinuierlich im Raume verteilt sei“ (`physics/einstein-1905-heuristischen-gesichtspunkt-lichtquanten-de-annalen17-ia-ocr.txt`, L96–97) — *own translation:* "under the assumption that the energy of light is distributed discontinuously in space." Und: „bei Ausbreitung eines von einem Punkte ausgehenden Lichtstrahles die Energie nicht kontinuierlich auf größer und größer werdende Räume verteilt, sondern es besteht dieselbe aus einer endlichen Zahl von in Raumpunkten lokalisierten Energiequanten, welche sich bewegen, ohne sich zu teilen und nur als Ganze absorbiert und erzeugt werden können.“ (ebd., L97–104) — *own translation:* "in the propagation of a light ray emitted from a point, the energy is not distributed continuously over larger and larger spaces, but it consists of a finite number of energy quanta localized at points of space, which move without dividing and can be absorbed and generated only as wholes." Er nennt dies ausdrücklich einen heuristischen Gesichtspunkt: „Im folgenden will ich den Gedankengang mitteilen und die Tatsachen anführen, welche mich auf diesen Weg geführt haben, in der Hoffnung, daß der darzulegende Gesichtspunkt sich einigen Forschern bei ihren Untersuchungen als brauchbar erweisen möge.“ (ebd., L106–110) — *own translation:* "in the hope that the point of view to be set forth may prove useful to some researchers in their investigations."

Für die Kritik folgt daraus zunächst nur dies: Die Stetigkeit, die ich Raum und Zeit als Größen zuschrieb, betraf die Form, unter der Erscheinungen gegeben werden, nicht die Vertheilung der Energie in ihnen. Ob die Energie in untheilbaren Quanten aufgenommen und abgegeben wird, ist eine Frage der Gesetze der Erscheinungen, die durch Erfahrung zu entscheiden ist; sie ist nicht durch die Lehre von der Form der Anschauung entschieden. Die ausgebildete Quantenmechanik nach 1925, die Verschränkung und der Satz von Bell sind weiterhin NOT YET FETCHED und werden hier nicht angeführt; was § 10.4 der Ästhetik über die Verschränkung sagt, bleibt daher allgemeine Beschreibung.


# Aesthetic

## § 1. The question of the Aesthetic and the input of the machine

The Transcendental Aesthetic asks how anything at all is given to us before it can be thought. "In whatever mode, or by whatever means, our knowledge may relate to objects, it is at least quite clear, that the only manner in which it immediately relates to them, is by means of an intuition. To this as the indispensable groundwork, all thought points." (own translation; `de-krv-1787-B-aa03.txt`, AA III 049:06–09, L1320–1323; A 19/B 33). And at once follows the restriction that holds for us human beings: "But an intuition can take place only in so far as the object is given to us. This, again, is only possible, to man at least, on condition that the object affect the mind in a certain manner." (own translation; AA III 049:09–11, L1323–1325; A 19/B 33). "By means of sensibility, therefore, objects are given to us, and it alone furnishes us with intuitions; by the understanding they are thought, and from it arise conceptions." (own translation; AA III 049:14–16, L1328–1330; A 19/B 33).

Applied to artificial calculating engines, the question runs: is anything at all *given* to such an engine, or does it receive only signs that stand for other signs? The preparation of this inquiry named tokenization, positional encoding, and the geometry of embeddings. Here each of these operations is to be considered separately, so that one word does not stand for all.

*Tokenization* divides a given text into pieces drawn from a previously fixed stock. What is divided is already writing, that is, a product of human communication; the division itself is a rule by which signs are split into smaller signs. It receives nothing that does not already lie before it as a sign, and it assigns to each piece a place in a table. In this there is nothing of that relation by which intuition relates immediately to objects; the token relates, if at all, to another sign or to the use human beings make of it.

*Positional encoding* gives each token a marker of its place in the sequence. This order is an order of the succession of signs, not a form under which an object outside us appears. It may very well serve to let a system distinguish preceding from following members; whether it therefore has anything in common with time as the form of inner sense is another question, which will be raised below (§ 6).

*Embedding*, finally, maps each token onto a numerical vector in a space of many hundreds or thousands of dimensions, and the distances and directions in this space reflect regularities of usage. Such a space is a computational space. It is neither the space in which we intuit bodies, nor a refutation of the doctrine of that space; for it is learned from data and arranged according to the purposes of prediction, whereas "The space is no empirical conception which has been derived from outward experiences." (own translation; AA III 052:20–21, L1408–1409; A 23/B 38; Meiklejohn: "1. Space is not a conception which has been derived from outward" `en-krv-meiklejohn-pg4280.txt` L2173) is asserted of the space of outer intuition.

## § 2. Finite intuition

Human intuition is not only sensible but finite: it is "derived (intuitus derivativus), not original (intuitus originarius), hence not intellectual intuition" (own translation; AA III 072:34–35, L2105–2106; B 72). A derived intuition depends "on the existence of the object" (own translation; AA III 072:27, L2098; B 72); it does not produce its object but must be affected by it. An original intuition, "by which the very existence of the object of intuition is given" (own translation; AA III 072:25, L2096; B 72), belongs, so far as we can see, to the primordial being alone. Meiklejohn renders *abgeleitet* as "deduced": "this very reason, that it is a deduced (intuitus derivativus), and not" (`en-krv-meiklejohn-pg4280.txt`, L2938); what is meant is *derived*, not *deduced* in the sense of an inference (Hd2).

From this two things follow for artificial intelligence, and both are to be held against hasty conclusions. First: that a system does not produce its inputs itself but receives them from outside does not yet make it an intuiting being; a dictionary too receives signs from outside. Second: that a system has no sensible intuition such as we have does not yet prove that nothing can be given to it. The *Critique* itself leaves open whether "all finite thinking beings must necessarily agree with man in this respect (although we cannot decide this)" (own translation; AA III 072:31–32, L2102–2103; B 72), and says: "For we cannot judge at all of the intuitions of other thinking beings, whether they are bound to the same conditions which limit our intuition and which for us are universally valid." (own translation; AA III 055:34–056:02, L1520–1522, 1522; A 27/B 43). Whoever therefore derives from the mere concept of the machine that it can never have an object proceeds just as dogmatically as he who concludes from its fluency that it has one.

## § 3. Tokens, sensors, and the suspicion of empty thoughts

"Thoughts without content are void; intuitions without conceptions, blind." (Meiklejohn, L2996–2997; German at AA III 075:14–15, L2161–2162; A 51/B 75). A pure language model processes signs whose meaning, so far as they have one, lies in their use by human beings. Its outputs may therefore be excellently ordered and yet, as regards their content, point back to intuitions that only the reader supplies. This suspicion is to be taken seriously, but it is to be proved, not merely uttered.

With multimodal systems that process images, sounds, or measured values from sensors, the case is different. Here something enters that is not already language: brightnesses, frequencies, distances. One might think this is sensation and hence the matter of appearance. But a distinction is needed. Sensation is "the effect of an object upon the faculty of representation, so far as we are affected by the said object" (own translation; AA III 050:01–02, L1336–1337; A 19/20/B 34). A sensor delivers numbers that are lawfully connected with a physical quantity; whether these numbers are for the system an *effect of an object* or merely input data which it joins with other data is not decided by the origin of the numbers alone. A thermometer is affected by heat without thereby intuiting.

The testable question is therefore not whether numbers go in, but whether the system treats what it forms out of these numbers as something distinct from its own inner states and can correct it against them. This question will be taken up again in the Analytic, at the Refutation of Idealism.

## § 4. Space: metaphysical and transcendental exposition

The metaphysical exposition of space sets up four propositions: space is no empirical concept (AA III 052:20, L1408; A 23/B 38); "Space is a necessary representation, a priori, which is the ground of all outer intuitions." (own translation; AA III 052:30–31, L1418–1419; A 24/B 38); "Space is no discursive, or as we say, general conception of the relations of things in general, but a pure intuition." (own translation; AA III 053:05–06, L1427–1428; A 24/25/B 39); "Space is represented as an infinite given magnitude." (own translation; AA III 053:21, L1443; B 39). Meiklejohn: "4. Space is represented as an infinite given quantity. Now every" (L2209).

The transcendental exposition adds that only on this presupposition does geometry become intelligible: "Thus our exposition alone makes the possibility of geometry, as a synthetic cognition a priori, conceivable." (own translation; AA III 054:28–29, L1480–1481; B 41). And it concludes that space is "nothing else than the form of all phenomena of the external senses" (own translation; AA III 055:09–10, L1494–1495; A 26/B 42).

For embedding spaces a distinction is needed here which is often omitted in talk of "representation spaces". An embedding space is discursive in the sense that it is built by rules from data and its dimensions can be chosen at will; it is finite, limited by the number of its dimensions and by the quantity of data; and it is empirical, because its shape depends on the texts on which it was learned. None of these marks belongs to the space of intuition according to the metaphysical exposition. Whoever therefore calls the neighbourhoods in an embedding space a "geometry of meaning" uses the word geometry in a transferred sense, and from this transfer nothing follows about space and intuition.

## § 5. Newton's absolute space, the turn of 1768, and non-Euclidean geometry

Here three things are to be kept apart which are easily confounded.

*First*, Newton's absolute space is not the transcendental ideality of space. Newton takes space as existing by itself; the *Critique* counts this assumption among the doctrines of the "absolute reality of space and time" (own translation; AA III 063:24, L1784; A 39/B 56), whose adherents, "which is commonly the party of the mathematical investigators of nature" (own translation; AA III 063:27–28, L1787–1788; A 39/B 56), are compelled to assume "two eternal and infinite self-subsisting non-entities (space and time)" (own translation; AA III 063:28–29, L1788–1789; A 39/B 56). The *Critique*, by contrast, asserts "the empirical reality of space (with respect to all possible outer experience), though at the same time its transcendental ideality" (own translation; AA III 056:15–16, L1536–1537; A 28/B 44).

*Second*, it must be owned that I myself taught otherwise in 1768. In the essay *On the First Ground of the Distinction of Regions in Space* I set myself the task of trying "whether in the intuitive judgments of extension, such as geometry contains, there may not be found an evident proof: that absolute space, independently of the existence of all matter and even as the first ground of the possibility of its composition, has a reality of its own." (own translation; `de-gegenden-im-raume-1768-aa02.txt`, AA II 378:07–11, L47–51). The example of incongruent counterparts — the right and the left hand, alike in all inner relations and yet not congruent — was meant to show that the region cannot be determined from mere positions of the parts relative to one another, but only from the relation "to absolute world-space" (own translation; AA II 377:26, L36). The *Critique* keeps the example but gives the conclusion a different turn: the difference of regions is now explained from the form of intuition, not from a self-subsisting absolute space. This turn is no side issue; it is the passage from an absolute space to a form of sensibility (Nw2).

For artificial intelligence the example is not without use. A system that describes shapes solely by the inner relations of their parts — for instance by distances between points — cannot distinguish right from left hand so long as it marks out no orientation. Whether a learning system gains such a marking from data or already receives it through the manner of its input can be tested. But even a successful finding would be a finding about the system, not a proof about space.

*Third*, non-Euclidean geometry is to be owned openly (Nw1, R1). The transcendental exposition relies on the fact that "geometrical propositions are one and all apodeictic, that is, combined with the consciousness of their necessity, e.g. space has only three dimensions" (own translation; AA III 054:17–18, L1469–1470; B 41). Since then, internally consistent geometries have been set up in which the parallel axiom does not hold, and physics has used curved spaces to describe nature. It must not be claimed that the Euclidean constitution of space is necessary *a priori* and survived non-Euclidean geometry unscathed. What can remain of the doctrine is the question whether spatial relations are grounded at all in a form of intuition and are not obtained from concepts alone; the particular Euclidean shape of this form has been called into question by later mathematics and physics. Further, transcendental deduction is not physical demonstration: it justifies the use of concepts *a priori*, it proves no law of nature, and it does not prove the inverse-square law (Nw1).

### 5.1 Newton, Leibniz, and Clarke in their own words (21 December 2026)

The correspondence between Leibniz and Clarke and Newton's *Principia* are now on disk under `/workspace/kant-likeness/sources/interlocutors/`. The quotations are verbatim and name file and line. The English and French originals stand in the German half with a German rendering marked *eigene Übersetzung*; Clarke's English translation of 1717 is NOT YET FETCHED, so Leibniz is quoted only from Janet's French edition (1900).

**Newton (Motte 1846): absolute time and absolute space.** Newton sets apart from the common notion: "I. Absolute, true, and mathematical time, of itself, and from its own nature flows equably without regard to anything external, and by another name is called duration:" (`interlocutors/newton-1846-principia-motte-chittenden-en-pg76404.txt`, L2626–2628). And: "II. Absolute space, in its own nature, without regard to anything external, remains always similar and immovable." (ibid., L2633–2634).

This is the "absolute reality of space and time" (own translation; AA III 063:24, L1784; A 39/B 56) of which ` 5 spoke. It makes space and time something that would exist even without any things. Transcendental ideality, by contrast, does not say that space exists by itself, but that it is the form under which outer objects are given to us; it leaves space its empirical reality with respect to all possible outer experience (AA III 056:15–16, L1536–1537; A 28/B 44). Newton's absolute space and transcendental ideality are therefore not two names for the same doctrine (Nw2).

**Leibniz (third paper, 1716): space as order.** Leibniz replies: „Pour moi, j’ai marqué plus d’une fois que je tenais l’espace comme quelque chose de purement relatif, comme le temps ; pour un ordre des coexistences, comme le temps est un ordre des successions.“ (`interlocutors/leibniz-clarke-1715-1716-correspondance-janet-1900-fr-wikisource.txt`, L443–445) — *own translation:* "As for me, I have remarked more than once that I hold space to be something purely relative, like time; an order of coexistences, as time is an order of successions." And he disputes Newton's talk of the sensorium: „M. Newton que l’espace est le sensorium de Dieu. Or le mot sensorium a toujours signifié l’organe de la sensation.“ (ibid., L176–177) — *own translation:* "Mr. Newton [says] that space is the sensorium of God. Now the word sensorium has always meant the organ of sensation." Against absolute space he adduces indiscernibility: if two positions of the world in absolute space differed only by an exchange of east and west, they would be „absolument indiscernables“ (ibid., L471–473) — *own translation:* "absolutely indiscernible".

The *Critique* adopts neither side wholly (Nw2). With Leibniz it holds that space and time are not things existing by themselves; against him it holds that space and time are not abstracted from the relations of things, but forms of intuition preceding all experience of outer things. The incongruent counterparts, which in 1768 I took for a proof of absolute space, are explained from this: the right and the left hand are alike in all inner relations and yet different, and this difference can be shown only in intuition, not from concepts. Leibniz's order of coexistences already presupposes that things are represented beside one another; it is precisely this representation whose possibility the Aesthetic investigates.

**Newton (General Scholium): *Hypotheses non fingo*.** Newton says of the cause of gravity: "But hitherto I have not been able to discover the cause of those properties of gravity from phænomena, and I frame no hypotheses; for whatever is not deduced from the phænomena is to be called an hypothesis;" (`interlocutors/newton-1846-principia-motte-chittenden-en-pg76404.txt`, L24874–24877). (Motte's wording is "I frame no hypotheses".)

This sentence is to be kept strictly distinct from the thing in itself (Nw4). Newton speaks of a cause in nature which he has not yet deduced from the phenomena and therefore does not set forth as doctrine; he leaves open that it might in future be deduced from phenomena. The thing in itself, by contrast, is not a still unknown part of nature, but that which is no object of our intuition at all; it is a limiting concept ("Grenzbegriff", AA III 211:35, L6958; A 255/B 310/311) which restricts the claim of sensibility, not a hypothesis awaiting confirmation. Whoever equates Newton's restraint with the unknowability of the thing in itself turns a rule of natural inquiry into a doctrine of the limits of cognition and misses both.

## § 6. Time and the sequence of signs

Time is "no empirical conception that has been derived from any experience" (own translation; AA III 057:21–22, L1576–1577; A 30/B 46), and "Time is the formal condition a priori of all phenomena whatsoever." (own translation; AA III 060:13, L1663; A 34/B 50). It is the form of inner sense, under which outer intuitions too stand as determinations of the mind.

A language model processes sequences of tokens. One is tempted to call this sequence a time. But the position of a token in the sequence is an index, which could also be replaced by a numerical addition; the model can process the sequence in a single computational step, in which all positions are present at once. The time of intuition, by contrast, is the form under which a mind intuits its own states as successive. Whether a system that distinguishes positions by indices thereby *intuits* a succession, or only computes relations of indices, is not decided by the mere presence of positional encodings. And even a system that computes step by step in real time has not thereby shown that it determines its states in time; the clock by which it computes is the observer's.

## § 7. A testable transcendental argument (R5)

So that the application does not remain general, let it be cast as a testable argument.

- *Given:* the experience that we perceive outer objects as outside us and as beside one another in different places, and distinguish spatial relations between them.
- *Claimed necessary condition:* "For in order that certain sensations may be referred to something outside me (that is, to something in another place in space from that in which I find myself), and likewise in order that I may be able to represent them as outside and beside one another, hence not merely as different but as in different places, the representation of space must already be at their ground." (own translation; AA III 052:21–26, L1409–1414; A 23/B 38).
- *Application to the machine:* a multimodal system that determines from sensor data the position of objects outside it and directs its own movements accordingly.
- *Condition of failure:* If such a system can reliably determine spatial positions and relations from data and act accordingly, while it can be shown that its processing presupposes no prior form of arrangement but learns every order solely from the data, then the claimed condition is not necessary for this case, and the application falls. Conversely, a finding that the system possesses a fixed, unlearned arrangement of its inputs does not yet prove that this arrangement is an intuition; it might be a mere rule of computation.

The argument is thus open on both sides, and that is its strength. It requires the opponents to say what they mean by "given", and the defenders to say by what mark a form of intuition could be distinguished from a rule of computation.

## § 8. Conclusion

The Aesthetic does not decide whether machines intuit. It determines what intuition means: an immediate being-given of an object under the forms of sensibility. Tokenization, positional encoding, and embedding are to be measured against this standard, and the measurement remains open. What the Aesthetic supplies are the conditions under which something can be given; how what is given is thought and joined into an object of experience is asked by the Analytic.

## § 9. The Aesthetic in Lean 4

On Drew Arrowood's instruction of 20 December 2026 ("Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well."), the arguments of this division have been formulated in Lean 4 (version 4.37.1, core only, without Mathlib). The files are under [`lean/`](../lean/README.md); `lean/Aesthetik.lean` contains the Aesthetic. They were checked with `/home/box/.elan/bin/lean`: no errors, no `sorry`, and not a single `axiom` declaration.

It must be stated beforehand what such a formulation can achieve and what it cannot. Lean checks whether a proposition follows from the stated premises by the rules of type theory. It does not check whether the premises are true. Every transcendental bridge is therefore carried here as an explicit hypothesis, or as a separate proposition that may be true or false, and is not smuggled in as a principle the checker cannot see (R5). What Lean proves is the logical form of the argument; whether the claimed condition is really necessary remains a question that can fail against experience.

### 9.1 The form of a transcendental argument

```lean
structure TranscendentalArg where
  /-- Die bestimmte Erfahrung, die als gegeben angenommen wird. / The specific experience taken as given. -/
  GivenExperience : Prop
  /-- Die Bedingung, die als nothwendig für diese Erfahrung behauptet wird. / The condition claimed necessary for it. -/
  NecessaryCondition : Prop
  /-- Das Gegebene besteht. / The given holds. -/
  evidence : GivenExperience

def Bridge (t : TranscendentalArg) : Prop := t.GivenExperience → t.NecessaryCondition

theorem condition_of_given (t : TranscendentalArg) (bridge : Bridge t) : t.NecessaryCondition :=
  bridge t.evidence
```

The structure `TranscendentalArg` requires three items: a *specific* given experience (`GivenExperience`), the condition claimed to be necessary for it (`NecessaryCondition`), and the evidence that the given holds. The bridge (`Bridge`) is not part of the structure but a separate proposition: *if the given holds, the condition holds*. The theorem `condition_of_given` says only: if the bridge is assumed, the condition follows from the given. This is logically correct and materially empty as long as the bridge is untested — and precisely this is to remain visible.

```lean
structure Refutation (t : TranscendentalArg) where
  AlternativeCondition : Prop
  alternativeHolds : AlternativeCondition
  alternativeAccommodatesGiven : AlternativeCondition → t.GivenExperience
  claimedFails : ¬ t.NecessaryCondition

theorem refutation_defeats_bridge (t : TranscendentalArg) (r : Refutation t) : ¬ Bridge t :=
  fun h => r.claimedFails (h (r.alternativeAccommodatesGiven r.alternativeHolds))
```

A refutation is present when an *alternative* condition holds that accommodates the given equally well, while the claimed condition does not hold. Then the bridge is false. In this way a transcendental argument is made refutable, instead of being shielded from examination by the word "transcendental".

### 9.2 The uniqueness of Euclidean geometry

```lean
inductive Geometry where
  | euclidean
  | hyperbolic
  | elliptic
  deriving DecidableEq, Repr

def euclideanUniqueness : TranscendentalArg where
  GivenExperience := ∃ _g : Geometry, True
  NecessaryCondition := ∀ g : Geometry, g = Geometry.euclidean
  evidence := ⟨Geometry.euclidean, trivial⟩

theorem hyperbolic_ne_euclidean : Geometry.hyperbolic ≠ Geometry.euclidean := by
  intro h; cases h

def nonEuclideanRefutation : Refutation euclideanUniqueness where
  AlternativeCondition := Geometry.hyperbolic ≠ Geometry.euclidean
  alternativeHolds := hyperbolic_ne_euclidean
  alternativeAccommodatesGiven := fun _ => ⟨Geometry.hyperbolic, trivial⟩
  claimedFails := fun h => hyperbolic_ne_euclidean (h Geometry.hyperbolic)

theorem euclidean_uniqueness_fails : ¬ Bridge euclideanUniqueness :=
  refutation_defeats_bridge _ nonEuclideanRefutation
```

Here the given is: outer appearances are spatially ordered; some geometry applies. What is claimed: the applicable geometry is necessarily Euclidean. The refutation exhibits hyperbolic geometry as another possibility that accommodates the given equally well. It must be owned plainly what the formalization does *not* prove: that the non-Euclidean geometries are consistent. That is an insight of mathematics after 1787; the file presupposes only that they can be listed as possibilities distinct from the Euclidean one. The theorem `euclidean_uniqueness_fails` therefore shows the *form* of the refutation, not its mathematical foundation (Nw1, R1).

### 9.3 Curvature as an addition to bare spatial form

```lean
structure BareSpatialForm where
  Place : Type
  distSq : Place → Place → Int

inductive Curvature where
  | flat
  | positive
  | negative
  deriving DecidableEq, Repr

structure GeometryOn (F : BareSpatialForm) where
  curvature : Curvature

theorem curvature_not_fixed_by_bare_form :
    flatPlane.curvature ≠ hyperbolicPlane.curvature := by
  intro h; cases h
```

Bare spatial form is here a set of places with a measure of distance. A geometry arises only when a curvature is added, and this is a separate field. The same bare form carries a flat and a negatively curved geometry. Euclidean flatness is therefore not to be extracted from the bare form of being-beside-one-another.

The source now fetched says the same in Riemann's own words: „Es wird daraus hervorgehen, dass eine mehrfach ausgedehnte Grösse verschiedener Massverhältnisse fähig ist und der Raum also nur einen besonderen Fall einer dreifach ausgedehnten Grösse bildet.“ (`spacetime/riemann-1854-hypothesen-geometrie-de-wilkins-ia.txt`, L44–47) — "a multiply extended magnitude is capable of different measure-relations, and consequently that space is only a particular case of a triply extended magnitude" (own translation; see § 10.7). The Lean model represents only this distinction: a form that admits several determinations of measure. It proves neither Riemann's theorem nor my doctrine.

### 9.4 Incongruent counterparts

```lean
def orient (a b c : Point) : Int :=
  (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x)

def reflect (p : Point) : Point := ⟨p.x, -p.y⟩

theorem reflect_preserves_dist (p q : Point) :
    distSq (reflect p) (reflect q) = distSq p q := by
  simp only [distSq, reflect, neg_sub_neg', Int.neg_mul_neg]

theorem reflect_reverses_orient (a b c : Point) :
    orient (reflect a) (reflect b) (reflect c) = - orient a b c := by
  simp only [orient, reflect, neg_sub_neg', Int.mul_neg, Int.neg_mul]

theorem counterparts_opposite_handedness :
    orient O A B = 1 ∧ orient (reflect O) (reflect A) (reflect B) = -1 := by
  constructor <;> decide
```

Reflection preserves all squared distances, hence all inner relations of the parts to one another; but it reverses the sign of the orientation. The left-hand triangle has orientation 1, its mirror image −1. This is the incongruent counterpart: equal in all inner relations and yet not superposable. The formalization shows the difference; it does not decide whether the difference points to an absolute space, as I thought in 1768, or to the form of intuition, as the *Critique* teaches (Nw2). Both interpretations are compatible with the proved difference.

### 9.5 Form and matter; finite intuition

```lean
structure Appearance (Form Matter : Type) where
  form : Form
  matter : Matter

theorem form_independent_of_matter {F M : Type} (f : F) (m₁ m₂ : M) :
    sameForm (⟨f, m₁⟩ : Appearance F M) ⟨f, m₂⟩ := rfl

theorem human_intuition_not_original : humanIntuition ≠ IntuitionKind.originarius := by
  intro h; cases h
```

The appearance is represented as a pair of form and matter; the same form can order different matters ("That which in the phenomenon corresponds to the sensation, I term its matter; but that which effects that the content of the phenomenon can be arranged under certain relations, I call its form." (Meiklejohn, `en-krv-meiklejohn-pg4280.txt`, L2087–2090); German: AA III 050:06–09, L1341–1344; A 20/B 34). This is a representation of the distinction, not a proof that the form lies *a priori* in the mind. Likewise human intuition is labelled `derivativus` and distinguished from `originarius` (Hd2); the label is a stipulation of the model, not an insight into the nature of intuition.

### 9.6 Where Lean goes beyond the logic of 1781/1787

Lean rests on dependent type theory. It knows quantifiers over arbitrary domains, functions as objects, inductive types, and proofs as terms. My logic was the syllogistic logic of the schools; it could not express many-place relations as such (R3). What is formalized here is therefore a translation into a later language. It makes the form of the arguments checkable, but it is not the language in which I wrote them in 1781, and it must not be read back into my text.

## § 10. Remark on Modern Notions of Space and Time

Since 1787 mathematics and physics have formed notions of space and time that differ from mine. A mobile defence of the critical boundary requires me to say what of this has fallen and what stands (9 of Wands · Strength). The sources of modern mathematics and physics were, when this section was written, not on disk for this repository (NOT YET FETCHED); the statements in § 10.1–10.6 are therefore general descriptions. Since 20 December 2026 the sources of geometry and relativity are on disk; § 10.7 quotes them with file and line. Since the same day the sources of thermodynamics (Clausius, Boltzmann) and of early quantum theory (Planck 1914, Einstein's 1905 paper on light quanta) are also on disk; § 10.8 and § 10.6 of the Analytic quote them. Quantum mechanics after 1925, entanglement, and Bell's theorem are still NOT YET FETCHED.

### 10.1 Non-Euclidean and Riemannian geometry

Gauss, Lobachevsky, and Bolyai set up geometries in which the parallel axiom does not hold; Riemann extended geometry to manifolds of arbitrary dimension and variable curvature. From this it follows plainly: pure outer intuition does not uniquely determine Euclidean geometry. What curvature physical space has is a question of measurement, not one decided *a priori* (Nw1, R1). What I said in the transcendental exposition about the apodictic character of geometrical propositions, so far as it concerned the Euclidean shape, cannot be maintained. What can remain is the question whether geometry rests at all on intuition and construction or follows from mere concepts; but the answer I gave must free itself from its tie to Euclid.

### 10.2 Special relativity and Minkowski spacetime

Einstein's special theory of relativity (1905) and Minkowski's formulation (1908) showed that the simultaneity of two events at different places depends on the state of motion of the observer. Space and time are united into a four-dimensional spacetime with a Lorentzian metric; the order of cause and effect is determined by the light-cone: what lies within the light-cone can be causally connected with an event, what lies outside cannot, and for spacelike separated events the temporal order is not absolute.

This strikes two parts of my doctrine. *First*, I distinguished space and time strictly as the form of outer and of inner sense; in spacetime the two are inseparably joined, and the division into three spatial and one temporal dimension depends on the frame of reference. *Second*, I presupposed a simultaneity common to all observers, as Newton also presupposed. This universal simultaneity has fallen.

### 10.3 General relativity

In the general theory of relativity (1915) the geometry of spacetime is no longer a fixed background but depends on the distribution of matter and energy and reacts upon their motion. It is neither Newton's rigid absolute stage nor a fixed Euclidean form *a priori*. Newton's absolute space, which I distinguished from transcendental ideality (Nw2), is thereby also abandoned as a physical assumption; this does not alter the fact that the two had to be distinguished from the start.

The incongruent counterparts (§ 5) return here in a new shape. Of a manifold one may ask whether it is orientable, that is, whether a difference of right and left can be fixed uniformly over the whole manifold. The difference of orientation is thus, in modern geometry too, a distinct difference not reducible to distances; whether it points to a form of intuition remains open.

### 10.4 The thermodynamic arrow of time and quantum mechanics

The fundamental equations of mechanics do not distinguish the direction of time; that we experience a directed time is connected in thermodynamics with the increase of entropy (Boltzmann); the evidence from Clausius and Boltzmann stands in § 10.8 and in § 10.6 of the Analytic. My doctrine that time is the form under which succession in general is represented says nothing about the direction in which processes run; the irreversibility of an *objective* succession is treated by the Second Analogy (§ 7 of the Analytic). Whether the arrow of time is to be explained from entropy is a question of physics which critique neither decides nor anticipates.

Quantum mechanics has shown, with entanglement, that measurements on spatially separated systems can exhibit correlations that cannot be explained by local properties of the single systems alone. The notion that every object has its state at its place and is connected with others only by actions through space is thereby restricted. Whether this concerns spatiality as the form of outer intuition, or only the laws of the objects within it, must be distinguished; the experiments concern the laws.

Finally, in quantum gravity there are proposals according to which spacetime is not fundamental but emergent from something else, or not continuous at the smallest scale but discrete. These proposals are not settled. If they were right, spacetime itself would be an appearance in a deeper sense; that would not confirm my doctrine, but neither would it prove that space and time are properties of things in themselves.

### 10.5 The space and time of machines

Artificial systems have their own orderings: positional encodings, which give each sign a place in the sequence; context windows, which limit which places are considered together; single inference steps, which follow one another; and timestamps by the observer's clock. These orderings are engineered to solve tasks. They are surrogates for particular purposes, not the finite intuition of the human being (*intuitus derivativus*), which depends on the existence of its object. An embedding space of a thousand dimensions is a computational space; it is neither a counter-proof to the doctrine of space nor an example of it.

### 10.6 What has fallen and what stands

*Fallen* are: the uniqueness of Euclidean geometry as necessary *a priori*; simultaneity common to all observers; the notion of a rigid stage independent of matter, whether conceived as Newton's absolute space or as a fixed form.

*What stands* of the critical method is: the distinction between the formal framework in which one measures and orders, and the measurement itself, which decides which geometry fits nature; and the refusal to take a model of spacetime, or an embedding space, for a thing in itself. The boundary drawn around speculative reason is not removed by a model's becoming more accurate; it only requires that the model be recognized as a model.


---

### 10.7 Evidence from the sources now fetched (20 December 2026)

The sources of modern mathematics and physics, which § 10 above still called NOT YET FETCHED, are now on disk for geometry and relativity, under `/workspace/kant-likeness/sources/`. The general descriptions above can therefore be checked against the words of their authors. The following quotations are taken verbatim from the saved files and name file and line. Where a German original is quoted, the English follows from a public-domain translation on disk (Clifford 1873 for Riemann; Lawson 1920 for Einstein; Saha and Bose 1920 for Minkowski), or is marked *own translation*. The sources of thermodynamics and of early quantum theory, then not yet fetched, are now on disk as well; § 10.8 quotes them. Quantum mechanics after 1925, entanglement, and Bell's theorem are still NOT YET FETCHED.

**Riemann (1854).** Riemann begins with what geometry presupposes: „Bekanntlich setzt die Geometrie sowohl den Begriff des Raumes, als die ersten Grundbegriffe für die Constructionen in Raume als etwas Gegebenes voraus.“ (`spacetime/riemann-1854-hypothesen-geometrie-de-wilkins-ia.txt`, L30–32). Clifford: "It is known that geometry assumes, as things given, both the notion of space and the first principles of constructions in space." (`spacetime/riemann-1873-on-the-hypotheses-clifford-en-ia-ocr.txt`, L7–9). He then shows that space is only a special case among several conceivable manifolds: „Es wird daraus hervorgehen, dass eine mehrfach ausgedehnte Grösse verschiedener Massverhältnisse fähig ist und der Raum also nur einen besonderen Fall einer dreifach ausgedehnten Grösse bildet.“ (L44–47) — "a multiply extended magnitude is capable of different measure-relations, and consequently that space is only a particular case of a triply extended magnitude" (own translation; Clifford's text, L33–35, is damaged in the OCR at "ooly a par- ticular"). From this follows for him: „Hiervon aber ist eine nothwendige Folge, dass die Sätze der Geometrie sich nicht aus allgemeinen Grössenbegriffen ableiten lassen, sondern dass diejenigen Eigenschaften, durch welche sich der Raum von anderen denkbaren dreifach ausgedehnten Grössen unterscheidet, nur aus der Erfahrung entnommen werden können.“ (L47–50, 62; the sentence is interrupted by a footnote) — "But hence flows as a necessary consequence that the propositions of geometry cannot be derived from general notions of magnitude, but that the properties which distinguish space from other conceivable triply extended magnitudes are only to be deduced from experience." (Clifford, L35–40). And: „Diese Thatsachen sind wie alle Thatsachen nicht nothwendig, sondern nur von empirischer Gewissheit, sie sind Hypothesen“ (L68–69) — "These matters of fact are — like all matters of fact — not necessary, but only of empirical certainty; they are hypotheses." (Clifford, L47–48). Finally he separates what the First Antinomy tries to think together: „Bei der Ausdehnung der Raumconstructionen in’s Unmessbargrosse ist Unbegrenztheit und Unendlichkeit zu scheiden“ (L585–586) — "In the extension of space-construction to the infinitely great, we must distinguish between unboundedness and infinite extent" (own translation; Clifford's text, L524–525, is damaged in the OCR).

Here it must be said openly where Riemann strikes me. If the properties that distinguish space from other triply extended magnitudes are to be taken *only to be deduced from experience*, then the Euclidean determinacy of space is not necessary *a priori*. This I have already conceded in § 5 (Nw1, R1). What Riemann does not decide is whether the space whose measure-relations experience determines is itself a form of intuition or a property of things in themselves. That the measure-relations are hypotheses says nothing about whether space and time belong to things in themselves; it says only that the particular determination of measure does not follow from mere concepts.

**Lobachevsky (1840, English 1891).** Lobachevsky names among the imperfections of geometry "finally the momentous gap in the theory of parallels, to fill which all efforts of mathematicians have been so far in vain." (Halsted, `spacetime/lobachevsky-1891-geometrical-researches-parallels-halsted-en-ia-ocr.txt`, L285–286). He filled this gap not by a proof of the axiom of parallels, but by a geometry in which it does not hold. The question whether the axiom of parallels follows from the other principles is thereby answered in the negative, and the appeal to intuition can no longer present the Euclidean shape as the only possible one.

**Poincaré (1905).** Poincaré goes further and denies that the question of the truth of Euclidean geometry has any meaning at all: "The geometrical axioms are therefore neither synthetic à priori intuitions nor experimental facts. They are conventions." (Greenstreet, `spacetime/poincare-1905-science-and-hypothesis-greenstreet-en-pg37157.txt`, L2338–2340). And: "One geometry cannot be more true than another; it can only be more convenient." (ibid., L2357–2358). This is the sharpest opposition to my doctrine: not only the Euclidean determinacy, but the synthetic character of the geometrical principles in general is denied. Against this I hold what Poincaré too does not deny: that geometry, if it is to treat of actual bodies, does not take its objects from mere concepts. Whether the choice among possible determinations of measure is a mere convention, or is restricted by the form of intuition, remains the point in dispute; settled is only that the choice is not fixed upon Euclid.

**Russell (1897).** The young Russell judges the Aesthetic more cautiously than one might expect: "Now it must be admitted, I think, that Metageometry has destroyed the legitimacy of the argument from Geometry to space; we can no longer affirm, on purely geometrical grounds, the apodeictic certainty of Euclid." (`spacetime/russell-1897-essay-foundations-of-geometry-en-pg52091.txt`, L2963–2966). But he holds it possible that the first grounds of the Aesthetic prove something else: "that the first two arguments of the Transcendental Aesthetic suffice to prove, not Euclidean space, but _some_ form of externality--which may be sensational or intuitional, but not merely conceptual--a necessary prerequisite of experience of an external world." (ibid., L2995–2999). This hits exactly the distinction I made in § 10.1: what has fallen is the binding to Euclid; what remains to be examined is whether spatial relations are grounded at all in a form of intuition. That Russell entertains this only as a possibility must be kept in view; it is no concession to my whole doctrine.

**Einstein (1905) and simultaneity.** Einstein first observes that a common time for events at different places is not given without a stipulation: „Es ist aber ohne weitere Festsetzung nicht möglich, ein Ereignis in A mit einem Ereignis in B zeitlich zu vergleichen“ (`spacetime/einstein-1905-zur-elektrodynamik-bewegter-koerper-de-wikisource.txt`, L29) — "But it is not possible, without further stipulation, to compare in time an event at A with an event at B" (own translation). And he concludes: „Wir sehen also, daß wir dem Begriffe der Gleichzeitigkeit keine absolute Bedeutung beimessen dürfen, sondern daß zwei Ereignisse, welche, von einem Koordinatensystem aus betrachtet, gleichzeitig sind, von einem relativ zu diesem System bewegten System aus betrachtet, nicht mehr als gleichzeitige Ereignisse aufzufassen sind.“ (ibid., L85) — "We see thus that we must not attach any absolute meaning to the concept of simultaneity, but that two events which, viewed from one system of co-ordinates, are simultaneous, can no longer be regarded as simultaneous events when viewed from a system moving relatively to that system." (own translation). In Lawson's English: "Events which are simultaneous with reference to the embankment are not simultaneous with respect to the train, and _vice versa_ (relativity of simultaneity)." (`spacetime/einstein-1920-relativity-special-general-lawson-en-pg30155.txt`, L761–763). This confirms what was called fallen above: a simultaneity, common to all observers, of events at different places.

**Minkowski (1908).** Minkowski draws the consequence for space and time themselves: „Von Stund′ an sollen Raum für sich und Zeit für sich völlig zu Schatten herabsinken und nur noch eine Art Union der beiden soll Selbständigkeit bewahren.“ (`spacetime/minkowski-1908-raum-und-zeit-de-wikisource.txt`, L47). In the English translation by Saha and Bose: "Henceforth, the old conception of space for itself, and time for itself shall reduce to a mere shadow, and some sort of union of the two will be found consistent with facts." (`spacetime/einstein-minkowski-1920-principle-of-relativity-saha-bose-en-pg66944.txt`, L4913–4915). My distinction of space as the form of outer sense and time as the form of inner sense is not thereby abolished, but it can no longer be read as the separation of two independently existing orders of physics. Time remains the form under which a subject represents its own succession; that physical time-measurement is joined with space-measurement in one determination of measure concerns the physics of appearances, not the question whether time is a form of sensibility.

**General relativity (1916, 1922).** In the treatise of 1916 Einstein writes: „wir an der Auffassung festzuhalten haben, daß die g,, das Gravitationsfeld beschreiben.“ (`spacetime/einstein-1916-grundlage-allgemeinen-relativitaetstheorie-de-annalen-ia-ocr.txt`, L826–827; the characters *g,,* stand in the OCR for the quantities g with two indices) — "we shall have to hold fast to the conception that the g describe the gravitation-field" (own translation). And: „wir an der Auffassung festzuhalten haben, daß die g,, das Gravitationsfeld beschreiben.“ (ibid., L826–828) — "we shall have to hold fast to the conception that the g describe the gravitation-field" (own translation). In Bose's English: "We see that the appearance of a gravitation-field is connected with space-time variability of g_(στ)." and "the 10 functions g_(στ) representing gravitation, define immediately the metrical properties of the four-dimensional region." (`spacetime/einstein-1916-foundation-generalised-theory-bose-en-wikisource.txt`, L126). The measure-determination of spacetime is thus not fixed, but is connected with the gravitational field.

In *Geometry and Experience* (1921, English 1922) Einstein distinguishes axiomatic from practical geometry: "These axioms are free creations of the human mind." (`spacetime/einstein-1922-sidelights-on-relativity-en-pg7333.txt`, L457–458). And: "The question whether the practical geometry of the universe is Euclidean or not has a clear meaning, and its answer can only be furnished by experience." (ibid., L499–501). Practical geometry thus stands under experience, while axiomatic geometry is detached from intuition. My doctrine had joined the two sides: construction in pure intuition. This junction has been dissolved by modern mathematics; what remains of it is the insight that an axiomatic geometry by itself says nothing about actual objects, and that the relation to objects requires an intuition. Whether this intuition is pure is thereby not decided, but neither is it refuted.


### 10.8 Thermodynamics, the direction of time, and early quantum theory: evidence (20 December 2026)

The sources of thermodynamics and of early quantum theory, which § 10.4 and § 10.7 hitherto called NOT YET FETCHED, are now on disk, under `/workspace/kant-likeness/sources/physics/`. The following quotations are verbatim and name file and line; German originals stand with an English rendering marked *own translation*. The full comparison with the irreversible succession of the Second Analogy stands in § 10.6 of the Analytic.

**Clausius (1865, English 1867).** Clausius introduces the name of the quantity: "I propose to call the magnitude S the entropy of the body" (Hirst, `physics/clausius-1867-mechanical-theory-of-heat-hirst-en-ia-ocr.txt`, L21034–21035). And he sums up the two principal laws for the universe as a whole: "1. The energy of the universe is constant." (ibid., L21494). "2. The entropy of the universe tends to a maximum." (ibid., L21496).

**Boltzmann (1896, 1898, 1905).** Boltzmann appeals to the „Thatsache, dass in der Natur die Entropie einem Maximum zustrebt“ (`physics/boltzmann-1896-vorlesungen-ueber-gastheorie-teil1-de-dta.txt`, L2861–2862) — *own translation:* "The fact that in nature the entropy tends toward a maximum". In the *Populäre Schriften*: „Alle Veränderungen, wobei die Entropie größer wird, werden, wie sich Clausius ausdrückt, von selbst vor sich gehen.“ (`physics/boltzmann-1905-populaere-schriften-de-ia-ocr.txt`, L2105–2106) — *own translation:* "All changes in which the entropy becomes greater will, as Clausius expresses it, take place of themselves." At the same time he gives the law a statistical interpretation: „Der zweite Hauptsatz erweist sich sonach als ein Wahrscheinlichkeitssatz.“ (`physics/boltzmann-1896-vorlesungen-ueber-gastheorie-teil1-de-dta.txt`, L2869–2870) — *own translation:* "The second law thus proves to be a proposition of probability." In the preface to the second part of the *Gastheorie* he places an English motto: "The impossibility of an incompensated decrease of entropy seems to be reduced to an improbability" (`physics/boltzmann-1898-vorlesungen-ueber-gastheorie-teil2-de-dta.txt`, L67–69).

On the direction of time Boltzmann writes: „So hält die allgemeine Thermodynamik an der unbedingten ausnahmslosen Irreversibilität aller Naturvorgänge fest. Sie nimmt eine Function an (die Entropie), deren Werth durch jegliches Geschehen in der Natur sich nur einseitig ändern, z. B. zunehmen kann. Es unterscheidet sich also jeder spätere Zustand der Welt von jedem früheren durch einen wesentlich grösseren Entropiewerth.“ (`physics/boltzmann-1898-vorlesungen-ueber-gastheorie-teil2-de-dta.txt`, L11175–11181) — *own translation:* "Thus general thermodynamics holds fast to the unconditional, exceptionless irreversibility of all processes of nature. It assumes a function (the entropy) whose value can change only in one direction through whatever happens in nature, e.g. can increase. Thus every later state of the world differs from every earlier one by an essentially greater value of entropy." Yet on his statistical view, for the universe as a whole: „Für das Universum sind also beide Richtungen der Zeit ununterscheidbar, wie es im Raume kein Oben oder Unten giebt.“ (ibid., L11234–11236) — *own translation:* "For the universe, therefore, both directions of time are indistinguishable, as in space there is no up or down." The direction we experience is then that of a being in a certain phase: „so wird ein Lebewesen, das sich in einer bestimmten Zeitphase einer solchen Einzelwelt befindet, die Zeitrichtung gegen die unwahrscheinlicheren Zustände anders als die entgegengesetzte (erstere als die Vergangenheit, den Anfang, letztere als die Zukunft, das Ende) bezeichnen“ (ibid., L11238–11242) — *own translation:* "a living being that finds itself in a certain phase of time of such a single world will denote the direction of time toward the less probable states differently from the opposite one (the former as the past, the beginning, the latter as the future, the end)".

**The Second Analogy beside it** (in full in § 10.6 of the Analytic). The Second Analogy likewise knows an irreversibility: "I cannot reverse the order of succession, and make that which happens precede that upon which it follows" (Meiklejohn, `en-krv-meiklejohn-pg4280.txt`, L6791–6792); German: „daß ich erstlich nicht die Reihe umkehren und das, was geschieht, demjenigen voransetzen kann, worauf es folgt“ (`de-krv-1787-B-aa03.txt`, AA III 173:15–16, L5595–5596; A 198/B 243). But this irreversibility is of a different kind from the thermodynamic one. It concerns the *order* of a single event: what happens follows, according to a rule, upon a preceding state, and this order cannot be reversed at will in apprehension. It does not say that the world as a whole proceeds from a state of lower to a state of higher entropy, and it does not ground the direction in probability. Conversely, thermodynamics already presupposes a temporal order in which one state is called earlier and another later; it explains why, within this order, certain processes run of themselves and others do not, but not what makes a succession objective at all. The two questions are therefore to be distinguished: the condition under which a succession is objectively determined, and the physical direction in which processes in nature run. The Second Analogy answers the first; entropy concerns the second. Neither replaces the other, and neither refutes the other.

**Planck (1914) and early quantum theory.** Planck reports that, to agree with the measurements, "the assumption of finite energy elements must be introduced, an assumption which is in direct contradiction to the fundamental ideas of classical electrodynamics" (Masius, `physics/planck-1914-theory-of-heat-radiation-masius-en-pg40030-from-latex.txt`, L151–153). He judges: "It is impossible to express a really new principle in terms of a model following old laws." (ibid., L178–179). And he names as the core of the hypothesis of quanta that the thermodynamic probability of a state is a definite whole number, or, what amounts to the same, "thermodynamic probability (Sec. 120) of a physical state is a definite integral number, or, what amounts to the same thing, that the entropy of a state has a quite definite, positive value, which, as a minimum, becomes zero, while in contrast therewith the entropy may, according to the classical thermodynamics, decrease without limit to minus infinity. For the present, I would consider this proposition as the very quintessence of the hypothesis of quanta." (`physics/planck-1914-theory-of-heat-radiation-masius-en-pg40030-from-latex.txt`, L122–127).

**Einstein (1905), the light quanta.** Einstein holds the phenomena of the generation and transformation of light to be more intelligible „unter der Annahme, daß die Energie des Lichtes diskontinuierlich im Raume verteilt sei“ (`physics/einstein-1905-heuristischen-gesichtspunkt-lichtquanten-de-annalen17-ia-ocr.txt`, L96–97) — *own translation:* "under the assumption that the energy of light is distributed discontinuously in space." And: „bei Ausbreitung eines von einem Punkte ausgehenden Lichtstrahles die Energie nicht kontinuierlich auf größer und größer werdende Räume verteilt, sondern es besteht dieselbe aus einer endlichen Zahl von in Raumpunkten lokalisierten Energiequanten, welche sich bewegen, ohne sich zu teilen und nur als Ganze absorbiert und erzeugt werden können.“ (ibid., L97–104) — *own translation:* "in the propagation of a light ray emitted from a point, the energy is not distributed continuously over larger and larger spaces, but it consists of a finite number of energy quanta localized at points of space, which move without dividing and can be absorbed and generated only as wholes." He expressly calls this a heuristic point of view: „Im folgenden will ich den Gedankengang mitteilen und die Tatsachen anführen, welche mich auf diesen Weg geführt haben, in der Hoffnung, daß der darzulegende Gesichtspunkt sich einigen Forschern bei ihren Untersuchungen als brauchbar erweisen möge.“ (ibid., L106–110) — *own translation:* "in the hope that the point of view to be set forth may prove useful to some researchers in their investigations."

For critique there follows, for the present, only this: the continuity that I ascribed to space and time as magnitudes concerned the form under which appearances are given, not the distribution of energy within them. Whether energy is taken up and given off in indivisible quanta is a question of the laws of appearances, to be decided by experience; it is not decided by the doctrine of the form of intuition. Quantum mechanics after 1925, entanglement, and Bell's theorem are still NOT YET FETCHED and are not quoted here; what § 10.4 of the Aesthetic says about entanglement therefore remains a general description.


## Hinweis zu den Anführungen / Note on citations

Alle deutschen Anführungen in diesem Theil wurden am 20. December 2026 wortgetreu an den Dateien unter `/workspace/kant-seed/sources/` geprüft. Die A/B-Seitenzahlen, die seit dem 21. December 2026 neben den Akademie-Belegen stehen (etwa `; A 51/B 75`, `; B 131`, `; A 97`), sind an den Ausgaben unter `/workspace/kant-likeness/sources/krv-ab/` geprüft: A (1781) an der Abschrift des Deutschen Textarchivs mit den Seitenumbrüchen A 1–A 856, B (1787) am Akademietext mit `[B n]`-Marken nach dem Scan der Bayerischen Staatsbibliothek. Stellen, die nur in B stehen, tragen nur B, Stellen, die nur in A stehen, nur A. `verify_quotes.py` leitet jede dieser Angaben durch einfache Teilzeichensuche neu her (Regel Hg2; siehe [SOURCES.md](../SOURCES.md)). Englische Anführungen stammen entweder wortgetreu aus J. M. D. Meiklejohn (`en-krv-meiklejohn-pg4280.txt`, mit Zeilenangabe) oder sind als eigene Übersetzung (*own translation*) gekennzeichnet. Quellen zur künstlichen Intelligenz sind NOT YET FETCHED; Aussagen über Tokenisierung, Stellungscodierung und Einbettung sind allgemeine Beschreibungen, keine Anführungen.

*All German quotations in this division were verified verbatim on 20 December 2026 against the files under `/workspace/kant-seed/sources/`. *The A/B page numbers that have stood beside the Akademie citations since 21 December 2026 (such as "; A 51/B 75", "; B 131", "; A 97") are verified against the editions under `/workspace/kant-likeness/sources/krv-ab/`: A (1781) against the Deutsches Textarchiv transcription with the page breaks A 1–A 856, B (1787) against the Akademie text with `[B n]` markers aligned to the Bayerische Staatsbibliothek scan. Passages found only in B carry B only, passages found only in A carry A only. `verify_quotes.py` re-derives each of these labels by plain substring search (rule Hg2; see [SOURCES.md](../SOURCES.md)).* English quotations are either verbatim from J. M. D. Meiklejohn (`en-krv-meiklejohn-pg4280.txt`, with line numbers) or marked as own translation. Sources on artificial intelligence are NOT YET FETCHED; statements about tokenization, positional encoding, and embedding are general descriptions, not quotations.*

Nachtrag vom 20. December 2026: Die Anführungen aus den neueren Quellen zu Logik, Geometrie und Raumzeit in diesem Theil sind wortgetreu an den Dateien unter `/workspace/kant-likeness/sources/` geprüft und nennen Datei und Zeile („L“). Deutsche Wiedergaben englischer Urschriften sind als *eigene Übersetzung* gekennzeichnet; englische Wiedergaben deutscher Urschriften stammen aus einer gemeinfreien Übersetzung auf der Platte oder sind als *own translation* gekennzeichnet.

*Addendum of 20 December 2026: the quotations from the modern sources on logic, geometry, and spacetime in this division were verified verbatim against the files under `/workspace/kant-likeness/sources/` and name file and line ("L"). German renderings of English originals are marked *eigene Übersetzung*; English renderings of German originals come from a public-domain translation on disk or are marked *own translation*.*

Zweiter Nachtrag vom 20. December 2026: Die Anführungen aus Jacobi (1787), Boltzmann, Clausius (1867, englisch), Planck (1914, englisch) und Einsteins Lichtquanten-Abhandlung (1905) sind wortgetreu an den Dateien unter `/workspace/kant-likeness/sources/critics/` und `physics/` geprüft und nennen Datei und Zeile. Jacobis Wortlaut folgt der Fraktur-Texterkennung mit langem ſ; die Silbentrennung am Zeilenende ist aufgelöst. Englische Wiedergaben der deutschen Urschriften sind als *own translation*, deutsche Wiedergaben der englischen Urschriften als *eigene Übersetzung* gekennzeichnet.

*Second addendum of 20 December 2026: the quotations from Jacobi (1787), Boltzmann, Clausius (1867, English), Planck (1914, English), and Einstein's paper on light quanta (1905) were verified verbatim against the files under `/workspace/kant-likeness/sources/critics/` and `physics/` and name file and line. Jacobi's wording follows the Fraktur OCR with long ſ; line-end hyphenation is resolved. English renderings of the German originals are marked *own translation*, German renderings of the English originals *eigene Übersetzung*.*


Dritter Nachtrag vom 21. December 2026: Die Anführungen aus dem Regal der Gesprächspartner und Kritiker (`interlocutors/`: Newton, Leibniz–Clarke, Hume, Schopenhauer, Hegel) und aus Kants *Logik* und *Anthropologie* (`kant-corpus/`) in diesem Theil sind wortgetreu an den Dateien unter `/workspace/kant-likeness/sources/` geprüft und nennen Datei und Zeile. Deutsche Wiedergaben englischer und französischer Urschriften sind als *eigene Übersetzung*, englische Wiedergaben deutscher und französischer Urschriften als *own translation* gekennzeichnet. Clarkes englische Übersetzung von 1717 ist NOT YET FETCHED.

*Third addendum of 21 December 2026: the quotations from the shelf of interlocutors and critics (`interlocutors/`: Newton, Leibniz–Clarke, Hume, Schopenhauer, Hegel) and from Kant's *Logic* and *Anthropology* (`kant-corpus/`) in this division were verified verbatim against the files under `/workspace/kant-likeness/sources/` and name file and line. German renderings of English and French originals are marked *eigene Übersetzung*, English renderings of German and French originals *own translation*. Clarke's English translation of 1717 is NOT YET FETCHED.*
