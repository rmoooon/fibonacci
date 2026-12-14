#import "style.typ": *

#set page(header: page-header, footer: page-footer)
#set heading(numbering: "1.1")
#set figure(supplement: [Figura])

// ---------------------------------------------------------------------------
// Datos experimentales
// ---------------------------------------------------------------------------

#let results = csv("/data/results.csv", row-type: dictionary)
#let rows(name) = results.filter(row => row.recurrence == name)
#let row(name, n) = rows(name).at(n)

#let group-int(value) = {
  let digits = str(value)
  let out = ""
  let count = 0
  for i in range(digits.len()) {
    let c = digits.at(digits.len() - 1 - i)
    if count > 0 and calc.rem(count, 3) == 0 {
      out = " " + out
    }
    out = c + out
    count += 1
  }
  out
}

#let fmt-time(value) = {
  let v = float(value)
  if v >= 1e6 {
    [#(calc.round(v / 1e6, digits: 3)) ms]
  } else if v >= 1e3 {
    [#(calc.round(v / 1e3, digits: 2)) µs]
  } else {
    [#(calc.round(v, digits: 2)) ns]
  }
}

#let ratio-text(recursive, iterative) = {
  let r = float(recursive) / float(iterative)
  if r >= 100 {
    group-int(int(calc.round(r, digits: 0))) + "×"
  } else {
    str(calc.round(r, digits: 1)) + "×"
  }
}

#let recurrence-label = (
  fibonacci: "Fibonacci",
  second: [$a_n = 5a_(n-1) - 6a_(n-2)$],
  third: [$a_n = 2a_(n-1) + 1$],
)

// ---------------------------------------------------------------------------
// Portada
// ---------------------------------------------------------------------------

#page(header: none, footer: none)[
  #v(1.2cm)
  #align(center)[
    #text(size: 11pt, tracking: 1.4pt, fill: luma(90))[ANÁLISIS DE ALGORITMOS]
    #v(0.25cm)
    #text(size: 10pt, fill: luma(110))[Unidad: Análisis de Algoritmos]
    #v(3.2cm)
    #line(length: 55%, stroke: 1.2pt + accent)
    #v(1.0cm)
    #text(size: 30pt, weight: "bold", fill: accent)[Funciones generatrices]
    #v(0.45cm)
    #text(size: 13.5pt, fill: luma(55))[
      Método, soluciones cerradas y análisis experimental
    ]
    #v(0.35cm)
    #text(size: 11pt, fill: luma(75))[
      Fibonacci · $a_n = 5a_(n-1) - 6a_(n-2)$ · $a_n = 2a_(n-1) + 1$
    ]
    #v(1.0cm)
    #line(length: 55%, stroke: 1.2pt + accent)
    #v(2.2cm)
    #text(size: 13pt, weight: "bold")[Grupo 1]
    #v(0.35cm)
    #text(size: 9.8pt, fill: luma(50))[
      Enao Vilca Roberto Carlos \
      Montañez Pacco Roni Ezequiel \
      Huaynasi Mamani Jose Luis \
      Morales Tacca Luis Fernando \
      Coloma Yujra Riki Santher \
      Taipe Huanca Christian Luis
    ]
    #v(0.55cm)
    #text(size: 10.5pt, fill: luma(70))[Diciembre de 2026]
  ]
  #v(1fr)
  #align(center)[
    #text(size: 8.5pt, fill: luma(120))[
      Informe de la unidad de Análisis de Algoritmos · Implementación en C++23
    ]
  ]
]

#pagebreak()
#counter(page).update(1)

#heading(numbering: none, outlined: false)[Índice]
#text(size: 9pt)[
  #outline(title: none, depth: 3, indent: 1.2em)
]

