#import "@preview/touying:0.8.1": *
#import themes.metropolis: *

#let accent = rgb("#1f4e79")
#let accent-light = rgb("#9dc3e6")
#let accent-soft = rgb("#eef4fb")
#let ink = rgb("#1c2833")

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  align: top,
  config-colors(
    primary: accent,
    primary-light: accent-light,
    secondary: ink,
    neutral-lightest: rgb("#fbfbfd"),
    neutral-dark: ink,
    neutral-darkest: ink,
  ),
  config-info(
    title: [Funciones generatrices],
    subtitle: [Método, soluciones cerradas y análisis experimental],
    author: [
      Grupo 1 \
      Enao Vilca Roberto Carlos \
      Montañez Pacco Roni Ezequiel \
      Huaynasi Mamani Jose Luis \
      Morales Tacca Luis Fernando \
      Coloma Yujra Riki Santher \
      Taipe Huanca Christian Luis
    ],
    date: [Diciembre de 2026],
    institution: [Análisis de Algoritmos],
  ),
)

#set text(font: "Liberation Sans", size: 17pt, fill: ink)
#set par(justify: false, leading: 0.6em)
#set heading(numbering: "1.")
#set raw(tab-size: 2)
#show raw: set text(font: "JetBrains Mono", size: 11pt)

#let definition-box(title, body) = block(
  width: 100%,
  inset: (x: 0.8em, y: 0.6em),
  radius: 3pt,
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
  radius: 3pt,
  fill: rgb("#fff8e8"),
  stroke: 0.5pt + rgb("#e0b96a"),
)[
  #text(weight: "bold", fill: rgb("#8a5a00"))[#title]
  #v(2pt)
  #body
]

#title-slide()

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
  #definition-box("Recurrencia")[
    $
      F_0 = 0, quad F_1 = 1, quad
      F_n = F_(n-1) + F_(n-2)
    $
    $
      A(x) = x + x A(x) + x^2 A(x)
    $
  ]
][
  #result-box("Función generatriz")[
    $
      A(x) = x/(1 - x - x^2)
    $
    $
      1 - x - x^2 = (1 - phi x)(1 - psi x)
    $
  ]
]

#v(0.4em)
$
  phi = (1 + sqrt(5))/2, quad psi = (1 - sqrt(5))/2
$

== Fibonacci: fórmula de Binet

#result-box("Coeficiente n-ésimo")[
  $
    F_n = (phi^n - psi^n)/sqrt(5)
  $
]

#grid(columns: (1fr, 1fr), gutter: 1.2em)[
  - $phi$ y $psi$ satisfacen $r^2 = r + 1$.
  - La combinación lineal cumple la recurrencia.
  - $F_0 = 0$ y $F_1 = 1$ fijan la solución.
][
  #align(center)[
    #text(size: 1.15em)[
      $F_30 = 832\,040$
    ]
  ]
]

#v(0.5em)
#definition-box("Verificación")[
  $phi^2 = phi + 1$ y $psi^2 = psi + 1$, y las condiciones iniciales fijan la combinación.
]

#v(0.5em)
#text(size: 0.95em)[
  Como $|psi| < 1$, para $n$ grande se cumple $F_n approx phi^n slash sqrt(5)$.
]

== Segunda recurrencia

#definition-box("Planteamiento")[
  $
    a_0 = 0, quad a_1 = 1, quad
    a_n = 5a_(n-1) - 6a_(n-2)
  $
]

$
  A(x) = x + 5x A(x) - 6x^2 A(x)
$

$
  A(x) = x/((1 - 2x)(1 - 3x))
    = 1/(1 - 3x) - 1/(1 - 2x)
$

#result-box("Solución cerrada")[
  $
    a_n = 3^n - 2^n, quad a_30 = 205\,890\,058\,352\,825
  $
]

== Tercera recurrencia

#definition-box("Planteamiento")[
  $
    a_0 = 0, quad a_n = 2a_(n-1) + 1
  $
]

$
  A(x) = 2x A(x) + x/(1 - x)
$

$
  A(x) = x/((1 - x)(1 - 2x))
    = 1/(1 - 2x) - 1/(1 - x)
$

#result-box("Solución cerrada")[
  $
    a_n = 2^n - 1, quad a_30 = 1\,073\,741\,823
  $
]

== Resumen de las soluciones

#align(center)[
  #table(
    columns: (auto, auto, auto),
    stroke: 0.4pt + rgb("#c7d3e0"),
    inset: 0.45em,
    align: center + horizon,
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

= Implementación en C++23

== Módulo y compilación

#grid(columns: (1.1fr, 1fr), gutter: 1.2em)[
  ```cpp
  export module recurrences;

  import std;

  export namespace tif {
      using U64 = std::uint64_t;
      inline constexpr std::size_t kMaxN = 30;
      inline constexpr std::size_t kCount = kMaxN + 1;
  }
  ```
][
  ```lua
  set_languages("c++23")
  set_defaultmode("release")

  target("tif_recurrences")
      set_kind("binary")
      set_toolchains("clang")
      add_files("src/*.cppm", "src/main.cpp")
      add_rules("c++.build.modules")
  ```
]

#v(0.2em)
- Módulos activados con `c++.build.modules`; `import std;` reemplaza cabeceras.
- El módulo exporta las nueve funciones y las constantes del rango.
- Verificación, medición y exportación CSV en `main.cpp`.
- xmake resuelve dependencias y recompila solo lo necesario.

