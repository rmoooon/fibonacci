<p align="center">
  <a href="https://isocpp.org/">
    <img src="https://img.shields.io/badge/C%2B%2B-23-00599C?logo=cplusplus&logoColor=white" alt="C++23">
  </a>
  <a href="https://xmake.io/">
    <img src="https://img.shields.io/badge/xmake-3.1.2-2E75B6" alt="xmake">
  </a>
  <a href="https://typst.app/">
    <img src="https://img.shields.io/badge/Typst-0.15.1-239DAD?logo=typst&logoColor=white" alt="Typst">
  </a>
  <a href="https://typst.app/universe/package/touying">
    <img src="https://img.shields.io/badge/Touying-0.8.1-1F4E5F" alt="Touying">
  </a>
</p>

<h1 align="center">Funciones generatrices y análisis de recurrencias</h1>

<p align="center">
  Informe, diapositivas y guía de exposición del curso
  <strong>Análisis de Algoritmos</strong> · Grupo 1
</p>

<p align="center">
  <a href="TIF-Grupo1.pdf">Informe PDF</a> ·
  <a href="TIF-Grupo1-Slides.pdf">Diapositivas PDF</a> ·
  <a href="TIF-Grupo1-Guia-Exposicion.pdf">Guía de exposición</a> ·
  <a href="doc/main.typ">Fuente del informe</a> ·
  <a href="slides/main.typ">Fuente de las diapositivas</a> ·
  <a href="doc/guia.typ">Fuente de la guía</a>
</p>

---

## Tabla de contenido