#v(0.35em)
#let manual-toc-line(title, target) = context {
  let page = counter(page).at(target).first()
  grid(
    columns: (auto, 1fr, 2.2em),
    align: (left, left, right),
    text(size: 9pt)[#title],
    box(width: 1fr, repeat[.]),
    text(size: 9pt)[#page],
  )
}
#manual-toc-line([Referencias], <refs>)
#manual-toc-line([Apéndice A. Verificación completa], <appendix-a>)
#manual-toc-line([Apéndice B. Código fuente], <appendix-b>)

#pagebreak()
#heading(numbering: none, outlined: false)[Lista de figuras]
#outline(title: none, target: figure.where(kind: image), depth: 1)

#v(0.8em)
#heading(numbering: none, outlined: false)[Lista de tablas]
#outline(title: none, target: figure.where(kind: table), depth: 1)

#pagebreak()

// ---------------------------------------------------------------------------
// Resumen
// ---------------------------------------------------------------------------

#heading(numbering: none, outlined: false)[Resumen]

Este informe estudia el método de las funciones generatrices y lo aplica a tres
recurrencias lineales: la sucesión de Fibonacci, la recurrencia homogénea de
segundo orden $a_n = 5a_(n-1) - 6a_(n-2)$ y la recurrencia no homogénea
$a_n = 2a_(n-1) + 1$. Para cada una se obtiene una función generatriz ordinaria,
se extrae el coeficiente $n$-ésimo mediante fracciones parciales y se deduce una
fórmula cerrada. Las tres fórmulas se implementan en C++23 junto con una versión
recursiva y una iterativa. El programa verifica las tres implementaciones para
$n = 0, 1, ..., 30$: las $93$ comparaciones coinciden exactamente. También se
mide el tiempo por llamada y se generan gráficas de tiempo contra $n$ en escala
logarítmica. Los resultados reproducen el comportamiento teórico: las versiones
recursivas de Fibonacci y de la segunda recurrencia crecen como $Theta(phi^n)$,
mientras que las versiones iterativas y cerradas son órdenes de magnitud más
rápidas para el rango estudiado. El código, los datos y las figuras se generan de
forma reproducible con xmake, `uv` y Typst.

#v(0.4em)
#text(weight: "bold")[Palabras clave:] funciones generatrices, recurrencias
lineales, Fibonacci, fórmula de Binet, C++23, análisis experimental.

#pagebreak()

// ---------------------------------------------------------------------------
// 1. Introducción
// ---------------------------------------------------------------------------

#heading[Introducción]

Las recurrencias aparecen de forma natural cuando se describe el costo de un
algoritmo recursivo, cuando se cuenta el número de estructuras combinatorias o
cuando se modela un proceso que depende de sus estados anteriores. Una
recurrencia define una sucesión por medio de una ecuación y de uno o varios
valores iniciales; el problema central consiste en obtener una expresión cerrada
que permita calcular el término $n$-ésimo sin recorrer todos los anteriores.

El método de las funciones generatrices transforma una sucesión
$(a_n)_(n >= 0)$ en una serie formal $A(x) = sum_(n >= 0) a_n x^n$. La recurrencia
se convierte entonces en una ecuación algebraica para $A(x)$. Al resolver esa
ecuación y expandir el resultado en fracciones simples se obtiene una combinación
de series geométricas, de las cuales se lee directamente la fórmula cerrada. Este
puente entre recurrencias y álgebra es una de las técnicas más útiles del
análisis de algoritmos @graham1994 @wilf1994.

#heading(level: 2)[Objetivos]

#set enum(numbering: "1.")
+ Explicar el método de las funciones generatrices para recurrencias lineales con
  coeficientes constantes.
+ Resolver con el método las recurrencias de Fibonacci,
  $a_n = 5a_(n-1) - 6a_(n-2)$ y $a_n = 2a_(n-1) + 1$.
+ Implementar cada recurrencia en versión recursiva, iterativa y con la fórmula
  cerrada, usando C++23 y módulos.
+ Verificar que las tres implementaciones coinciden para $n = 0, ..., 30$.
+ Medir el tiempo de ejecución y graficar tiempo contra $n$.
+ Interpretar los resultados experimentales a la luz de la complejidad teórica.

#heading(level: 2)[Alcance y convenciones]

El enunciado no fija las condiciones iniciales de las dos últimas recurrencias.
Para poder comparar las tres implementaciones se adoptan las condiciones más
simples que producen sucesiones no triviales (véase la @tab-conditions):

#table-figure(
  table(
    columns: (auto, auto, auto),
    ..table-style,
    table.header([Recurrencia], [Condiciones iniciales], [Fórmula cerrada]),
    [Fibonacci], [$F_0 = 0$, $F_1 = 1$], [$F_n = (phi^n - psi^n) / sqrt(5)$],
    [$a_n = 5a_(n-1) - 6a_(n-2)$], [$a_0 = 0$, $a_1 = 1$], [$a_n = 3^n - 2^n$],
    [$a_n = 2a_(n-1) + 1$], [$a_0 = 0$], [$a_n = 2^n - 1$],
  ),
  [Condiciones iniciales y fórmulas cerradas adoptadas.],
  "tab-conditions",
)

Las constantes de las fórmulas cerradas dependen de las condiciones iniciales;
el método es el mismo para cualquier otra elección. Todas las implementaciones
trabajan con enteros de 64 bits sin signo (`std::uint64_t`), suficientes para el
rango $0 <= n <= 30$. La verificación se realiza comparando los tres resultados
en cada $n$ y la medición se hace en un equipo de escritorio con Linux.

// ---------------------------------------------------------------------------
// 2. Marco teórico
// ---------------------------------------------------------------------------

#heading[Marco teórico: funciones generatrices]

#definition("Función generatriz ordinaria")[
  Dada una sucesión $(a_n)_(n >= 0)$, su función generatriz ordinaria es la serie
  formal
  $ A(x) = sum_(n=0)^infinity a_n x^n. $
  No es necesario interpretar $A(x)$ como una función analítica: para el método
  combinatorio basta con manipularla como una serie formal, aunque en los casos
  de este informe la serie converge en un entorno de $x = 0$.
]

#heading(level: 2)[Series básicas y operaciones]

Las siguientes identidades son las herramientas que se usan una y otra vez:

$ 1/(1 - x) = sum_(n=0)^infinity x^n, quad
  1/(1 - a x) = sum_(n=0)^infinity a^n x^n. $

Una presentación detallada de estas manipulaciones aparece en @rosen2019.

También se utilizan las operaciones lineales y el desplazamiento del índice:

$ sum_(n >= 0) (alpha a_n + beta b_n) x^n = alpha A(x) + beta B(x), $

$ sum_(n >= k) a_(n-k) x^n = x^k A(x). $

El producto de dos funciones generatrices corresponde a la convolución de las
sucesiones. Si $C(x) = A(x) B(x)$, entonces
$c_n = sum_(k=0)^n a_k b_(n-k)$. Esta propiedad permite resolver recurrencias
con términos no homogéneos cuando el término independiente es una sucesión
conocida.

#heading(level: 2)[Método general]

