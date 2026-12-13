#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#show: codly-init.with()
#codly(languages: codly-languages, fill: rgb("#fbfcfe"), inset: 8pt)

#let accent = rgb("#1f4e79")
#let accent2 = rgb("#2e75b6")
#let accent3 = rgb("#7d3c98")
#let soft = rgb("#eef4fb")
#let ink = rgb("#1c2833")

#set document(
  title: "Funciones generatrices",
  author: "Grupo 1 — Enao Vilca, Montañez Pacco, Huaynasi Mamani, Morales Tacca, Coloma Yujra, Taipe Huanca",
)
#set page(
  paper: "a4",
  margin: (x: 2.2cm, top: 2.45cm, bottom: 2.2cm),
)

// Header and footer are applied from main.typ so that they are re-evaluated
// correctly after the unnumbered cover page.
#let page-header = context {
  set text(size: 8pt, fill: luma(105))
  grid(
    columns: (1fr, auto),
    [Análisis de Algoritmos],
    [Funciones generatrices · Grupo 1],
  )
  v(-0.25em)
  line(length: 100%, stroke: 0.35pt + luma(205))
}

#let page-footer = context {
  set text(size: 8.5pt, fill: luma(95))
  align(center)[Página #counter(page).display("1 de 1", both: true)]
}

#set text(
  lang: "es",
  region: "ES",
  font: "Liberation Serif",
  size: 10.5pt,
  fill: ink,
  hyphenate: true,
)
#set par(justify: true, leading: 0.7em, spacing: 1.12em)
#set math.equation(numbering: "(1)")
#set figure(supplement: [Figura])

#show heading.where(level: 1): it => block(
  above: 1.6em,
  below: 1.0em,
)[
  #text(size: 15pt, weight: "bold", fill: accent)[#it]
]
#show heading.where(level: 2): it => block(
  above: 1.3em,
  below: 0.7em,
)[
  #text(size: 12pt, weight: "bold", fill: accent2)[#it]
]
#show heading.where(level: 3): it => block(
  above: 1.0em,
  below: 0.45em,
)[
  #text(size: 11pt, weight: "bold", style: "italic", fill: luma(70))[#it]
]

#show table: set text(size: 9pt)
#show table: set par(justify: false, leading: 0.55em)
#show table: it => block(breakable: false, it)
#show figure: set block(breakable: false)
#show figure.where(kind: table): set figure.caption(position: top)
#show outline.entry: set text(size: 9.2pt)
#show figure.caption: set text(size: 9pt, style: "italic")
#show raw: set text(size: 7.8pt)

#let callout(kind, color, title, body) = {
  let heading-text = if title == "" { kind } else { [#kind — #title] }
  block(
    width: 100%,
    breakable: false,
    inset: (x: 0.85em, y: 0.65em),
    radius: 3pt,
    fill: color.lighten(94%),
    stroke: 0.45pt + color.lighten(45%),
  )[
    #text(weight: "bold", fill: color)[#heading-text]
    #v(2pt)
    #body
  ]
}

#let definition(title, body) = callout("Definición", accent, title, body)
#let theorem(title, body) = callout("Teorema", accent3, title, body)
#let example(title, body) = callout("Ejemplo", rgb("#1e8449"), title, body)
#let result(title, body) = callout("Resultado", rgb("#b9770e"), title, body)
#let note(body) = callout("Nota", rgb("#b9770e"), "", body)

#let table-style = (
  stroke: 0.35pt + luma(185),
  inset: (x: 5pt, y: 3.6pt),
  align: center + horizon,
  fill: (x, y) => if y == 0 {
    rgb("#e8f0f8")
  } else if calc.odd(y) {
    rgb("#fafafa")
  } else {
    white
  },
)

#let tight-table(columns: none, header: (), rows: ()) = table(
  columns: columns,
  ..table-style,
  table.header(repeat: true, ..header),
  ..rows,
)

#let table-figure(body, caption, label-name) = {
  set figure.caption(position: top)
  [#figure(kind: table, supplement: [Tabla], caption: caption, body) #label(label-name)]
}
