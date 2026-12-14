# /// script
# requires-python = ">=3.11"
# dependencies = ["matplotlib>=3.9"]
# ///
"""Genera las gráficas de tiempo frente a n a partir de data/results.csv

Uso:
    uv run scripts/plot_times.py
"""

from __future__ import annotations

import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
from matplotlib.ticker import FixedFormatter, FixedLocator, NullLocator

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "results.csv"
OUT = ROOT / "doc" / "figures"

SERIES = {
    "fibonacci": "Fibonacci",
    "second": r"$a_n = 5a_{n-1} - 6a_{n-2}$",
    "third": r"$a_n = 2a_{n-1} + 1$",
}

METHODS = {
    "recursive": ("Recursiva", "#b03a2e"),
    "iterative": ("Iterativa", "#1f618d"),
    "closed": ("Cerrada", "#1e8449"),
}

TICKS = [1, 10, 100, 1_000, 10_000, 100_000, 1_000_000, 10_000_000]
TICK_LABELS = [
    "1 ns",
    "10 ns",
    "100 ns",
    "1 µs",
    "10 µs",
    "100 µs",
    "1 ms",
    "10 ms",
]

plt.rcParams.update(
    {
        "font.family": "serif",
        "font.serif": ["Liberation Serif", "DejaVu Serif"],
        "mathtext.fontset": "stix",
        "font.size": 10,
        "axes.labelsize": 10,
        "legend.fontsize": 8.5,
        "xtick.labelsize": 9,
        "ytick.labelsize": 9,
        "axes.spines.top": True,
        "axes.spines.right": True,
        "svg.fonttype": "path",
    }
)


def read_rows() -> dict[str, list[dict[str, str]]]:
    """Lee el CSV del benchmark y agrupa las filas por recurrencia

    Devuelve:
        Un diccionario con las filas de cada recurrencia ordenadas por n

    Lanza:
        FileNotFoundError si no existe data/results.csv
    """
    with DATA.open(newline="", encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle))
    grouped: dict[str, list[dict[str, str]]] = {name: [] for name in SERIES}
    for row in rows:
        grouped[row["recurrence"]].append(row)
    for values in grouped.values():
        values.sort(key=lambda row: int(row["n"]))
    return grouped


def style_axis(ax: plt.Axes) -> None:
    """Configura la escala logarítmica, los ticks y la cuadrícula del eje temporal

    Argumentos:
        ax: ejes de Matplotlib que se van a configurar
    """
    ax.set_yscale("log")
    ax.set_xlim(0, 30)
    ax.set_ylim(0.3, 2.5e7)
    ax.set_xticks(range(0, 31, 5))
    ax.yaxis.set_major_locator(FixedLocator(TICKS))
    ax.yaxis.set_major_formatter(FixedFormatter(TICK_LABELS))
    ax.yaxis.set_minor_locator(NullLocator())
    ax.grid(
        True,
        which="major",
        axis="both",
        color="#b8b8b8",
        linewidth=0.55,
        alpha=0.65,
    )
    ax.set_axisbelow(True)
    ax.set_xlabel("n")
    ax.set_ylabel("Tiempo por llamada (ns)")


def plot_series(rows: list[dict[str, str]], output: Path) -> None:
    """Dibuja las tres implementaciones de una recurrencia y guarda la figura

    Argumentos:
        rows: filas del CSV que pertenecen a la recurrencia
        output: ruta SVG de destino
    """
    fig, ax = plt.subplots(figsize=(7.1, 3.55), constrained_layout=True)
    style_axis(ax)

    for method, (label, color) in METHODS.items():
        x = [int(row["n"]) for row in rows]
        y = [float(row[f"time_{method}_ns"]) for row in rows]
        ax.plot(
            x,
            y,
            label=label,
            color=color,
            linewidth=1.35,
            marker="o",
            markersize=2.4,
            markeredgewidth=0,
        )

    ax.legend(loc="upper left", frameon=True, framealpha=0.95)
    fig.savefig(output, format="svg", bbox_inches="tight")
    plt.close(fig)


def plot_recursive_comparison(
    grouped: dict[str, list[dict[str, str]]], output: Path
) -> None:
    """Dibuja juntas las implementaciones recursivas para compararlas

    Argumentos:
        grouped: filas agrupadas por nombre de recurrencia
        output: ruta SVG de destino
    """
    fig, ax = plt.subplots(figsize=(7.1, 3.55), constrained_layout=True)
    style_axis(ax)

    colors = {"fibonacci": "#b03a2e", "second": "#7d3c98", "third": "#1e8449"}
    for name, rows in grouped.items():
        x = [int(row["n"]) for row in rows]
        y = [float(row["time_recursive_ns"]) for row in rows]
        ax.plot(
            x,
            y,
            label=SERIES[name],
            color=colors[name],
            linewidth=1.35,
            marker="o",
            markersize=2.4,
            markeredgewidth=0,
        )

    ax.legend(loc="upper left", frameon=True, framealpha=0.95)
    fig.savefig(output, format="svg", bbox_inches="tight")
    plt.close(fig)


def main() -> None:
    """Genera todas las figuras SVG e imprime sus rutas

    Lanza:
        SystemExit si todavía no se generó el CSV del benchmark
    """
    if not DATA.exists():
        raise SystemExit(f"No existe {DATA}. Ejecuta primero: xmake run tif_recurrences")
    OUT.mkdir(parents=True, exist_ok=True)
    grouped = read_rows()
    for name, rows in grouped.items():
        output = OUT / f"time-{name}.svg"
        plot_series(rows, output)
        print(f"figura escrita en {output}")
    output = OUT / "time-recursive.svg"
    plot_recursive_comparison(grouped, output)
    print(f"figura escrita en {output}")


if __name__ == "__main__":
    main()