#result("Pasos del método")[
  #set enum(numbering: "1.")
  + Definir $A(x) = sum_(n >= 0) a_n x^n$.
  + Multiplicar la recurrencia por $x^n$ y sumar sobre todos los índices para los
    cuales es válida.
  + Expresar cada suma en términos de $A(x)$, usando las condiciones iniciales
    para los primeros términos.
  + Resolver la ecuación algebraica resultante para $A(x)$.
  + Descomponer $A(x)$ en fracciones simples y expandir cada fracción como una
    serie geométrica.
  + Identificar el coeficiente de $x^n$ para obtener la fórmula cerrada.
]

Para una recurrencia lineal homogénea de orden $k$,
$ a_n = c_1 a_(n-1) + c_2 a_(n-2) + dots.c + c_k a_(n-k), $
el denominador de $A(x)$ es $1 - c_1 x - dots.c - c_k x^k$. Sus raíces se
relacionan con las raíces del polinomio característico
$r^k - c_1 r^(k-1) - dots.c - c_k = 0$. Si las raíces $r_1, ..., r_k$ son
distintas, la solución tiene la forma
$ a_n = C_1 r_1^n + C_2 r_2^n + dots.c + C_k r_k^n, $
y las constantes $C_i$ se determinan con las condiciones iniciales. Si hay
raíces repetidas aparecen factores polinomiales en $n$, pero en este informe
todas las raíces relevantes son distintas.

#pagebreak()
#heading(level: 2)[Del denominador a la fórmula cerrada]

La @tab-gf resume las funciones generatrices que aparecen en las tres
resoluciones:

#table-figure(
  table(
    columns: (auto, auto),
    ..table-style,
    table.header([Sucesión], [Función generatriz]),
    [$1, 1, 1, ...$], [$1/(1 - x)$],
    [$1, a, a^2, ...$], [$1/(1 - a x)$],
    [$0, 1, 1, 2, 3, 5, ...$], [$x/(1 - x - x^2)$],
    [$0, 1, 5, 19, 65, ...$], [$x/(1 - 5x + 6x^2)$],
    [$0, 1, 3, 7, 15, ...$], [$x/((1 - x)(1 - 2x))$],
  ),
  [Funciones generatrices de las sucesiones utilizadas.],
  "tab-gf",
)

// ---------------------------------------------------------------------------
// 3. Resolución de las recurrencias
// ---------------------------------------------------------------------------

#heading[Resolución de las tres recurrencias]

#heading(level: 2)[Fibonacci]

La sucesión de Fibonacci está definida por
$ F_0 = 0, quad F_1 = 1, quad F_n = F_(n-1) + F_(n-2) quad (n >= 2). $

Sea $A(x) = sum_(n >= 0) F_n x^n$. Multiplicando la recurrencia por $x^n$ y
sumando desde $n = 2$:

$ A(x) = F_0 + F_1 x + sum_(n=2)^infinity (F_(n-1) + F_(n-2)) x^n. $

Las dos sumas se expresan en términos de $A(x)$:
$ sum_(n >= 2) F_(n-1) x^n = x (A(x) - F_0) = x A(x), $
$ sum_(n >= 2) F_(n-2) x^n = x^2 A(x). $

Por lo tanto,
$ A(x) = x + x A(x) + x^2 A(x), $
es decir,
$ A(x) = x/(1 - x - x^2). $

El denominador se factoriza usando las raíces
$phi = (1 + sqrt(5))/2$ y $psi = (1 - sqrt(5))/2$:
$ 1 - x - x^2 = (1 - phi x)(1 - psi x). $
Al descomponer en fracciones simples,
$ x/((1 - phi x)(1 - psi x))
  = 1/sqrt(5) (1/(1 - phi x) - 1/(1 - psi x)). $
Como $1/(1 - phi x) = sum_(n >= 0) phi^n x^n$ y
$1/(1 - psi x) = sum_(n >= 0) psi^n x^n$, se obtiene la fórmula de Binet:

$ F_n = (phi^n - psi^n)/sqrt(5). $

#theorem("Verificación de la fórmula de Binet")[
  Los números $phi$ y $psi$ satisfacen $r^2 = r + 1$. Por lo tanto,
  $phi^n = phi^(n-1) + phi^(n-2)$ y $psi^n = psi^(n-1) + psi^(n-2)$ para
  $n >= 2$. Cualquier combinación lineal de ambas sucesiones satisface la
  recurrencia de Fibonacci. Para $n = 0$ la fórmula da
  $(1 - 1)/sqrt(5) = 0$ y para $n = 1$ da
  $(phi - psi)/sqrt(5) = 1$. Por unicidad de la solución, la fórmula es válida
  para todo $n >= 0$.
]

Con $n = 30$ se obtiene $F_30 = 832\,040$.

#heading(level: 2)[La recurrencia $a_n = 5a_(n-1) - 6a_(n-2)$]

Se adoptan $a_0 = 0$ y $a_1 = 1$. Sea
$A(x) = sum_(n >= 0) a_n x^n$. Para $n >= 2$:

$ A(x) = a_0 + a_1 x + sum_(n=2)^infinity (5a_(n-1) - 6a_(n-2)) x^n. $

Usando las mismas manipulaciones que en Fibonacci,
$ sum_(n >= 2) a_(n-1) x^n = x A(x), quad
  sum_(n >= 2) a_(n-2) x^n = x^2 A(x). $

Entonces
$ A(x) = x + 5x A(x) - 6x^2 A(x), $
de donde
$ A(x)(1 - 5x + 6x^2) = x, $
y por lo tanto
$ A(x) = x/(1 - 5x + 6x^2) = x/((1 - 2x)(1 - 3x)). $