- [Descripción general](#descripción-general)
- [Vista previa](#vista-previa)
- [Entregables](#entregables)
- [Requisitos](#requisitos)
- [Inicio rápido](#inicio-rápido)
- [Tareas de xmake](#tareas-de-xmake)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Verificación y resultados](#verificación-y-resultados)
- [Estilo y documentación](#estilo-y-documentación)
- [Fuentes y licencias](#fuentes-y-licencias)
- [Autores](#autores)

---

## Descripción general

Este proyecto estudia el método de las funciones generatrices ordinarias y lo
aplica a tres recurrencias clásicas

- Fibonacci: `F(n) = F(n-1) + F(n-2)`
- `a(n) = 5a(n-1) - 6a(n-2)`
- `a(n) = 2a(n-1) + 1`

Cada recurrencia se implementa en C++ en tres versiones: recursiva, iterativa y
con fórmula cerrada. El programa verifica que las tres coinciden para
`n = 0..30`, mide el tiempo de ejecución y genera `data/results.csv`.

Las figuras se construyen con Python, matplotlib y `uv`. El informe se compone
con Typst y las diapositivas con Touying, usando una estética Beamer.

## Vista previa

<p align="center">
  <img src="doc/figures/time-fibonacci.svg" alt="Tiempo de Fibonacci frente a n" width="720">
</p>

## Entregables

| Documento | Archivo | Fuente |
|---|---|---|
| Informe | [TIF-Grupo1.pdf](TIF-Grupo1.pdf) | [doc/main.typ](doc/main.typ) |
| Diapositivas | [TIF-Grupo1-Slides.pdf](TIF-Grupo1-Slides.pdf) | [slides/main.typ](slides/main.typ) |
| Guía de exposición | [TIF-Grupo1-Guia-Exposicion.pdf](TIF-Grupo1-Guia-Exposicion.pdf) | [doc/guia.typ](doc/guia.typ) |
| Datos del benchmark | [data/results.csv](data/results.csv) | [src/main.cpp](src/main.cpp) |
| Figuras | [doc/figures](doc/figures) | [scripts/plot_times.py](scripts/plot_times.py) |

## Requisitos

| Herramienta | Versión usada | Enlace | Uso |
|---|---:|---|---|
| [xmake](https://xmake.io/) | 3.1.2 | [xmake.io](https://xmake.io/) | Compilación del benchmark |
| [Clang](https://clang.llvm.org/) | 23.1.5 | [clang.llvm.org](https://clang.llvm.org/) | C++23 y módulos |
| [Typst](https://typst.app/) | 0.15.1 | [typst.app](https://typst.app/) | Informe y diapositivas |
| [Touying](https://typst.app/universe/package/touying) | 0.8.1 | [Paquete Touying](https://typst.app/universe/package/touying) | Diapositivas Beamer |
| [uv](https://docs.astral.sh/uv/) | 0.13.15 | [docs.astral.sh/uv](https://docs.astral.sh/uv/) | Entorno de Python |
| [Python](https://www.python.org/) | 3.11 o superior | [python.org](https://www.python.org/) | Generación de figuras |
| [matplotlib](https://matplotlib.org/) | 3.9 o superior | [matplotlib.org](https://matplotlib.org/) | Figuras SVG |

La configuración se probó con esas versiones en Linux. Los enlaces apuntan a la
documentación oficial de cada herramienta.

## Inicio rápido

```sh
# Compila el benchmark
xmake

# Ejecuta el benchmark y regenera data/results.csv
xmake run tif_recurrences

# Genera las figuras
xmake plots

# Genera el informe, las diapositivas y la guía
xmake doc
```

Salidas principales

```text
TIF-Grupo1.pdf
TIF-Grupo1-Slides.pdf
TIF-Grupo1-Guia-Exposicion.pdf
```

## Tareas de xmake

| Comando | Descripción |
|---|---|
| `xmake` | Compila el benchmark |
| `xmake run tif_recurrences` | Ejecuta el benchmark y escribe el CSV |
| `xmake bench` | Compila y ejecuta el benchmark |
| `xmake plots` | Genera las figuras SVG con `uv` y matplotlib |
| `xmake doc` | Ejecuta todo el flujo y genera informe, diapositivas y guía |
| `xmake slides` | Compila solo las diapositivas |
| `xmake guide` | Compila solo la guía de exposición |
| `xmake clangd` | Genera `compile_commands.json` para clangd |
| `xmake format` | Aplica `clang-format` a las fuentes C++ |

## Estructura del proyecto

```text
TIF/
├── xmake.lua
├── src/
│   ├── recurrences.cppm      módulo C++23 con las nueve implementaciones
│   └── main.cpp              verificación, medición y exportación del CSV
├── scripts/
│   └── plot_times.py         figuras SVG con uv y matplotlib
├── data/
│   └── results.csv           mediciones generadas
├── doc/
│   ├── main.typ              informe en español
│   ├── style.typ             diseño de página y bloques
│   ├── refs.bib              referencias
│   ├── guia.typ              guía de exposición
│   └── figures/              figuras SVG
├── slides/
│   ├── main.typ              diapositivas Beamer con Touying
│   └── fonts/                Libron y licencia OFL
└── build/                    artefactos de compilación
```

## Verificación y resultados

El programa compara las tres implementaciones para cada valor de `n` entre 0 y
30

- 31 valores por recurrencia
- 3 recurrencias
- 93 comparaciones exactas
- 93 coincidencias

La verificación exige igualdad entera después del redondeo de las fórmulas
cerradas. Los tiempos se miden con `std::chrono::steady_clock`, mediana de tres
pasadas y batching adaptativo hasta acumular al menos 5 ms.

## Estilo y documentación

- C++ sigue las convenciones de nombres de la
  [Google C++ Style Guide](https://google.github.io/styleguide/cppguide.html):
  PascalCase para tipos y funciones, snake_case para variables y parámetros,
  prefijo `k` para constantes.
- La API del módulo usa comentarios Doxygen con `@brief`, `@param`, `@return`
  y `@note`.
- Python sigue [PEP 8](https://peps.python.org/pep-0008/) y docstrings estilo
  Google con secciones en español: `Argumentos`, `Devuelve` y `Lanza`.
- La guía de estilo de Python usada como referencia es la
  [Google Python Style Guide](https://google.github.io/styleguide/pyguide.html).
- `xmake format` usa [clang-format](https://clang.llvm.org/docs/ClangFormat.html).
- `xmake clangd` genera la base de datos que usa [clangd](https://clangd.llvm.org/).

## Fuentes y licencias

Las diapositivas usan **Libron** para el texto y **JetBrains Mono** para el
código. Libron se distribuye bajo la
[SIL Open Font License](https://openfontlicense.org/) y su licencia está en
[slides/fonts/OFL.txt](slides/fonts/OFL.txt).

El contenido del informe y de las diapositivas está en español. Los mensajes,
comentarios, docstrings y este README también están en español; los
identificadores del código siguen las convenciones de Google.

## Autores

- Enao Vilca Roberto Carlos
- Montañez Pacco Roni Ezequiel
- Huaynasi Mamani Jose Luis
- Morales Tacca Luis Fernando
- Coloma Yujra Riki Santher
- Taipe Huanca Christian Luis
