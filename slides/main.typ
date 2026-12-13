#import "@preview/touying:0.8.1": *
#import themes.metropolis: *

#let accent = rgb("#1f4e5f")
#let accent-light = rgb("#a9c7d3")
#let accent-soft = rgb("#eaf2f5")
#let gold = rgb("#b99a5b")
#let ink = rgb("#1d2b36")

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  align: left + horizon,
  config-page(
    fill: gradient.linear(rgb("#fdfcf8"), rgb("#eaf2f5"), angle: 125deg),
    background: place(
      bottom + right,
      dx: 2.0cm,
      dy: 2.0cm,
      circle(radius: 3.8cm, fill: rgb("#dce9ef").transparentize(72%)),
    ),
  ),
  config-colors(
    primary: accent,
    primary-light: accent-light,
    secondary: rgb("#172a3a"),
    neutral-lightest: rgb("#fbfaf7"),
    neutral-dark: ink,
    neutral-darkest: ink,
  ),
  config-info(
    title: [Funciones generatrices],
    subtitle: [Método, soluciones cerradas y análisis experimental],
    author: [Grupo 1],
    date: [Diciembre de 2026],
    institution: [Análisis de Algoritmos],
  ),
  header-right: [Grupo 1],
  footer: [Análisis de Algoritmos],
)

#set text(font: "Libron", size: 18pt, fill: ink)
#set par(justify: false, leading: 0.62em)
#set heading(numbering: "1.")
#set raw(tab-size: 2)
#show raw: set text(font: "JetBrains Mono", size: 11pt)
#show table: set text(size: 16pt)

#let definition-box(title, body) = block(
  width: 100%,
  inset: (x: 0.8em, y: 0.6em),
  radius: 4pt,
  fill: accent-soft,
  stroke: 0.5pt + accent-light,
)[
  #text(weight: "bold", fill: accent)[#title]
  #v(2pt)
  #body
]

#let result-box(title, body) = block(
  width: 100%,
  inset: (x: 0.8em, y: 0.6em),
  radius: 4pt,
  fill: rgb("#fbf6ea"),
  stroke: 0.5pt + gold,
)[
  #text(weight: "bold", fill: rgb("#8a6a2f"))[#title]
  #v(2pt)
  #body
]

#let note(body) = text(size: 0.95em, fill: luma(60))[#body]

#slide(config: config-page(
  header: none,
  footer: none,
  background: none,
  fill: gradient.linear(rgb("#f7f3e9"), rgb("#e4eef4"), angle: 110deg),
))[
  #place(top + right, dx: -2.2cm, dy: -2.2cm, circle(radius: 4.4cm, fill: rgb("#dce9ef").transparentize(35%)))
  #place(bottom + left, dx: -2.4cm, dy: 2.2cm, circle(radius: 3.2cm, fill: rgb("#f1e7d0").transparentize(35%)))

  #block(breakable: false)[
    #v(0.8cm)
    #text(size: 0.75em, tracking: 1pt, fill: luma(90))[ANÁLISIS DE ALGORITMOS]
    #v(0.5cm)
    #text(size: 2.1em, weight: "bold", fill: accent)[Funciones generatrices]
    #v(0.15em)
    #text(size: 1em, fill: rgb("#4a5b66"))[Método, soluciones cerradas y análisis experimental]
    #v(0.45em)
    #line(length: 35%, stroke: 1.4pt + gold)
    #v(0.55cm)
    #text(size: 0.78em, weight: "bold")[Grupo 1]
    #v(0.2em)
    #text(size: 0.7em, fill: luma(55))[
      Enao Vilca Roberto Carlos · Montañez Pacco Roni Ezequiel · Huaynasi Mamani Jose Luis \
      Morales Tacca Luis Fernando · Coloma Yujra Riki Santher · Taipe Huanca Christian Luis
    ]
    #v(0.35em)
    #text(size: 0.75em, fill: luma(70))[Diciembre de 2026]
  ]
]

#outline-slide(title: [Contenido], depth: 1)

= Introducción

== Motivación

