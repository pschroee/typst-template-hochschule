# CLAUDE.md

## Purpose
This repository is a Typst template for academic work at Hochschule Osnabrueck (Faculty of Engineering and Computer Science). It provides a main document entry point, a reusable template, example content, and a BibTeX bibliography. Use it as a starting point for future assignments.

## Key Files
- `main.typ`: Entry point. Contains configuration, example content, and uses the template.
- `template.typ`: Core template definition. Handles title page, headers/footers, lists of figures/tables/code/formulas, bibliography, glossary, appendix, and statutory declaration.
- `literatur.bib`: Example bibliography entries.
- `abbildungen/`: Images and logos.

## How to Build
- Compile once: `typst compile main.typ`
- Watch mode: `typst watch main.typ`

## Configuration Overview
The main configuration lives in `main.typ` under `#let config = (...)`.
Key fields:
- `title`, `subtitle`, `lang`, `thesis-type`, `module`, `professor`, `submission-date`
- `authors`: list of `{ name, matrikelnr }`
- `show-lists`: enable/disable lists (figures, tables, code, formulas)
- `style`: page, margin, cite/bib styles, font size, line spacing, paragraph spacing

## Content Structure
- `main.typ` is organized into: settings, abstract, abbreviations, glossary, appendix, main content.
- Use `#show: main` to render the document with the template.
- Appendix content is rendered under the "Anhang" section and uses separate numbering.

## Typst Conventions (Do Not Use LaTeX)
- Headings: `=`, `==`, `===`
- Figures: `#figure(image(...), caption: [...]) <fig:label>` and reference with `@fig:label`
- Tables: wrap in `#figure(table(...), caption: [...]) <tab:label>`
- Citations: `@key` or `#cite(<key>, form: "...")`
- Glossary/abbreviations: use `glossarium` helpers (`#gls`, `#Gls`, `#glspl`)

## Template Behavior Notes
- Title page uses `abbildungen/logo.png`.
- Heading numbering switches for main content and appendix.
- Lists (figures/tables/code/formulas) are optional via `show-lists`.
- Formula captions are suppressed in body text and only shown in the formula list.
- Bibliography and glossary are placed after the main content.

## Guidance for Future Work
- Update the config in `main.typ` for each new paper.
- Keep all content changes in `main.typ`; avoid modifying `template.typ` unless you are changing the global layout.
- Add new bibliography entries to `literatur.bib`.
- Place assets in `abbildungen/` and reference them by relative path.
