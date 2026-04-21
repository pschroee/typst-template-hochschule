#import "template.typ": template, flex-caption, equation-caption
#import "@preview/glossarium:0.5.9": gls, glspl, Gls, Glspl

//---------------------------------------
// Allgemeine Einstellungen
//---------------------------------------
#let config = (
  title: "Titel",
  subtitle: "Subtitel",
  lang: "de",
  thesis-type: "Hausarbeit", // kann auch Projektarbeit sein
  module: "Software Quality Management", // leer lassen ("") um den "Im Modul"-Block auf der Titelseite auszublenden
  authors: (
    // Optionale Felder pro Author (alles optional, Default: leere Unterschriftszeile):
    //   signature: "abbildungen/unterschrift.png"            -> Pfad zu Unterschrift-PNG
    //   signature-location: "Haren"                           -> Ort der Unterschrift
    //   signature-date: datetime(year: 2026, month: 1, day: 1) -> abweichendes Datum (sonst submission-date)
    (name: "Max Mustermann", matrikelnr: 123456, signature: "unterschriften/max mustermann.png", signature-location: "Osnabrück"),
    (name: "Max Mustermann", matrikelnr: 123456, signature: "unterschriften/max mustermann.png", signature-location: "Berlin", signature-date: datetime(year: 2026, month: 4, day: 15)),
    (name: "Max Mustermann", matrikelnr: 123456, signature: "unterschriften/max mustermann.png", signature-location: "Hamburg"),
    (name: "Max Mustermann", matrikelnr: 123456, signature: "unterschriften/max mustermann.png", signature-location: "München"),
    (name: "Max Mustermann", matrikelnr: 123456, signature: "unterschriften/max mustermann.png", signature-location: "Köln"),
    (name: "Max Mustermann", matrikelnr: 123456, signature: "unterschriften/max mustermann.png", signature-location: "Bremen"),
  ),
  submission-date: datetime.today(), //datetime(year: 2000, month: 1, day: 1)
  professor: "Prof. Dr. Max Mustermann",
  show-lists: (
    figures: true, // Diese Sachen können jeweils ausgeschaltet werden
    tables: true,
    codes: true,
    formulas: true,
  ),
  style: (
    page: "a4",
    margin: 2.5cm,
    cite: "alphanumeric",
    bib: "ieee",
    text-size: 11pt,
    line-spacing: 1em,
    par-spacing: 1.6em,
  )
)

//---------------------------------------
// Zusammenfassung
//---------------------------------------
#let abstract = [
  #lorem(100)

  #lorem(80)

  Hier kann auch weiterer wichtiger Text stehen
]

//---------------------------------------
// Abkürzungen
// https://typst.app/universe/package/glossarium
//---------------------------------------
#let abbreveations = (
  (
    key: "abb:bpmn",
    short: "BPMN",
    long: "Business Process Model and Notation",
  ),
  (
    key: "abb:it",
    short: "IT",
    long: "Informationstechnik",
  ),
  (
    key: "abb:eg",
    short: "e.g.",
    long: "for example"
  )
)
//#let abbreveations = () // um das Abkürzungsverzeichnis zu entfernen

//---------------------------------------
// Glossar
// https://typst.app/universe/package/glossarium
//---------------------------------------
#let glossary = (
  (
    key: "gls:leuven",
    short: "KU Leuven",
    long: "Katholieke Universiteit Leuven",
    description: "A university in Belgium.",
  ),
)
//#let glossary = () // um das Glossar zu entfernen