#v(0.5em)
#result-box("Resultado")[
  Un solo binario verifica las tres implementaciones, mide los tiempos y exporta `data/results.csv`.
]

== Tres implementaciones

#grid(columns: (1fr, 1fr), gutter: 1.0em)[
  ```cpp
  constexpr U64 FibonacciRecursive(U64 n) {
      if (n < 2) return n;
      return FibonacciRecursive(n - 1)
           + FibonacciRecursive(n - 2);
  }

  constexpr U64 FibonacciIterative(U64 n) {
      U64 previous = 0, current = 1;
      for (U64 i = 0; i < n; ++i) {
          const U64 next = previous + current;
          previous = current;
          current = next;
      }
      return previous;
  }
  ```
][
  ```cpp
  inline U64 FibonacciClosed(U64 n) {
      constexpr long double kSqrt5 =
          2.2360679774997896964L;
      constexpr long double kPhi =
          (1.0L + kSqrt5) / 2.0L;
      constexpr long double kPsi =
          (1.0L - kSqrt5) / 2.0L;
      const auto x = static_cast<long double>(n);
      const auto value =
          (std::pow(kPhi, x) - std::pow(kPsi, x)) / kSqrt5;
      return static_cast<U64>(std::llround(value));
  }
  ```
]

El mismo patrón se aplica a las tres recurrencias: recursiva, iterativa y cerrada.

#v(0.5em)
#result-box("Nueve implementaciones")[
  Tres recurrencias $times$ tres métodos: recursiva, iterativa y fórmula cerrada.
]

== Convenciones Google de código y documentación

#grid(columns: (1.15fr, 1fr), gutter: 1.2em)[
  #table(
    columns: (auto, auto),
    stroke: 0.35pt + rgb("#c7d3e0"),
    inset: (x: 0.35em, y: 0.28em),
    align: (center, left),
    fill: (x, y) => if y == 0 { rgb("#e8f0f8") } else { white },
    table.header([Elemento], [Convención]),
    [Tipos], [PascalCase],
    [Funciones], [PascalCase],
    [Variables], [snake_case],
    [Constantes], [`k` + PascalCase],
    [Archivos], [snake_case],
    [Doc. C++], [Doxygen],
    [Doc. Python], [Docstring Google],
  )
][
  ```cpp
  /// @brief Computes F(n) with Binet's formula.
  /// @param n Index in [0, kMaxN].
  /// @return F(n) rounded to nearest integer.
  /// @note Uses long double arithmetic.
  [[nodiscard]] inline U64
  FibonacciClosed(U64 n) noexcept;
  ```
]

#v(0.3em)
- C++: no hay *docstrings*; se usan comentarios Doxygen `@brief`, `@param`, `@return`.
- Python: docstrings estilo Google con `Args`, `Returns`, `Raises` y type hints.

#v(0.35em)
#grid(columns: (1.15fr, 1fr), gutter: 1em)[
  ```python
  def read_rows() -> dict[str, list[Row]]:
      """Reads the benchmark CSV.

      Returns:
          Rows grouped by recurrence.
      """
  ```
][
  #text(size: 0.9em)[
    - `clang-format` aplica el estilo.
    - `clangd` usa `compile_commands.json`.
    - `xmake format` y `xmake clangd`.
  ]
]

= Verificación y resultados

== Verificación exacta para $n = 0, ..., 30$

#grid(columns: (1fr, 1.2fr), gutter: 1.2em)[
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
  #align(center)[
    #text(size: 1.5em, weight: "bold", fill: accent)[
      93 / 93 coincidencias
    ]
    #v(0.3em)
    Igualdad entera exacta después del redondeo.
  ]
]

#v(0.3em)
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

== Metodología del benchmark

#grid(columns: (1fr, 1fr), gutter: 1.3em)[
  #definition-box("Medición")[
    - `std::chrono::steady_clock`
    - Calentamiento + batching adaptativo hasta 5 ms
    - Mediana de tres pasadas
    - Entrada `volatile` y acumulador global para evitar optimizaciones
  ]
][
  #definition-box("Equipo")[
    - Intel Core i5-8265U
    - Linux, Clang 23.1.5
    - xmake 3.1.2, Typst 0.15.1
    - Compilación `release` con optimización
  ]
]

#v(0.3em)
#text(size: 0.9em)[
  Los tiempos absolutos dependen del equipo; el análisis se centra en tendencias y órdenes de magnitud.
]

== Fibonacci: tiempo vs $n$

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
    En $n = 30$: ~3.8–4.3 ms, ~16 ns y ~0.34 µs.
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
    align: center + horizon,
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
    - La iterativa es la más rápida para $n <= 30$.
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
    [4] R. Sedgewick y P. Flajolet, *An Introduction to the Analysis of Algorithms*, 2.ª ed., Addison-Wesley, 2013. \
    [5] Google, *Google C++ Style Guide*, 2026. https://google.github.io/styleguide/cppguide.html \
    [6] Google, *Google Python Style Guide*, 2026. https://google.github.io/styleguide/pyguide.html \
    [7] xmake, *A cross-platform build utility based on Lua*, 2026. https://xmake.io \
    [8] Typst GmbH, *Typst documentation*, 2026. https://typst.app/docs
  ]

  #v(1em)
  #align(center)[
    #text(size: 1.2em, weight: "bold", fill: accent)[¡Gracias!]
    #linebreak()
    #text(size: 0.9em)[Preguntas y comentarios]
  ]
]
