#import "@preview/glossarium:0.5.9": make-glossary, register-glossary, print-glossary, gls, glspl, Gls, Glspl
#import "@preview/pintorita:0.1.4"
#import "@preview/zebraw:0.6.1": *

#let in-outline = state("in-outline", false)
#let flex-caption(text: [], extra: [], short: none) = context {
  if in-outline.get() {
    if short != none { short } else { text }
  } else [
    #text
    #if extra != [] [
      #linebreak()
      #extra
    ]
  ]
}
#let equation-caption(short) = context if in-outline.get() { short } else { none }

#let template(
  title: "Titel der Arbeit",
  subtitle: "",
  lang: "de",
  faculty: "Fakultät für Ingenieurwissenschaften und Informatik",
  university: "Hochschule Osnabrück",
  study-program: "Master Informatik - Verteilte und Mobile Anwendungen",
  thesis-type: "Hausarbeit", // Kann auch Projektarbeit sein
  module: "",
  authors: (),
  professor: "Dozent bzw. Professor eintragen",
  submission-date: datetime.today(),
  ki-disclaimer: true, // false: Hinweis zur Nutzung generativer KI in der Eidesstattlichen Erklärung ausblenden
  abstract: [],
  appendix: [],
  glossary: (),
  abbreveations: (),
  show-all-glossary: true, // show all terms of glossary even if not referenced
  show-all-abbreveations: false, // show all abbreveations even if not referenced
  bibliography-source: "literatur.bib",
  show-lists: (
    figures: true,
    tables: true,
    codes: true,
    formulas: true,
    abbreveations: true,
    glossary: true,
  ),
  style: (
    page: "a4",
    margin: 2.5cm,
    cite: "alphanumeric",
    bib: "ieee",
    text-size: 12pt,
    line-spacing: 1em,
    par-spacing: 1.6em,
  ),
  doc
) = [
  #show: make-glossary
  #register-glossary(glossary)
  #register-glossary(abbreveations)
  
  #show: zebraw

  #set document(title: title)
  #if authors != [] {
    if authors.len() == 1 {
      set document(author: authors.at(0).name)
    } else {
      set document(author: authors.map(a => a.name))
    }
  }

  #if subtitle != "" {
    set document(title: title + " - " + subtitle)
  }

  
  //----------------------------------------
  // Globale Style Einstellungen
  //----------------------------------------
  #set page(paper: style.page, numbering: none, header: none, footer: none)
  #set text(lang: lang)
  #set cite(style: style.cite)
  #set page(margin: style.margin)
  #set text(size: style.text-size) // Schriftgröße
  #set text(
    hyphenate: true,
  )
  #set par(
    justify: true,
    spacing: style.par-spacing, // Abstand zwischen Paragraphen 
    leading: style.line-spacing // Zeilenabstand
  ) 
  #show heading: set block(below: 1.2em)
  #show heading.where(level: 1): set block(below: 1.4em)
  #show heading.where(level: 2): set block(above: 1.6em)
  
  // Hilfsfunktionen und Variablen
  #show outline: it => {
    in-outline.update(true)
    it
    in-outline.update(false)
  }
  #show figure.where(kind: raw): set figure(supplement: [Quellcode])
  // Engeres Leading in Bildunterschriften (gilt fuer alle figure-Captions)
  #show figure.caption: set par(leading: 0.85em)
  // #set raw(theme: "halcyon.tmTheme")
  // #show raw: it => block(
  //   fill: rgb("#1d2433"),
  //   inset: 8pt,
  //   radius: 5pt,
  //   text(fill: rgb("#a2aabc"), it)
  // )
  #set math.equation(numbering: "(1)")
  #show figure.where(kind: "formula"): set figure(supplement: [Formel])
  #show figure.caption.where(kind: "formula"): it => {
    let num = if it.numbering != none {
      it.counter.display(it.numbering)
    } else {
      none
    }
  
    if in-outline.get() {
      // Im Formelverzeichnis: "Formel 1: Beschreibung"
      if it.body == none {
        none
      } else {
        [*#it.supplement #num:* #it.body]
      }
    } else {
      // Im Fließtext: keine Beschriftung anzeigen
      none
    }
  }
  
  // ------------------------------------------------------------
  // Titelseite
  // ------------------------------------------------------------
  #align(center)[
    #image("abbildungen/logo.png", width: 70%)
  ]
  
  #v(1.6em)
  
  #align(center)[
    #set par(justify: false)
    #text(size: 20pt, weight: 700)[#title]
  
    #if subtitle != "" [
      #text(size: 1.4em)[#subtitle]
    ]
  
  
    #v(1em)
  
    #faculty \
    der #university
  
    Studiengang "#study-program"
  
    #v(2em)
  
    #text(size: 1.5em, weight: 700)[#thesis-type]

    #v(1em)

    #if module != "" [
      Im Modul \
      #module

      #v(1em)
    ]

    vorgelegt von
  
    #v(2em)
  
    #if authors.len() > 0 [
      #grid(
        gutter: 30pt,
        columns: if authors.len() >= 3 { 3 } else { authors.len() },
        ..authors.map(a => [
          #set par(leading: 8pt)
          #text(weight: 700, size: 12pt)[#a.name] \
          #text(size: 8pt)[Matrikelnummer: #a.matrikelnr]
        ])
      )
    ] else [
      Autor bitte eintragen
    ]
  ]
  
  #place(bottom + center)[
    #table(
      columns: 2,
      align: (left, left),      // beide Spalten linksbündig
      stroke: none,             // keine Linien / kein Rahmen
      column-gutter: 1em,      // Abstand zwischen den Spalten
      [#text(weight: 700)[Abgabedatum:]], [#submission-date.display("[day].[month].[year]")],
      [#text(weight: 700)[Dozent:]],      [#professor]
    )
  ]
  
  #pagebreak()

  // Seitenzähler hier auf 1 setzen
  #counter(page).update(1)
  #set page(numbering: "I")

  // Kopfzeile
  #set page(
    header: context {
      // Seiten von Anhang und Eidesstattlicher Erklärung ermitteln
      let anhang-page = locate(<anhang>).page()
      let eides-page = locate(<eidesstattliche-erklaerung>).page()
      let current = here().page()
  
      // Variable für die Überschrift, die wir anzeigen wollen
      let h = none
  
      // 1) Sind wir im Anhang-Bereich (ab Anhang, aber noch vor Eidesstattlicher Erklärung)?
      if current >= anhang-page and current < eides-page {
        // → Immer die Hauptüberschrift "Anhang" anzeigen
        h = query(
          heading.where(level: 1).after(<anhang>, inclusive: true)
        ).at(0, default: none)
      } else {
        // 2) Sonst: normale Logik (wie bei dir vorher), ohne Anhang-Beschränkung
  
        // Erst schauen: gibt es eine passende H1 auf der aktuellen Seite *nach* here()
        h = query(
            heading.where(level: 1).after(here())
          )
          .filter(x => x.location().page() == current)
          .at(0, default: none)
  
        // Wenn nicht: letzte H1 vor here()
        if h == none {
          h = query(
              heading.where(level: 1).before(here())
            )
            .at(-1, default: none)
        }
      }
  
      // Ausgabe in der Kopfzeile
      if h != none {
        block[
          #h.body
          #v(-0.8em)
          #line(length: 100%, stroke: 0.5pt)
        ]
      } else {
        none
      }
    },
    header-ascent: 1.4em,
  )


  // Fußzeile
  #set page(footer: context [
    #align(center)[
      #counter(page).display()
    ]
  ])

  #if abstract != [] [
    #heading(level: 1, outlined: false)[Zusammenfassung]
    #abstract
    #pagebreak()
  ]
  
  #heading(numbering: none, outlined: false)[Inhaltsverzeichnis]
  
  #show outline.entry.where(
    level: 1
  ): set block(above: 1.2em)
  
  #outline(
    title: none,   // eigene Überschrift, deshalb kein automatischer Titel
    depth: 2,      // bis Überschriftsebene 3 (===)
    indent: 1.5em, // Einrückung der Unterpunkte
    target: selector(heading).before(<anhang>).or(selector(heading).after(<eidesstattliche-erklaerung>))
  )
  
  #pagebreak()
  
  #if abbreveations.len() > 0 [
    = Abkürzungsverzeichnis
  
    #print-glossary(
     abbreveations,
     show-all: show-all-abbreveations,
     disable-back-references: true
    )
    
    #pagebreak()
  ]

  #if show-lists.figures [
    = Abbildungsverzeichnis
    
    #outline(
      title: none,
      target: figure.where(kind: image),
    )
    
    #pagebreak()
  ]

  #if show-lists.tables [
    = Tabellenverzeichnis
    
    #outline(
      title: none,
      target: figure.where(kind: table),
    )
    
    #pagebreak()
  ]

  #if show-lists.codes [
    = Quellcodeverzeichnis
    
    #outline(
      title: none,
      target: figure.where(kind: raw),
    )
    
    #pagebreak()
  ]

  #if show-lists.formulas [
    = Formelverzeichnis
    
    #outline(
      title: none,
      target: figure.where(kind: "formula"),
    )
    
    #pagebreak()
  ]
  
  <hauptteil>
  
  // Main
  #show heading.where(level: 1): it => {
    pagebreak(weak: true)
    it
  }
    
  
  #counter(page).update(1)
  #set page(numbering: "1")
  #set heading(numbering: "1.1")

  #if doc != [] [
    #doc
  ]
  
  #pagebreak()
  
  // ENDE HAUPTTEIL
  
  #set page(numbering: "I")
  #set heading(numbering: none)
  #context {
    counter(page).update(counter(page).at(<hauptteil>))
  }
  
  // Literaturverzeichnis
  #[
    #set par(spacing: 1em)
    #bibliography(bibliography-source, title: "Literaturverzeichnis", style: style.bib)
  ]
  
  #if glossary.len() > 0 [
    = Glossar
    
    #print-glossary(
     glossary,
     show-all: show-all-glossary,
     disable-back-references: true
    )
  ]
  

  #if appendix != [] [
    #pagebreak(weak: true)
    = Anhang <anhang>

    #outline(
      title: none,   // eigene Überschrift, deshalb kein automatischer Titel
      depth: 2,      // bis Überschriftsebene 3 (===)
      indent: 1.5em, // Einrückung der Unterpunkte
      target: selector(heading).after(<anhang>, inclusive: false).before(<eidesstattliche-erklaerung>, inclusive: false),
    )
    #pagebreak()
    
    
    
    #set heading(supplement: "Anhang")
    #set heading(numbering: "A.1")
    #counter(heading).update(0)
    
    // #set heading(outlined: false, bookmarked: false)
    
    #appendix
  ]
  
  
  #pagebreak(weak: true)
  #set heading(numbering: none)
  = Eidesstattliche Erklärung <eidesstattliche-erklaerung>
  
  #if authors.len() <= 1 [
    Hiermit erkläre ich an Eides statt, dass ich die vorliegende Arbeit selbstständig und nur mit den angegebenen Hilfsmitteln angefertigt habe.
  ] else [
    Hiermit erklären wir an Eides statt, dass wir die vorliegende Arbeit selbstständig und nur mit den angegebenen Hilfsmitteln angefertigt haben.
  ]

  #if ki-disclaimer [
    #v(0.8em)
    Zur Erstellung dieser Arbeit wurden unterstützend generative KI-Werkzeuge verwendet, etwa zur Recherche, Strukturierung und sprachlichen Überarbeitung. Die inhaltliche Verantwortung für die vorliegende Arbeit liegt allein bei der Autorenschaft. Alle von KI-Systemen erzeugten oder unterstützten Inhalte wurden kritisch geprüft, eigenständig überarbeitet und in den wissenschaftlichen Kontext eingeordnet. Die Einhaltung wissenschaftlicher Standards sowie die vollständige und korrekte Kennzeichnung aller verwendeten Quellen werden von der Autorenschaft selbst verantwortet.
  ]

  #for author in authors [
    #let sig = author.at("signature", default: none)
    #let sig-loc = author.at("signature-location", default: none)
    #let sig-date = author.at("signature-date", default: none)
    // Wenn eine Signatur-PNG gesetzt ist, Ort/Datum sinnvoll vorbelegen
    #let loc = if sig-loc != none { sig-loc } else if sig != none { "Haren" } else { none }
    #let d = if sig-date != none { sig-date } else if sig != none { submission-date } else { none }
    #let prefix = if loc != none and d != none {
      loc + ", " + d.display("[day].[month].[year]")
    } else if loc != none {
      loc
    } else if d != none {
      d.display("[day].[month].[year]")
    } else {
      none
    }
    #block(breakable: false)[
      #v(0.6em)
      #if prefix != none or sig != none [
        #if prefix != none [#prefix] #h(1fr) #if sig != none [#box(image(sig, height: 2.5em))]
        #v(-0.5em)
      ] else [
        #v(3.2em)
      ]
      #line(length: 100%, stroke: 0.5pt)
      #v(-1em)
      Ort, Datum #h(1fr) #author.name
    ]
  ]
]