#grid(columns: (1.15fr, 1fr), gutter: 1.2em)[
  - Las recurrencias describen el costo de algoritmos recursivos y procesos con estado.
  - Una fórmula cerrada permite calcular $a_n$ sin recorrer todos los términos anteriores.
  - Las funciones generatrices convierten la recurrencia en un problema algebraico.
][
  #definition-box("Idea central")[
    $
      A(x) = sum_(n=0)^infinity a_n x^n
    $
    La recurrencia se transforma en una ecuación para $A(x)$; al expandirla se lee $a_n$.
  ]
]

#v(0.5em)
#result-box("Pregunta guía")[
  ¿Cómo pasar de una recurrencia a una fórmula cerrada y qué costo tiene cada implementación?
]

== Método general

#definition-box("Pasos del método")[
  #set enum(numbering: "1.")
  + Definir $A(x) = sum_(n >= 0) a_n x^n$.
  + Multiplicar la recurrencia por $x^n$ y sumar sobre los índices válidos.
  + Expresar las sumas en términos de $A(x)$ usando las condiciones iniciales.
  + Resolver la ecuación algebraica para $A(x)$.
  + Descomponer en fracciones simples y expandir como series geométricas.
  + Identificar el coeficiente de $x^n$.
]

#v(0.3em)
Para recurrencias lineales con coeficientes constantes, el denominador de $A(x)$ está ligado al polinomio característico.

#v(0.4em)
#result-box("Clave práctica")[
  Las fracciones simples convierten $A(x)$ en una suma de series geométricas; el coeficiente de $x^n$ se lee directamente.
]

= Resolución de las recurrencias

== Fibonacci

#grid(columns: (1fr, 1fr), gutter: 1.5em)[
  #definition-box("La recurrencia")[
    $
      F_0 = 0, quad F_1 = 1, quad F_n = F_(n-1) + F_(n-2)
    $
    #v(0.2em)
    Cada término es la suma de los dos anteriores.
  ]
][
  #result-box("La función generatriz")[
    $
      A(x) = x/(1 - x - x^2)
    $
  ]
]

#v(0.4em)
#note[
  Multiplicamos la recurrencia por $x^n$ y sumamos. Las sumas se escriben en términos de $A(x)$ y queda una ecuación algebraica.
]

== Fibonacci: fórmula de Binet

#note[
  El denominador se factoriza con las raíces
  $phi = (1 + sqrt(5))/2$ y $psi = (1 - sqrt(5))/2$.
]

#v(0.35em)
#result-box("Fórmula de Binet")[
  $
    F_n = (phi^n - psi^n)/sqrt(5)
  $
]

#grid(columns: (1fr, 1fr), gutter: 1.2em)[
  - $phi$ y $psi$ cumplen $r^2 = r + 1$.
  - La combinación lineal satisface la recurrencia.
  - $F_0$ y $F_1$ fijan la solución.
][
  #align(center)[
    #text(size: 1.15em)[$F_30 = 832\,040$]
  ]
]

#v(0.35em)
#note[
  Como $|psi| < 1$, para $n$ grande se cumple $F_n approx phi^n slash sqrt(5)$.
]

== Segunda recurrencia

#definition-box("Planteamiento")[
  $
    a_0 = 0, quad a_1 = 1, quad
    a_n = 5a_(n-1) - 6a_(n-2)
  $
]

#v(0.35em)
#note[
  Al multiplicar por $x^n$ y sumar, la función generatriz se reduce a una fracción con raíces $2$ y $3$.
]

$
  A(x) = x/((1 - 2x)(1 - 3x))
    = 1/(1 - 3x) - 1/(1 - 2x)
$

#v(0.2em)
#note[
  Cada fracción aporta una serie geométrica: $3^n$ y $2^n$.
]

#result-box("Solución cerrada")[
  $
    a_n = 3^n - 2^n, quad a_30 = 205\,890\,058\,352\,825
  $
]

#v(0.35em)
#note[
  La raíz dominante es $3$; el término $2^n$ es de menor orden.
]

== Tercera recurrencia

#definition-box("Planteamiento")[
  $
    a_0 = 0, quad a_n = 2a_(n-1) + 1
  $
]

#v(0.35em)
#note[
  El término $+1$ se absorbe con el cambio $b_n = a_n + 1$: la recurrencia se vuelve geométrica.
]

$
  A(x) = x/((1 - x)(1 - 2x))
    = 1/(1 - 2x) - 1/(1 - x)
$

#v(0.2em)
#note[
  Las dos fracciones producen las series $2^n$ y $1$.
]