//---------------------------------------
// Anhang
//---------------------------------------
#let appendix = [
  = Beispielanhang

  #image("abbildungen/logo.png", width: 50%)

  == Unteranhang <app:unteranhang1> // hierauf kann dann wieder verwiesen werden

  #lorem(200)

  == Unteranhang

  #lorem(10)

  = Bubble Sort <app:bubble_sort>

  ```js
const bubbleSort = (arr) => {
  let swapped;

  do {
    swapped = false;
    for (let i = 0; i < arr.length - 1; i++) {
      if (arr[i] > arr[i + 1]) {
        [myArray[i], myArray[i + 1]] = [myArray[i + 1], myArray[i]];
        swapped = true;
      }
    }
  } while (swapped);

  return arr;
};

let myArray = [12, 10, 3, 7, 4];
console.log(bubbleSort(myArray)); // returns [3, 4, 7, 10, 12]

  ```
]

#let main(
  doc
) = [
  #show: template.with(
    ..config,
    abstract: abstract,
    appendix: appendix,
    glossary: glossary,
    abbreveations: abbreveations,
  )
  #if doc != [] [
    #doc
  ]
]


//---------------------------------------
// Hauptteil
//---------------------------------------
#show: main

= Einleitung

#lorem(200)

#lorem(150)

#lorem(250)

#lorem(50)

#lorem(30)

= Zitierbeispiele test

== Einfaches indirektes Zitat

Das ist ein indirektes Zitat @meyer2015.

== Direktes Zitat

"Das ist ein direktes Zitat" @meyer2015.

== Zitat mit Seitenzahl

Das steht bereits in der Literatur @meyer2015[S. 42].

Weitere Varianten:
- @meyer2015[S. 10–12]
- @meyer2015[S. 15]
- @meyer2015[Kap. 3]

== Zitat mit Präfix (z. B. vgl.)

Dies wurde bereits untersucht (vgl. @meyer2015).
Mit Seitenangabe: (vgl. @meyer2015[S. 55])

== Mehrere Quellen auf einmal

Mehrere Autoren kommen zu ähnlichen Ergebnissen @meyer2015; @schmidt2020.

Mit Seitenangaben:
(@meyer2015[S. 22]; @schmidt2020[S. 101])

== Zitat eingebettet im Satz

Wie bereits #cite(<meyer2015>, form: "prose") zeigt, ist das Thema komplex.

== Nur Autor / nur Jahr

Nur Autor:
#cite(<meyer2015>, form: "author") zeigt, dass das Thema wichtig ist.

Nur Jahr:
Die Untersuchung wurde bereits #cite(<meyer2015>, form: "year") durchgeführt.

== Zitat in Klammern

… wie mehrfach gezeigt wurde (@meyer2015).

Mit Seitenzahl:
(@meyer2015[S. 88])

== Vollzitat im Text

Ein Vollzitat im Text:
#cite(<meyer2015>, form: "full")

= Abbildungen

In diesem Kapitel werden verschiedene Möglichkeiten gezeigt,
wie Abbildungen in Typst gesetzt werden können.

== Einfache Abbildung

#figure(
  image("abbildungen/logo.png", width: 60%),
  caption: [Einfaches Logo-Beispiel],
)<fig:logo-einfach>

== Verweis im Text

Im Text kannst du auf Abbildungen verweisen, zum Beispiel:
Siehe @fig:logo-einfach.

== Abbildung mit Quelle

Eine Abbildung, die aus einem Buch stammt:

#figure(
  image("abbildungen/logo.png", width: 50%),
  caption: flex-caption(
    text: [Testabbildung],
    extra: [Quelle: @meyer2015[S. 42]],
  ),
)<fig:logo-quelle>

== Abbildung "In Anlehnung an …"

Für Abbildungen, die du selbst erstellt, aber an eine Quelle angelehnt hast:

#figure(
  image("abbildungen/logo.png", width: 50%),
  caption: flex-caption(
    text: [Beispieldarstellung],
    extra: [_In Anlehnung an_ @meyer2015[S. 88]],
  ),
)<fig:logo-anlehnung>

= Tabellen

In diesem Kapitel werden verschiedene Möglichkeiten gezeigt,
wie Tabellen in Typst gesetzt werden können.

== Einfache Tabelle