Las raíces del denominador son $2$ y $3$. La descomposición en fracciones
simples es
$ x/((1 - 2x)(1 - 3x)) = 1/(1 - 3x) - 1/(1 - 2x). $
Expandiendo cada término,
$ A(x) = sum_(n >= 0) 3^n x^n - sum_(n >= 0) 2^n x^n, $
por lo que

$ a_n = 3^n - 2^n. $

En general, para condiciones iniciales arbitrarias $a_0, a_1$, la solución es
$ a_n = C 2^n + D 3^n$, con $C = 3a_0 - a_1$ y $D = a_1 - 2a_0$. Con los
valores elegidos, $C = -1$ y $D = 1$, que coincide con la fórmula anterior. Para
$n = 30$: $a_30 = 205\,890\,058\,352\,825$.

#heading(level: 2)[La recurrencia $a_n = 2a_(n-1) + 1$]

Se adopta $a_0 = 0$. Esta recurrencia es no homogénea, pero puede resolverse
directamente con funciones generatrices. Sea $A(x) = sum_(n >= 0) a_n x^n$.
Para $n >= 1$,

$ A(x) = a_0 + sum_(n=1)^infinity (2a_(n-1) + 1) x^n
       = 2x A(x) + sum_(n=1)^infinity x^n. $

Como $sum_(n >= 1) x^n = x/(1 - x)$,
$ A(x)(1 - 2x) = x/(1 - x), $
y entonces
$ A(x) = x/((1 - x)(1 - 2x)) = 1/(1 - 2x) - 1/(1 - x). $

Por lo tanto,
$ a_n = 2^n - 1. $

La misma fórmula se obtiene con el cambio $b_n = a_n + 1$: la recurrencia se
convierte en $b_n = 2b_(n-1)$ con $b_0 = 1$, de donde $b_n = 2^n$ y
$a_n = 2^n - 1$. Para $n = 30$: $a_30 = 1\,073\,741\,823$.

#heading(level: 2)[Resumen de las soluciones]

#table-figure(
  table(
    columns: (auto, auto, auto, auto),
    ..table-style,
    table.header(
      [Recurrencia],
      [Polinomio característico],
      [Raíces],
      [Fórmula cerrada],
    ),
    [Fibonacci], [$r^2 - r - 1 = 0$], [$phi, psi$],
    [$F_n = (phi^n - psi^n)/sqrt(5)$],
    [$a_n = 5a_(n-1) - 6a_(n-2)$], [$r^2 - 5r + 6 = 0$], [$2, 3$],
    [$a_n = 3^n - 2^n$],
    [$a_n = 2a_(n-1) + 1$], [$r - 2 = 0$ (homogénea)], [$2$],
    [$a_n = 2^n - 1$],
  ),
  [Polinomios característicos, raíces y fórmulas cerradas.],
  "tab-roots",
)

// ---------------------------------------------------------------------------
// 4. Implementación
// ---------------------------------------------------------------------------

#heading[Implementación en C++23]

#heading(level: 2)[Estructura del proyecto]

El proyecto se organiza para separar el código, los datos experimentales y el
informe:

```text
TIF/
├── xmake.lua
├── src/
│   ├── recurrences.cppm      módulo con las nueve implementaciones
│   └── main.cpp              verificación, medición y exportación CSV
├── scripts/
│   └── plot_times.py         gráficas con uv + matplotlib
├── data/
│   └── results.csv           datos generados por el benchmark
├── doc/
│   ├── main.typ              informe
│   ├── style.typ             plantilla y bloques
│   ├── refs.bib              referencias
│   └── figures/              figuras SVG
└── build/                    artefactos de compilación
```

El archivo `xmake.lua` activa C++23, los módulos y el compilador Clang
@xmake2026. La parte central es:

```lua
set_languages("c++23")
set_defaultmode("release")

target("tif_recurrences")
    set_kind("binary")
    set_toolchains("clang")
    add_files("src/recurrences.cppm", "src/main.cpp")
    add_rules("c++.build.modules")
    set_policy("build.c++.modules", true)
```

La regla `c++.build.modules` hace que xmake analice las dependencias de los
módulos, compile las interfaces y enlace las unidades de forma automática. En
esta máquina también fue necesario desactivar `FORTIFY_SOURCE` al construir el
módulo `std` con Clang 23 y libstdc++ 16; el benchmark no usa funciones
fortificadas, por lo que la medida no se ve afectada.

#heading(level: 2)[El módulo de recurrencias]

El módulo `recurrences` exporta las nueve funciones y las constantes del rango
de trabajo. La declaración inicial es:

```cpp
export module recurrences;

import std;

export namespace tif {
    using U64 = std::uint64_t;
    inline constexpr std::size_t kMaxN = 30;
    inline constexpr std::size_t kCount = kMaxN + 1;
```

#heading(level: 2)[Versiones recursivas]

Las tres versiones recursivas son traducciones directas de las recurrencias. No
se usa memoización: el objetivo es observar el costo real del árbol de llamadas.

```cpp
[[nodiscard]] constexpr U64 FibonacciRecursive(U64 n) noexcept {
    if (n < 2) return n;
    return FibonacciRecursive(n - 1) + FibonacciRecursive(n - 2);
}

[[nodiscard]] constexpr U64 SecondRecursive(U64 n) noexcept {
    if (n == 0) return 0;
    if (n == 1) return 1;
    return 5 * SecondRecursive(n - 1) - 6 * SecondRecursive(n - 2);
}

[[nodiscard]] constexpr U64 ThirdRecursive(U64 n) noexcept {
    return n == 0 ? 0 : 2 * ThirdRecursive(n - 1) + 1;
}
```

#heading(level: 2)[Versiones iterativas]

