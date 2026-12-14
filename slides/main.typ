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

#let step(number, title, body) = block(
  width: 100%,
  inset: (left: 0.7em, y: 0.22em),
  stroke: (left: 3pt + gold),
)[
  #text(size: 0.85em, weight: "bold", fill: accent)[Paso #number · #title]
  #v(1pt)
  #body
]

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

#v(0.45em)
#text(size: 0.95em)[
  El objetivo es obtener una fórmula cerrada y comparar su costo con las versiones recursiva e iterativa.
]

== ¿Qué es una función generatriz?

#definition-box("Definición")[
  $
    A(x) = a_0 + a_1 x + a_2 x^2 + ... = sum_(n >= 0) a_n x^n
  $
  La sucesión $(a_n)$ queda codificada en los coeficientes de una serie formal.
]

#grid(columns: (1fr, 1fr), gutter: 1.2em)[
  #result-box("Serie base")[
    $1/(1 - x) = 1 + x + x^2 + ...$
  ]
][
  #result-box([Serie con razón $a$])[
    $1/(1 - a x) = 1 + a x + a^2 x^2 + ...$
  ]
]

#v(0.35em)
#note[
  Si una recurrencia se transforma en una expresión como $1/(1 - r x)$, el coeficiente de $x^n$ es $r^n$.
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

== Fibonacci: planteamiento

#step("1", "Definir la sucesión")[
  $
    F_0 = 0, quad F_1 = 1, quad F_n = F_(n-1) + F_(n-2)
  $
]

#step("2", [Multiplicar por $x^n$ y sumar])[
  $
    A(x) = F_0 + F_1 x + sum_(n >= 2) (F_(n-1) + F_(n-2)) x^n
  $
]

#step("3", [Expresar las sumas con $A(x)$])[
  $
    A(x) = x + x A(x) + x^2 A(x)
    quad => quad
    A(x) = x/(1 - x - x^2)
  $
]

#note[
  La suma de $F_(n-1)$ se convierte en $x A(x)$; la de $F_(n-2)$, en $x^2 A(x)$.
]

== Fibonacci: de la función generatriz a Binet

#step("4", "Factorizar el denominador")[
  $
    1 - x - x^2 = (1 - phi x)(1 - psi x)
  $
  #text(size: 0.9em)[
    con $phi = (1 + sqrt(5))/2$ y $psi = (1 - sqrt(5))/2$.
  ]
]

#step("5", "Separar en fracciones simples")[
  $
    x/((1 - phi x)(1 - psi x))
    = 1/sqrt(5) (1/(1 - phi x) - 1/(1 - psi x))
  $
]

#result-box([Paso 6 · Leer el coeficiente de $x^n$])[
  $
    F_n = (phi^n - psi^n)/sqrt(5)
  $
]

#v(0.2em)
#note[
  Como $|psi| < 1$, para $n$ grande $F_n approx phi^n slash sqrt(5)$. Con $n = 30$, $F_30 = 832\,040$.
]

== Segunda recurrencia

#step("1", "Plantear la recurrencia")[
  $
    a_0 = 0, quad a_1 = 1, quad
    a_n = 5a_(n-1) - 6a_(n-2)
  $
]

#step("2", [Multiplicar por $x^n$ y sumar])[
  $
    A(x) = x + 5x A(x) - 6x^2 A(x)
  $
  #text(size: 0.9em)[
    El término $x$ viene de $a_0 + a_1 x$; las sumas aportan $5x A(x)$ y $-6x^2 A(x)$.
  ]
]

#step("3", [Despejar $A(x)$ y leer los coeficientes])[
  $
    A(x) = x/((1 - 2x)(1 - 3x))
    = 1/(1 - 3x) - 1/(1 - 2x)
  $
  $
    => quad a_n = 3^n - 2^n
  $
]

#note[
  Las raíces $2$ y $3$ producen $2^n$ y $3^n$. Para $n = 30$, $a_30 = 205\,890\,058\,352\,825$.
]

== Tercera recurrencia

#step("1", "Plantear la recurrencia")[
  $
    a_0 = 0, quad a_n = 2a_(n-1) + 1
  $
]

#step("2", [Multiplicar por $x^n$ y sumar])[
  $
    A(x) = 2x A(x) + x/(1 - x)
  $
  #text(size: 0.9em)[
    La parte recursiva aporta $2x A(x)$; el término $+1$ aporta $x/(1-x)$.
  ]
]

#step("3", [Despejar $A(x)$ y leer los coeficientes])[
  $
    A(x) = x/((1 - x)(1 - 2x))
    = 1/(1 - 2x) - 1/(1 - x)
  $
  $
    => quad a_n = 2^n - 1
  $
]

#note[
  El cambio $b_n = a_n + 1$ da $b_n = 2b_(n-1)$. Para $n = 30$, $a_30 = 1\,073\,741\,823$.
]

== Resumen de las soluciones

#align(center)[
  #table(
    columns: (auto, auto, auto, auto),
    stroke: 0.4pt + rgb("#c7d3e0"),
    inset: 0.45em,
    align: center + horizon,
    fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
    table.header([Recurrencia], [Condiciones], [Raíces], [Fórmula cerrada]),
    [Fibonacci], [$F_0=0, F_1=1$], [$phi, psi$], [$F_n = (phi^n - psi^n)/sqrt(5)$],
    [$a_n = 5a_(n-1) - 6a_(n-2)$], [$a_0=0, a_1=1$], [$2, 3$], [$a_n = 3^n - 2^n$],
    [$a_n = 2a_(n-1) + 1$], [$a_0=0$], [$2$], [$a_n = 2^n - 1$],
  )
]