#figure(
  table(
    columns: 3,
    [Spalte 1], [Spalte 2], [Spalte 3],
    [A], [B], [C],
    [D], [E], [F],
  ),
  caption: [Einfache Beispiel-Tabelle],
)<tab:einfach>

== Verweis im Text

Im Text kannst du auf Tabellen verweisen, zum Beispiel:
Siehe @tab:einfach.

== Tabelle mit Quelle

Eine Tabelle, die aus einem Buch stammt:

#figure(
  table(
    columns: 3,
    [Spalte 1], [Spalte 2], [Spalte 3],
    [A], [B], [C],
    [D], [E], [F],
  ),
  caption: flex-caption(
    text: [Tabelle aus Beispielquelle],
    extra: [Quelle: @meyer2015[S. 42]],
  ),
)<tab:quelle>

= Quellcode

In diesem Kapitel werden verschiedene Möglichkeiten gezeigt,
wie Quellcode in Typst gesetzt werden kann.

== Einfacher Quellcode

#figure(
  ```rust
fn main() {
    println!("Hello, world!");
}
  ```,
  caption: [Einfaches Rust-Beispiel],
)<code:einfach>

== Verweis im Text

Im Text kannst du auf Quellcode verweisen, zum Beispiel:
Siehe @code:einfach.

== Quellcode mit Quelle

#figure(
  ```rust
fn main() {
    println!("Hello, world!");
}
  ```,
  caption: flex-caption(
    text: [Beispielcode aus einer Quelle],
    extra: [Quelle: @meyer2015[S. 42]],
  ),
)<code:quelle>


= Formeln

In diesem Kapitel werden verschiedene Möglichkeiten gezeigt,
wie Formeln in Typst gesetzt und referenziert werden können.

== Einfache Formel

Die folgende Formel zeigt die bekannte Quadratische Lösung:

#figure(
  $ a x^2 + b x + c = 0 $,
  caption: equation-caption([Quadratische Lösung]),
  kind: "formula",
)<formula:quadratisch>

== Verweis im Text

Im Text kannst du Formeln referenzieren, z. B. siehe @formula:quadratisch.

== Weitere Formel

#figure(
  $ E = m c^2 $,
  caption: equation-caption([Einstein’s Masse-Energie-Äquivalenz]),
  kind: "formula",
)<formula:emc2>

== Formel im Text ohne im Verzeichnis

Hier sehen sie eine der Maxwell-Gleichungen #math.equation($ nabla dot vec(E) = frac(rho, epsilon_0) $), ohne das hier eine neue Formle mit Nummerierung aufgemacht wird!

= Sonstiges

== Verweis auf Anhang

Das ist ein wichtiger Text, siehe @app:unteranhang1 und Bubble Sort (siehe @app:bubble_sort).

== Abkürzungen

Verwende hier die Abkürzung für #gls("abb:bpmn") oder auch den Plural #glspl("abb:bpmn"). Oder auch die lange Form #gls("abb:bpmn", long: true).

So kannst du auch eine Abkürzung benutzen wie am Satzanfang: #Gls("abb:eg").
Und hier wieder: #Gls("abb:eg"), das ist jetzt aber die wirkliche Kurzform.

Man kann auch hier einfach was ganz anderes anzeigen: #gls("abb:eg", display: "zum Beispiel")

== Glossare

So verwendest du Einträge für das Glossar, #gls("gls:leuven") und hier wird es nochmal verwendet: #gls("gls:leuven")

== Ungeordnete Liste

So kann man eine ungeordnete Liste erstellen

- Erstes Element
  - Unterlement
  - Unterlement
- Zweites Element
- Drittes Element

== Geordnete Liste

So dann die geordnete Liste:

+ Element 1
+ Element 2
+ Element 3

== Weitere Textformatierungen

So kannst du etwas *fett* schreiben.

Und so kannst du etwas _italisieren_.

=== Unterunterüberschrigt

#lorem(30)

#lorem(30)

=== Unterunterüberschrigt

#lorem(100)