Las versiones iterativas mantienen únicamente los dos últimos valores (o el
último, en la tercera recurrencia), por lo que usan memoria constante.

```cpp
[[nodiscard]] constexpr U64 FibonacciIterative(U64 n) noexcept {
    U64 previous = 0, current = 1;
    for (U64 i = 0; i < n; ++i) {
        const U64 next = previous + current;
        previous = current;
        current = next;
    }
    return previous;
}

[[nodiscard]] constexpr U64 SecondIterative(U64 n) noexcept {
    U64 previous = 0, current = 1;
    for (U64 i = 2; i <= n; ++i) {
        const U64 next = 5 * current - 6 * previous;
        previous = current;
        current = next;
    }
    return n == 0 ? 0 : current;
}

[[nodiscard]] constexpr U64 ThirdIterative(U64 n) noexcept {
    U64 value = 0;
    for (U64 i = 0; i < n; ++i) value = 2 * value + 1;
    return value;
}
```

#heading(level: 2)[Fórmulas cerradas]

Las fórmulas cerradas usan `long double` y redondeo al entero más cercano. En
x86-64, `long double` tiene 64 bits de mantisa, suficientes para representar con
exactitud los enteros que aparecen hasta $n = 30$.

```cpp
[[nodiscard]] inline U64 FibonacciClosed(U64 n) noexcept {
    constexpr long double kSqrt5 =
        2.2360679774997896964091736687312762354406183596115257242708972454L;
    constexpr long double kPhi = (1.0L + kSqrt5) / 2.0L;
    constexpr long double kPsi = (1.0L - kSqrt5) / 2.0L;
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(
        std::llround((std::pow(kPhi, x) - std::pow(kPsi, x)) / kSqrt5));
}

[[nodiscard]] inline U64 SecondClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(
        std::llround(std::pow(3.0L, x) - std::pow(2.0L, x)));
}

[[nodiscard]] inline U64 ThirdClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(std::llround(std::pow(2.0L, x))) - 1;
}
```

#heading(level: 2)[Medición del tiempo]

La medición evita que el compilador elimine las llamadas. Para cada $n$ y cada
método se ejecuta un calentamiento y luego se duplica el número de iteraciones
hasta acumular al menos 5 ms. Se toma la mediana de tres pasadas. El núcleo es:

```cpp
template <typename Function>
double MeasureOnce(Function function, U64 n) {
    volatile U64 input = n;
    auto run = [&](U64 iterations) -> double {
        const auto start = std::chrono::steady_clock::now();
        U64 accumulator = 0;
        for (U64 i = 0; i < iterations; ++i) {
            accumulator ^= function(input);
        }
        g_sink ^= accumulator;
        const auto stop = std::chrono::steady_clock::now();
        return std::chrono::duration<double, std::nano>(stop - start).count();
    };
    (void)run(1);  // Warm-up.
    // ... adaptive doubling ...
}
```

La entrada `volatile` y el acumulador volátil global impiden que el compilador
elimine el trabajo medido. No se usan barreras `asm`, de modo que el código es
más simple y portable. El programa escribe `data/results.csv` con los valores y
los tiempos; las gráficas se generan después con Python.

#heading(level: 2)[Características de C++23 utilizadas]

El proyecto aprovecha las siguientes características de C++23
@cppreference2026:

- Módulos: `export module recurrences;` e `import std;` en lugar de cabeceras.
- `std::print` y `std::println` para la salida formateada.
- `std::format` para construir las filas del CSV.
- `std::ranges::sort` para ordenar las muestras de tiempo.
- `std::chrono::steady_clock` para medir intervalos.
- `constexpr`, `[[nodiscard]]` y `noexcept` en el módulo.
- `std::filesystem` para crear el directorio de datos.
- `std::array` y `std::string_view` para las estructuras del benchmark.
- Inicializadores designados para construir las series experimentales.

El código completo del módulo se incluye en el apéndice B. El `main.cpp`
coordina la evaluación, la escritura del CSV y el resumen por consola.

#heading(level: 2)[Convenciones de código y documentación]

El proyecto adopta las convenciones de nomenclatura y documentación de la
Google C++ Style Guide @googlecpp2026 y de la Google Python Style Guide
@googlepython2026. La @tab-conventions resume las reglas aplicadas.

#table-figure(
  table(
    columns: (auto, auto, auto),
    ..table-style,
    table.header([Elemento], [Convención], [Ejemplo]),
    [Tipos y clases], [PascalCase], [`Series`],
    [Funciones C++], [PascalCase], [`FibonacciRecursive`],
    [Variables y parámetros], [snake_case], [`previous_value`],
    [Constantes], [`k` + PascalCase], [`kMaxN`],
    [Campos de struct], [snake_case], [`time_recursive`],
    [Archivos], [snake_case], [`plot_times.py`],
    [Documentación C++], [Doxygen], [`/// @brief ...`],
    [Documentación Python], [Docstring estilo Google], [`"""... Argumentos: ..."""`],
  ),
  [Convenciones de nomenclatura y documentación.],
  "tab-conventions",
)

En C++ no existen *docstrings* como en Python. Para documentar la API se usan
comentarios Doxygen con `@brief`, `@param`, `@return` y `@note`; cada función
exportada del módulo tiene su bloque correspondiente. En Python, el script de
gráficas usa *docstrings* estilo Google con secciones `Argumentos`, `Devuelve`
y `Lanza`, además de anotaciones de tipo.

