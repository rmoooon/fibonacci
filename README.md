# Funciones generatrices y análisis de recurrencias

Proyecto del curso **Análisis de Algoritmos** (Grupo 1). El informe explica el
método de las funciones generatrices ordinarias y lo aplica a tres recurrencias

- Fibonacci: `F(n) = F(n-1) + F(n-2)`
- `a(n) = 5a(n-1) - 6a(n-2)`
- `a(n) = 2a(n-1) + 1`

Cada recurrencia está implementada en C++ en tres versiones: recursiva,
iterativa y con fórmula cerrada. El programa comprueba que las tres coinciden
para `n = 0..30`, mide el tiempo de ejecución y genera `data/results.csv`.
Python con `uv` y matplotlib convierte el CSV en figuras SVG. Typst genera el
informe y Touying las diapositivas tipo Beamer.

## Integrantes

- Enao Vilca Roberto Carlos
- Montañez Pacco Roni Ezequiel
- Huaynasi Mamani Jose Luis
- Morales Tacca Luis Fernando
- Coloma Yujra Riki Santher
- Taipe Huanca Christian Luis

## Requisitos

- xmake 3.x
- Clang con soporte de módulos C++23
- Typst 0.15 o superior
- Touying 0.8.1, descargado por Typst
- uv
- Python 3.11 o superior, gestionado por uv

La configuración se probó con Clang 23.1.5, xmake 3.1.2, Typst 0.15.1 y
uv 0.13.15.

## Compilación y ejecución

```sh
# Compila el benchmark en C++
xmake

# Ejecuta el benchmark y regenera data/results.csv
xmake run tif_recurrences

# Genera las figuras SVG
xmake plots

# Flujo completo: benchmark, figuras, informe y diapositivas
xmake doc

# Compila solo las diapositivas
xmake slides
```

El informe queda en `build/TIF-Grupo1.pdf` y se copia a `TIF-Grupo1.pdf`. Las
diapositivas quedan en `build/TIF-Grupo1-Slides.pdf` y se copian a
`TIF-Grupo1-Slides.pdf`.

## Tareas disponibles

```sh
xmake bench     # compila y ejecuta el benchmark
xmake plots     # genera doc/figures/*.svg con uv y matplotlib
xmake doc       # benchmark, figuras, informe y diapositivas
xmake slides    # solo las diapositivas de Touying
xmake clangd    # genera compile_commands.json para clangd
xmake format    # aplica clang-format a las fuentes C++
```

## Estructura del proyecto

```text
TIF/
├── xmake.lua
├── src/
│   ├── recurrences.cppm      módulo C++23 con las nueve implementaciones
│   └── main.cpp              verificación, medición y exportación del CSV
├── scripts/
│   └── plot_times.py         script de uv para las figuras SVG
├── data/
│   └── results.csv           mediciones generadas
├── doc/
│   ├── main.typ              informe en español
│   ├── style.typ             diseño de página y bloques
│   ├── refs.bib              referencias
│   └── figures/              figuras SVG generadas
├── slides/
│   ├── main.typ              diapositivas Beamer con Touying
│   └── fonts/                Libron con licencia OFL
└── build/                    artefactos de compilación ignorados por Git
```

## Estilo de código

- Los nombres y la documentación de C++ siguen la Google C++ Style Guide:
  PascalCase para tipos y funciones, snake_case para variables y parámetros,
  prefijo `k` para constantes y comentarios Doxygen para la API del módulo.
- Python sigue PEP 8 y docstrings estilo Google con secciones en español:
  `Argumentos`, `Devuelve` y `Lanza`.
- Los comentarios Doxygen y los docstrings de Python están en español.
- `xmake format` aplica `clang-format` y `xmake clangd` genera la base de datos
  de compilación que usa clangd.

## Diseño de las diapositivas

Las diapositivas usan la tipografía **Libron** para el texto y **JetBrains Mono**
para el código. El tema es una versión personalizada de Metropolis con fondo
degradado, encabezados azul petróleo y detalles dorados. Se compilan con
`xmake slides` o con `xmake doc`, que pasan automáticamente la ruta de las
fuentes.

## Notas

- El código C++ usa `export module recurrences;`, `import std;`, `std::print`,
  `std::format`, `std::ranges`, `std::chrono`, `std::filesystem`, `constexpr`
  e inicializadores designados. Los módulos se activan con la regla
  `c++.build.modules` de xmake.
- En este entorno, Clang 23 con libstdc++ 16 necesita
  `-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0` para construir el módulo `std`. El
  benchmark no usa funciones fortificadas de libc.
- Los tiempos dependen del equipo. El informe analiza tendencias y órdenes de
  magnitud, no valores absolutos en nanosegundos.
- El informe, las diapositivas y las figuras están en español. Los mensajes,
  comentarios, docstrings y este README también están en español; los
  identificadores del código siguen las convenciones de Google.