#v(0.7em)
#text(size: 0.95em)[
  El procedimiento es idéntico; solo cambian las raíces y las condiciones iniciales.
]

= Implementación en C++

== Versión recursiva e iterativa

#grid(columns: (1fr, 1fr), gutter: 1.2em)[
  #text(weight: "bold", fill: accent)[Recursiva]

  ```cpp
  U64 FibonacciRecursive(U64 n) {
      if (n < 2) return n;
      return FibonacciRecursive(n - 1)
           + FibonacciRecursive(n - 2);
  }
  ```

  #note[
    Baja por el árbol de llamadas y repite muchos subproblemas. Su costo es $Theta(phi^n)$.
  ]
][
  #text(weight: "bold", fill: accent)[Iterativa]

  ```cpp
  U64 FibonacciIterative(U64 n) {
      U64 previous = 0, current = 1;
      for (U64 i = 0; i < n; ++i) {
          const U64 next = previous + current;
          previous = current;
          current = next;
      }
      return previous;
  }
  ```

  #note[
    Avanza de $0$ a $n$ guardando solo dos valores. Su costo es $Theta(n)$ y usa memoria constante.
  ]
]

== Versión con fórmula cerrada

#grid(columns: (1.3fr, 1fr), gutter: 1.2em)[
  ```cpp
  U64 FibonacciClosed(U64 n) {
      constexpr long double kSqrt5 =
          2.2360679774997896964L;
      constexpr long double kPhi = (1.0L + kSqrt5) / 2.0L;
      constexpr long double kPsi = (1.0L - kSqrt5) / 2.0L;
      const auto x = static_cast<long double>(n);
      const auto value =
          (std::pow(kPhi, x) - std::pow(kPsi, x)) / kSqrt5;
      return static_cast<U64>(std::llround(value));
  }
  ```
][
  #definition-box("Qué hace")[
    - Usa la fórmula de Binet
    - Evalúa las potencias con `pow`
    - Redondea al entero más cercano
  ]
]

#v(0.35em)
#note[
  Es $O(1)$ en operaciones matemáticas, pero `pow` y el redondeo tienen un costo real.
]

== Las nueve implementaciones

#align(center)[
  #table(
    columns: (auto, auto, auto, auto),
    stroke: 0.35pt + rgb("#c7d3e0"),
    inset: (x: 0.35em, y: 0.28em),
    align: (left, center, center, center),
    fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
    table.header([Recurrencia], [Recursiva], [Iterativa], [Cerrada]),
    [Fibonacci], [`FibonacciRecursive`], [`FibonacciIterative`], [`FibonacciClosed`],
    [$5a_(n-1) - 6a_(n-2)$], [`SecondRecursive`], [`SecondIterative`], [`SecondClosed`],
    [$2a_(n-1) + 1$], [`ThirdRecursive`], [`ThirdIterative`], [`ThirdClosed`],
  )
]

#v(0.45em)
#note[
  Cada fila es una recurrencia y cada columna una versión. En la presentación se muestra el código de Fibonacci; las otras dos siguen exactamente el mismo patrón.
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

== Hallazgos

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


#slide(title: [Apéndice · Segunda recurrencia])[
  #grid(columns: (1fr, 1fr), gutter: 1.1em)[
    ```cpp
    constexpr U64 SecondRecursive(U64 n) {
        if (n == 0) return 0;
        if (n == 1) return 1;
        return 5 * SecondRecursive(n - 1)
             - 6 * SecondRecursive(n - 2);
    }

    constexpr U64 SecondIterative(U64 n) {
        U64 previous = 0, current = 1;
        for (U64 i = 2; i <= n; ++i) {
            const U64 next = 5 * current - 6 * previous;
            previous = current;
            current = next;
        }
        return n == 0 ? 0 : current;
    }
    ```
  ][
    ```cpp
    inline U64 SecondClosed(U64 n) {
        const auto x = static_cast<long double>(n);
        return static_cast<U64>(
            std::llround(std::pow(3.0L, x)
                       - std::pow(2.0L, x)));
    }
    ```

    #note[
      Las tres versiones se comparan para cada valor de $n$ en la verificación.
    ]
  ]
]

#slide(title: [Apéndice · Tercera recurrencia])[
  #grid(columns: (1fr, 1fr), gutter: 1.1em)[
    ```cpp
    constexpr U64 ThirdRecursive(U64 n) {
        return n == 0 ? 0 : 2 * ThirdRecursive(n - 1) + 1;
    }

    constexpr U64 ThirdIterative(U64 n) {
        U64 value = 0;
        for (U64 i = 0; i < n; ++i) {
            value = 2 * value + 1;
        }
        return value;
    }
    ```
  ][
    ```cpp
    inline U64 ThirdClosed(U64 n) {
        const auto x = static_cast<long double>(n);
        return static_cast<U64>(
            std::llround(std::pow(2.0L, x))) - 1;
    }
    ```

    #note[
      El mismo patrón se repite para las tres recurrencias y los tres métodos.
    ]
  ]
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
  ]
]