La nomenclatura sigue Google C++ Style: tipos y funciones en PascalCase,
variables y parámetros en snake_case, constantes con prefijo `k` y miembros de
struct en snake_case. El formateo se aplica con `clang-format`, y `clangd` usa
la base de datos generada por `xmake clangd`.

// ---------------------------------------------------------------------------
// 5. Verificación
// ---------------------------------------------------------------------------

#heading[Verificación de las implementaciones]

El programa calcula, para cada $n in {0, ..., 30}$, el valor de las tres
implementaciones y comprueba la igualdad exacta con enteros:

```cpp
s.match[n] = s.recursive[n] == s.iterative[n]
          and s.iterative[n] == s.closed[n];
```

La @tab-verification resume el resultado. Las columnas "Valores" y
"Coincidencias" se calculan a partir del CSV generado por el programa.

#let summary-rows = (
  ("Fibonacci", "fibonacci"),
  ([$5a_(n-1) - 6a_(n-2)$], "second"),
  ([$2a_(n-1) + 1$], "third"),
).map(pair => {
  let (label, name) = pair
  let rs = rows(name)
  let matches = rs.filter(r => r.match == "true").len()
  (label, [0–30], [#rs.len()], [#matches], if matches == rs.len() [✓] else [✗])
}).flatten()

#table-figure(
  tight-table(
    columns: (auto, auto, auto, auto, auto),
    header: ([Recurrencia], [$n$], [Valores], [Coincidencias], [Estado]),
    rows: summary-rows,
  ),
  [Resumen de la verificación para $n = 0, ..., 30$.],
  "tab-verification",
)

#v(0.3em)
#text(size: 9pt, style: "italic")[
  Total: 93 comparaciones, 93 coincidencias exactas. El programa imprime
  `Coincidencias: 93/93` al finalizar.
]

#heading(level: 2)[Valores de las sucesiones]

La @tab-values muestra los primeros valores. Las tres implementaciones producen
exactamente el mismo número en cada fila; por eso se muestra un solo valor por
sucesión.

#let sample-rows = range(0, 11).map(n => {
  let f = row("fibonacci", n)
  let s = row("second", n)
  let t = row("third", n)
  ([#n], [#f.recursive], [#s.recursive], [#t.recursive])
}).flatten()

#table-figure(
  tight-table(
    columns: (auto, auto, auto, auto),
    header: ([$n$], [$F_n$], [$a_n = 3^n - 2^n$], [$a_n = 2^n - 1$]),
    rows: sample-rows,
  ),
  [Primeros valores de las tres sucesiones.],
  "tab-values",
)

#heading(level: 2)[Precisión numérica de las fórmulas cerradas]

La fórmula de Binet contiene una resta de dos potencias. Para $n$ grande, la
diferencia relativa entre $phi^n$ y $psi^n$ aumenta, pero en el rango estudiado
no hay pérdida apreciable: $|psi| < 1$, así que $psi^n$ tiende a cero. El valor
calculado con `long double` se redondea con `std::llround`. Para la segunda
recurrencia, $3^30 approx 2.06 times 10^(14)$, muy por debajo de la capacidad
exacta de la mantisa de 64 bits; para la tercera, $2^30$ es aún menor.

La verificación no se basa en una tolerancia: se exige igualdad entera exacta
después del redondeo. Las 93 comparaciones pasan, lo que confirma que la
precisión es suficiente para $0 <= n <= 30$. Si se extendiera el rango, habría
que usar enteros de 128 bits o aritmética de precisión arbitraria, y posiblemente
una fórmula de exponenciación entera en lugar de `std::pow`.

// ---------------------------------------------------------------------------
// 6. Resultados experimentales
// ---------------------------------------------------------------------------

#heading[Resultados experimentales]

#heading(level: 2)[Metodología]

Las mediciones se realizaron en un Intel Core i5-8265U (4 núcleos, 8 hilos) con
Linux, Clang 23.1.5, xmake 3.1.2 y Typst 0.15.1. El binario se compiló en modo
`release` con optimización del compilador. Para cada par (recurrencia, método,
$n$) se hicieron tres mediciones y se reportó la mediana. Cada medición ejecuta
la función repetidamente hasta acumular al menos 5 ms, de modo que el costo del
reloj sea despreciable.

Los tiempos absolutos dependen de la máquina, la frecuencia del procesador, el
estado de la caché y la carga del sistema. Por eso el análisis se centra en las
tendencias y en las diferencias de orden de magnitud, no en el valor exacto de
cada nanosegundo. Los datos completos están en `data/results.csv` y las figuras
se generan con `uv run scripts/plot_times.py`, y el informe se compone con
Typst @typst2026.

#heading(level: 2)[Fibonacci]

#figure(
  image("figures/time-fibonacci.svg", width: 100%),
  caption: [
    Tiempo por llamada para Fibonacci. La escala vertical es logarítmica: la
    recta de la versión recursiva indica crecimiento exponencial; las versiones
    iterativa y cerrada se mantienen casi constantes.
  ],
) <fig-fibonacci>

La versión recursiva tarda aproximadamente 3.0 ms en $n = 30$, frente a unos
9 ns de la iterativa y 0.61 µs de la cerrada. La recta de la recursiva tiene
pendiente $log_10(phi) approx 0.209$ por unidad de $n$, consistente con
$T(n) = Theta(phi^n)$. La versión iterativa es la más rápida en este rango; la
fórmula cerrada, aunque es $O(1)$ en operaciones matemáticas, paga el costo de
`powl` y resulta decenas de veces más lenta que la iterativa para $n = 30$.

#heading(level: 2)[La recurrencia $a_n = 5a_(n-1) - 6a_(n-2)$]