#result-box("Solución cerrada")[
  $
    a_n = 2^n - 1, quad a_30 = 1\,073\,741\,823
  $
]

#v(0.35em)
#note[
  Comprobación directa: $b_n = 2b_(n-1)$ con $b_0 = 1$, luego $b_n = 2^n$.
]

== Resumen de las soluciones

#align(center)[
  #table(
    columns: (auto, auto, auto),
    stroke: 0.4pt + rgb("#c7d3e0"),
    inset: 0.45em,
    align: left + horizon,
    fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
    table.header([Recurrencia], [Raíces], [Fórmula cerrada]),
    [Fibonacci], [$phi, psi$], [$F_n = (phi^n - psi^n)/sqrt(5)$],
    [$a_n = 5a_(n-1) - 6a_(n-2)$], [$2, 3$], [$a_n = 3^n - 2^n$],
    [$a_n = 2a_(n-1) + 1$], [$2$], [$a_n = 2^n - 1$],
  )
]

#v(0.7em)
#text(size: 0.95em)[
  El procedimiento es idéntico; solo cambian las raíces y las condiciones iniciales.
]

= Implementación en C++

== Tres formas de calcular $F_n$

#table(
  columns: (auto, 1fr, auto),
  stroke: 0.35pt + rgb("#c7d3e0"),
  inset: (x: 0.45em, y: 0.32em),
  align: (left, left, center),
  fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
  table.header([Método], [Idea], [Costo]),
  [Recursiva], [Repite el mismo cálculo muchas veces.], [$Theta(phi^n)$],
  [Iterativa], [Avanza de $0$ a $n$ guardando dos valores.], [$Theta(n)$],
  [Cerrada], [Evalúa la fórmula de Binet.], [$O(1)$],
)

#v(0.4em)
```cpp
U64 FibonacciRecursive(U64 n) {
    if (n < 2) return n;
    return FibonacciRecursive(n - 1) + FibonacciRecursive(n - 2);
}
```

#v(0.25em)
#note[
  El mismo patrón se aplica a las tres recurrencias: $3 times 3 = 9$ implementaciones.
]

= Verificación y resultados

== Verificación exacta para $n = 0, ..., 30$

#align(center)[
  #text(size: 1.5em, weight: "bold", fill: accent)[
    93 / 93 coincidencias
  ]
  #v(0.2em)
  #text(size: 0.95em)[Igualdad entera exacta después del redondeo.]
]

#v(0.45em)
#align(center)[
  #grid(columns: (auto, auto), gutter: 1.5em, align: horizon)[
    #table(
      columns: (auto, auto, auto),
      stroke: 0.35pt + rgb("#c7d3e0"),
      inset: 0.35em,
      align: center + horizon,
      fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
      table.header([Recurrencia], [Valores], [Estado]),
      [Fibonacci], [31/31], [✓],
      [$5a_(n-1) - 6a_(n-2)$], [31/31], [✓],
      [$2a_(n-1) + 1$], [31/31], [✓],
    )
  ][
    #table(
      columns: (auto, auto, auto, auto),
      stroke: 0.35pt + rgb("#c7d3e0"),
      inset: (x: 0.3em, y: 0.22em),
      align: center,
      fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
      table.header([$n$], [$F_n$], [$3^n - 2^n$], [$2^n - 1$]),
      [0], [0], [0], [0],
      [1], [1], [1], [1],
      [2], [1], [5], [3],
      [3], [2], [19], [7],
      [4], [3], [65], [15],
      [5], [5], [211], [31],
      [10], [55], [58 025], [1 023],
      [30], [832 040], [205 890 058 352 825], [1 073 741 823],
    )
  ]
]

== Fibonacci: tiempo vs $n$

#note[
  Tiempos por llamada, mediana de tres pasadas; la escala vertical es logarítmica.
]

#v(0.2em)
#grid(columns: (1.55fr, 1fr), gutter: 1em)[
  #image("/doc/figures/time-fibonacci.svg", width: 100%)
][
  - Recursiva: $Theta(phi^n)$.
  - Iterativa: $Theta(n)$.
  - Cerrada: $O(1)$ matemático, pero `powl` cuesta cientos de ns.
  #v(0.4em)
  #text(size: 0.9em)[
    En $n = 30$: ~2.5–3.0 ms, ~8 ns y ~0.6 µs.
  ]
]

