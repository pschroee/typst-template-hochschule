# Typst Template Hochschule Osnabrück

Ein Typst-Template für wissenschaftliche Arbeiten an der Hochschule Osnabrück (Fakultät für Ingenieurwissenschaften und Informatik).

## Features

- Titelseite mit Logo, Autoren und Metadaten
- Automatische Verzeichnisse (Inhalt, Abbildungen, Tabellen, Quellcode, Formeln)
- Abkürzungsverzeichnis und Glossar (via [glossarium](https://typst.app/universe/package/glossarium))
- Literaturverzeichnis (BibTeX)
- Anhang mit separater Nummerierung
- Eidesstattliche Erklärung
- Syntax-Highlighting für Quellcode (via [zebraw](https://typst.app/universe/package/zebraw))

## Verwendung

### Voraussetzungen

- [Typst](https://typst.app/) installiert

### Kompilieren

```bash
typst compile main.typ
```

Oder mit Watch-Modus:

```bash
typst watch main.typ
```

## Konfiguration

Die Konfiguration erfolgt in `main.typ`:

```typst
#let config = (
  title: "Titel",
  subtitle: "Subtitel",
  lang: "de",
  thesis-type: "Hausarbeit", // oder "Projektarbeit"
  module: "Modulname",
  authors: (
    (name: "Max Mustermann", matrikelnr: 123456),
  ),
  submission-date: datetime.today(),
  professor: "Prof. Dr. Max Mustermann",
  show-lists: (
    figures: true,
    tables: true,
    codes: true,
    formulas: true,
  ),
  style: (
    page: "a4",
    margin: 2.5cm,
    cite: "alphanumeric",
    bib: "ieee",
    text-size: 12pt,
    line-spacing: 1em,
    par-spacing: 1.6em,
  )
)
```

## Struktur

```
.
├── main.typ           # Hauptdokument mit Konfiguration und Inhalt
├── template.typ       # Template-Definitionen
├── literatur.bib      # Literaturquellen
└── abbildungen/       # Bilder und Grafiken
    └── logo.png
```

## Zitieren

```typst
// Indirektes Zitat
Das ist ein Beispiel @quelle.

// Mit Seitenzahl
Das steht in der Literatur @quelle[S. 42].

// Direktes Zitat
"Wörtliches Zitat" @quelle[S. 10].
```

## Abbildungen mit Quelle

```typst
#figure(
  image("abbildungen/bild.png", width: 50%),
  caption: flex-caption(
    text: [Beschreibung],
    extra: [Quelle: @quelle[S. 42]],
  ),
)<fig:label>
```

## Abkürzungen und Glossar

```typst
// Verwendung
#gls("abb:bpmn")      // Kurzform
#glspl("abb:bpmn")    // Plural
#Gls("abb:bpmn")      // Am Satzanfang
```

## Lizenz

Frei verwendbar für Studierende der Hochschule Osnabrück.