#figure(
  image("figures/time-second.svg", width: 100%),
  caption: [
    Tiempo por llamada para $a_n = 5a_(n-1) - 6a_(n-2)$. El árbol de llamadas
    es el mismo que el de Fibonacci, por lo que la versión recursiva también
    crece como $phi^n$.
  ],
) <fig-second>

La forma de la curva recursiva es muy parecida a la de Fibonacci: ambos árboles
tienen la misma estructura de ramificación. La diferencia de tiempos (unos
4.2 ms frente a 3.0 ms en $n = 30$) se explica por el mayor costo aritmético de
las multiplicaciones por 5 y 6 y por el tamaño de los valores intermedios. La
iterativa tarda unos 16 ns y la cerrada unos 0.34 µs.

#heading(level: 2)[La recurrencia $a_n = 2a_(n-1) + 1$]

#figure(
  image("figures/time-third.svg", width: 100%),
  caption: [
    Tiempo por llamada para $a_n = 2a_(n-1) + 1$. La versión recursiva tiene una
    sola llamada por nivel, por lo que su costo es lineal y no exponencial.
  ],
) <fig-third>

Aquí la versión recursiva solo hace una llamada por nivel: su costo es
$Theta(n)$ y el tiempo a $n = 30$ es de unos 48 ns. La iterativa tarda unos
5 ns y la cerrada unos 54 ns. La fórmula cerrada vuelve a ser más lenta que la iterativa
debido a `powl`, pero la diferencia es pequeña porque el valor es de 32 bits y el
cálculo es más barato.

#heading(level: 2)[Comparación de las versiones recursivas]

#figure(
  image("figures/time-recursive.svg", width: 100%),
  caption: [
    Comparación directa de las tres versiones recursivas en escala
    logarítmica. Fibonacci y la segunda recurrencia siguen la misma tendencia
    exponencial; la tercera crece linealmente.
  ],
) <fig-recursivas>

La figura confirma que las dos recurrencias de segundo orden tienen un costo
exponencial, mientras que la recurrencia con una sola llamada recursiva es
lineal. Este contraste es el resultado central del análisis experimental.

#heading(level: 2)[Tiempos en $n = 30$]

#let time-rows = (
  ("Fibonacci", "fibonacci"),
  ([$5a_(n-1) - 6a_(n-2)$], "second"),
  ([$2a_(n-1) + 1$], "third"),
).map(pair => {
  let (label, name) = pair
  let r = row(name, 30)
  (
    label,
    [#group-int(int(r.recursive))],
    fmt-time(r.time_recursive_ns),
    fmt-time(r.time_iterative_ns),
    fmt-time(r.time_closed_ns),
    ratio-text(r.time_recursive_ns, r.time_iterative_ns),
  )
}).flatten()

La @tab-times compara los tiempos en el extremo superior del rango estudiado.

#table-figure(
  tight-table(
    columns: (auto, auto, auto, auto, auto, auto),
    header: (
      [Recurrencia],
      [Valor en $n = 30$],
      [Recursiva],
      [Iterativa],
      [Cerrada],
      [Rec./iter.],
    ),
    rows: time-rows,
  ),
  [Tiempos por llamada en $n = 30$, mediana de tres pasadas.],
  "tab-times",
)

#v(0.3em)
#text(size: 9pt, style: "italic")[
  Tiempos por llamada, mediana de tres pasadas. La última columna es el factor
  de aceleración de la versión iterativa respecto de la recursiva.
]

#heading(level: 2)[Discusión]

Los resultados experimentales coinciden con el análisis teórico. Las versiones
recursivas de Fibonacci y de la segunda recurrencia realizan
$2F_(n+1) - 1$ llamadas; para $n = 30$ son $2\,692\,537$ llamadas. La versión
recursiva de la tercera recurrencia realiza $n + 1 = 31$ llamadas. Esa diferencia
de órdenes de magnitud explica por qué las curvas de las figuras 1 y 2 crecen
tanto, mientras que la de la figura 3 se mantiene baja.

La fórmula cerrada merece una observación. Desde el punto de vista matemático es
$O(1)$: se evalúa con un número fijo de operaciones. Sin embargo, la
implementación con `std::pow` sobre `long double` tiene un costo considerable
(cientos de nanosegundos). Para $n = 30$, la versión iterativa es más rápida que
la cerrada en las tres recurrencias. Si se necesitara evaluar muchos valores de
$n$, convendría usar exponenciación rápida con enteros, o la fórmula de duplicación
de Fibonacci, que calcula $F_n$ en $O(log n)$ multiplicaciones enteras.

También hay que considerar la memoria. La recursión usa $Theta(n)$ marcos de
pila; la iteración y la fórmula cerrada usan $Theta(1)$ memoria adicional. Para
$n = 30$ la pila no es un problema, pero para valores grandes la versión
recursiva podría desbordarla.

// ---------------------------------------------------------------------------
// 7. Complejidad
// ---------------------------------------------------------------------------

#heading[Complejidad computacional]

La @tab-complexity resume el costo temporal y espacial de las nueve
implementaciones.