#v(0.4em)
#result-box("Lectura")[
  En escala logarítmica, la recta de la versión recursiva confirma el crecimiento $Theta(phi^n)$.
]

== Segunda recurrencia: tiempo vs $n$

#grid(columns: (1.55fr, 1fr), gutter: 1em)[
  #image("/doc/figures/time-second.svg", width: 100%)
][
  - Mismo árbol de llamadas que Fibonacci.
  - Recursiva: $Theta(phi^n)$.
  - Iterativa: $Theta(n)$; cerrada: $O(1)$.
  #v(0.4em)
  #text(size: 0.9em)[
    En $n = 30$: ~4 ms, ~16 ns, ~0.34 µs.
  ]
]

#v(0.4em)
#result-box("Lectura")[
  La estructura del árbol de llamadas es la misma que en Fibonacci; cambia el costo aritmético.
]

== Tercera recurrencia y comparación

#grid(columns: (1fr, 1fr), gutter: 0.8em)[
  #image("/doc/figures/time-third.svg", width: 100%)
][
  #image("/doc/figures/time-recursive.svg", width: 100%)
]

#v(0.2em)
- Tercera recurrencia: una sola llamada por nivel, costo $Theta(n)$.
- Fibonacci y la segunda recurrencia comparten la tendencia exponencial.

#v(0.4em)
#result-box("Contraste central")[
  La estructura recursiva, no solo la fórmula, determina el orden de magnitud del tiempo.
]

== Complejidad

#align(center)[
  #table(
    columns: (auto, auto, auto, auto),
    stroke: 0.35pt + rgb("#c7d3e0"),
    inset: (x: 0.4em, y: 0.3em),
    align: left + horizon,
    fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
    table.header([Recurrencia], [Recursiva], [Iterativa], [Cerrada]),
    [Fibonacci], [$Theta(phi^n)$], [$Theta(n)$], [$O(1)$],
    [$5a_(n-1) - 6a_(n-2)$], [$Theta(phi^n)$], [$Theta(n)$], [$O(1)$],
    [$2a_(n-1) + 1$], [$Theta(n)$], [$Theta(n)$], [$O(1)$],
  )
]

#v(0.5em)
- Recursivas de segundo orden: $2F_(n+1) - 1$ llamadas; $2\,692\,537$ para $n = 30$.
- Tercera recursiva: $n + 1 = 31$ llamadas.
- La medición confirma el análisis teórico.

#v(0.5em)
#result-box("Diferencia clave")[
  $2\,692\,537$ llamadas frente a $31$: el árbol de recursión explica la brecha de tiempo.
]

= Conclusiones

== Hallazgos y trabajo futuro

#grid(columns: (1fr, 1fr), gutter: 1.3em)[
  #definition-box("Método")[
    - Las funciones generatrices dan un procedimiento sistemático.
    - Las fracciones simples producen las fórmulas cerradas.
    - Binet, $3^n - 2^n$ y $2^n - 1$.
  ]
][
  #definition-box("Resultados")[
    - 93/93 verificaciones exactas.
    - La recursión es exponencial en las recurrencias de segundo orden.
    - La iterativa gana en el rango estudiado.
    - La cerrada no siempre gana: `pow` es costoso.
  ]
]

#v(0.4em)
#result-box("Trabajo futuro")[
  Exponenciación rápida, duplicación de Fibonacci, matrices, precisión arbitraria y medición con contadores de hardware.
]

#slide(title: [Referencias])[
  #text(size: 0.78em)[
    [1] R. L. Graham, D. E. Knuth y O. Patashnik, *Concrete Mathematics*, 2.ª ed., Addison-Wesley, 1994. \
    [2] H. S. Wilf, *generatingfunctionology*, 2.ª ed., Academic Press, 1994. \
    [3] K. H. Rosen, *Discrete Mathematics and Its Applications*, 8.ª ed., McGraw-Hill, 2019. \
    [4] R. Sedgewick y P. Flajolet, *An Introduction to the Analysis of Algorithms*, 2.ª ed., Addison-Wesley, 2013.
  ]

  #v(1em)
  #align(center)[
    #text(size: 1.2em, weight: "bold", fill: accent)[¡Gracias!]
    #linebreak()
    #text(size: 0.9em)[Preguntas y comentarios]
  ]
]
