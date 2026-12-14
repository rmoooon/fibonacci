# Generating Functions and Recurrence Analysis

Course project for **Análisis de Algoritmos** (Group 1). The report explains the
ordinary generating function method and applies it to three recurrences:

- Fibonacci: `F(n) = F(n-1) + F(n-2)`
- `a(n) = 5a(n-1) - 6a(n-2)`
- `a(n) = 2a(n-1) + 1`

Each recurrence is implemented in C++23 in three forms: recursive, iterative,
and closed form. The program verifies that all three agree for `n = 0..30`,
measures the execution time, and writes `data/results.csv`. Python (`uv` +
matplotlib) turns the CSV into SVG figures, Typst builds the Spanish report, and
Touying builds a Beamer-style slide deck.

## Authors

- Enao Vilca Roberto Carlos
- Montañez Pacco Roni Ezequiel
- Huaynasi Mamani Jose Luis
- Morales Tacca Luis Fernando
- Coloma Yujra Riki Santher
- Taipe Huanca Christian Luis

## Requirements

- xmake 3.x
- Clang with C++23 modules support
- Typst 0.15 or newer
- Touying 0.8.1 (downloaded by Typst)
- uv
- Python 3.11+ (managed by uv)

The current setup was tested with Clang 23.1.5, xmake 3.1.2, Typst 0.15.1,
and uv 0.13.15.

## Build and run

```sh
# Build the C++ benchmark
xmake

# Run the benchmark and regenerate data/results.csv
xmake run tif_recurrences

# Generate the SVG figures
xmake plots

# Full pipeline: benchmark + figures + report + slides
xmake doc

# Compile only the slides
xmake slides
```

The report is written to `build/TIF-Grupo1.pdf` and copied to
`TIF-Grupo1.pdf`. The slide deck is written to `build/TIF-Grupo1-Slides.pdf`
and copied to `TIF-Grupo1-Slides.pdf`.

## Useful tasks

```sh
xmake bench     # build and run the benchmark
xmake plots     # generate doc/figures/*.svg with uv + matplotlib
xmake doc       # benchmark + plots + report + slides
xmake slides    # only the Touying slide deck
xmake clangd    # generate compile_commands.json for clangd
xmake format    # apply clang-format to the C++ sources
```

## Project layout

```text
TIF/
├── xmake.lua
├── src/
│   ├── recurrences.cppm      C++23 module with the nine implementations
│   └── main.cpp              verification, timing, CSV export
├── scripts/
│   └── plot_times.py         uv script for the SVG figures
├── data/
│   └── results.csv           generated measurements
├── doc/
│   ├── main.typ              Spanish report
│   ├── style.typ             page layout and callout helpers
│   ├── refs.bib              references
│   └── figures/              generated SVG figures
├── slides/
│   ├── main.typ              Touying Beamer-style deck
│   └── fonts/                Libron (OFL) + license
└── build/                    build artifacts (ignored by Git)
```

## Code style

- C++ naming and documentation follow the Google C++ Style Guide: PascalCase
  for types and functions, snake_case for variables and parameters, `k`
  prefixes for constants, and Doxygen comments (`/// @brief`, `@param`,
  `@return`, `@note`) for the public module API.
- Python follows PEP 8 and Google-style docstrings with Spanish sections
  (`Argumentos`, `Devuelve`, `Lanza`). Doxygen comments and Python docstrings
  are written in Spanish.
- `xmake format` applies `clang-format`; `xmake clangd` generates the
  compilation database used by clangd.

## Slide design

The slide deck uses the **Libron** typeface (SIL Open Font License, vendored in
`slides/fonts/`) for text and **JetBrains Mono** for code. The theme is a
customized Metropolis look with a soft gradient background, deep teal headers,
and gold accents. Build it with `xmake slides` or `xmake doc`; the font path is
passed automatically.

## Notes

- The C++ code uses `export module recurrences;`, `import std;`, `std::print`,
  `std::format`, `std::ranges`, `std::chrono`, `std::filesystem`, `constexpr`,
  and designated initializers. Modules are enabled through the xmake rule
  `c++.build.modules`.
- On this Linux setup, Clang 23 with libstdc++ 16 needs
  `-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0` to build the `std` module. The benchmark
  does not rely on fortified libc functions.
- Timings are machine-dependent. The report discusses orders of magnitude and
  trends, not absolute nanosecond values.
- The report and its figures are in Spanish; source code, comments, messages,
  and this README are in English.