#table-figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    ..table-style,
    table.header(
      [Recurrencia],
      [Método],
      [Tiempo],
      [Espacio],
      [Llamadas en $n = 30$],
    ),
    table.cell(rowspan: 3)[Fibonacci],
    [Recursiva], [$Theta(phi^n)$], [$Theta(n)$], [2 692 537],
    [Iterativa], [$Theta(n)$], [$Theta(1)$], [—],
    [Cerrada], [$O(1)$], [$Theta(1)$], [—],
    table.cell(rowspan: 3)[$5a_(n-1) - 6a_(n-2)$],
    [Recursiva], [$Theta(phi^n)$], [$Theta(n)$], [2 692 537],
    [Iterativa], [$Theta(n)$], [$Theta(1)$], [—],
    [Cerrada], [$O(1)$], [$Theta(1)$], [—],
    table.cell(rowspan: 3)[$2a_(n-1) + 1$],
    [Recursiva], [$Theta(n)$], [$Theta(n)$], [31],
    [Iterativa], [$Theta(n)$], [$Theta(1)$], [—],
    [Cerrada], [$O(1)$], [$Theta(1)$], [—],
  ),
  [Complejidad temporal y espacial de las implementaciones.],
  "tab-complexity",
)

#v(0.3em)
#text(size: 9pt, style: "italic")[
  $O(1)$ se refiere al número de operaciones matemáticas; el costo real de
  `std::pow` sobre `long double` es el que muestran las mediciones.
]

El número de llamadas de las dos primeras recurrencias se obtiene de
$T(0) = T(1) = 1$ y $T(n) = 1 + T(n-1) + T(n-2)$, cuya solución es
$T(n) = 2F_(n+1) - 1$. Para la tercera, $T(n) = T(n-1) + 1 = n + 1$. La
coincidencia entre estos conteos y las curvas de tiempo respalda la
interpretación de los datos. El análisis de complejidad sigue el enfoque de
@sedgewick2013.

// ---------------------------------------------------------------------------
// 8. Conclusiones
// ---------------------------------------------------------------------------

#heading[Conclusiones]

El método de las funciones generatrices permitió obtener de forma sistemática
las fórmulas cerradas de las tres recurrencias. La función generatriz convierte
la recurrencia en una ecuación algebraica; las fracciones parciales y las series
geométricas hacen el resto. Las soluciones obtenidas son
$F_n = (phi^n - psi^n)/sqrt(5)$, $a_n = 3^n - 2^n$ y $a_n = 2^n - 1$.

Las tres implementaciones en C++23 coinciden exactamente para $n = 0, ..., 30$:
se realizaron 93 comparaciones y todas pasaron. La verificación incluye la
fórmula cerrada con `long double`, lo que confirma que la precisión numérica es
suficiente en este rango.

El análisis experimental muestra que la recursión directa es adecuada para
recurrencias con una sola llamada, pero es exponencial para las de segundo orden.
La versión iterativa es la más conveniente para $n$ pequeños y medianos, mientras
que la fórmula cerrada no siempre es la más rápida debido al costo de `std::pow`.
La elección depende del rango de $n$, de la precisión requerida y del costo de
las operaciones disponibles.

Como trabajo futuro se pueden explorar la exponenciación rápida, la fórmula de
duplicación de Fibonacci, la exponenciación de matrices, la aritmética de
precisión arbitraria y la medición con `perf` o contadores de hardware. También
sería interesante repetir el experimento con varios compiladores y arquitecturas
para separar el efecto del algoritmo del efecto de la implementación.

// ---------------------------------------------------------------------------
// Referencias
// ---------------------------------------------------------------------------

#pagebreak()
#heading(numbering: none, outlined: false)[Referencias] <refs>
#bibliography("refs.bib", style: "ieee", title: none)

// ---------------------------------------------------------------------------
// Apéndices
// ---------------------------------------------------------------------------

#pagebreak()
#heading(numbering: none, outlined: false)[Apéndice A. Verificación completa] <appendix-a>

Las tablas de este apéndice contienen las 31 filas de cada recurrencia. La
columna "✓" indica que las tres implementaciones produjeron el mismo valor.

#let verification-table(name) = {
  let rs = rows(name)
  table(
    columns: (auto, 1fr, 1fr, 1fr, auto),
    ..table-style,
    table.header(repeat: true, [$n$], [Recursiva], [Iterativa], [Cerrada], [✓]),
    ..rs.map(r => (
      [#r.n],
      [#group-int(int(r.recursive))],
      [#group-int(int(r.iterative))],
      [#group-int(int(r.closed))],
      if r.match == "true" [✓] else [✗],
    )).flatten(),
  )
}

#heading(level: 2, numbering: none, outlined: false)[A.1 Fibonacci]
#table-figure(
  text(size: 8pt)[#verification-table("fibonacci")],
  [Verificación completa de Fibonacci ($n = 0, ..., 30$).],
  "tab-a1",
)

#pagebreak()
#heading(level: 2, numbering: none, outlined: false)[A.2 $a_n = 5a_(n-1) - 6a_(n-2)$]
#table-figure(
  text(size: 8pt)[#verification-table("second")],
  [Verificación completa de $a_n = 5a_(n-1) - 6a_(n-2)$ ($n = 0, ..., 30$).],
  "tab-a2",
)

#pagebreak()
#heading(level: 2, numbering: none, outlined: false)[A.3 $a_n = 2a_(n-1) + 1$]
#table-figure(
  text(size: 8pt)[#verification-table("third")],
  [Verificación completa de $a_n = 2a_(n-1) + 1$ ($n = 0, ..., 30$).],
  "tab-a3",
)

#pagebreak()
#heading(numbering: none, outlined: false)[Apéndice B. Código fuente] <appendix-b>

#heading(level: 2, numbering: none, outlined: false)[B.1 Módulo `recurrences.cppm`]
#[
  #show raw: set text(size: 7.0pt)
  #raw(read("/src/recurrences.cppm"), lang: "cpp", block: true)
]
