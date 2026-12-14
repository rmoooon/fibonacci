import recurrences;
import std;

namespace {

using tif::U64;

/// Sumidero volátil que evita que el optimizador elimine el trabajo medido.
volatile U64 g_sink = 0;

struct Series {
    std::string_view name;
    std::array<U64, tif::kCount> recursive{};
    std::array<U64, tif::kCount> iterative{};
    std::array<U64, tif::kCount> closed{};
    std::array<double, tif::kCount> time_recursive{};
    std::array<double, tif::kCount> time_iterative{};
    std::array<double, tif::kCount> time_closed{};
    std::array<bool, tif::kCount> match{};
};

/// @brief Ejecuta un lote de medición y devuelve el tiempo total en nanosegundos.
/// @param function Función que se va a medir.
/// @param n Argumento que se pasa a la función.
/// @return Tiempo total transcurrido durante el lote.
template <typename Function> [[nodiscard]] double MeasureOnce(Function function, U64 n) {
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

    (void)run(1); // Calentamiento.

    constexpr double kTargetNs = 5'000'000.0;
    U64 iterations = 1;
    double elapsed = 0.0;
    for (;;) {
        elapsed = run(iterations);
        if (elapsed >= kTargetNs or iterations >= (U64{1} << 26)) {
            break;
        }
        iterations *= 2;
    }
    return elapsed / static_cast<double>(iterations);
}

/// @brief Mide una función tres veces y devuelve la mediana.
/// @param function Función que se va a medir.
/// @param n Argumento que se pasa a la función.
/// @return Tiempo mediano por llamada en nanosegundos.
template <typename Function> [[nodiscard]] double Measure(Function function, U64 n) {
    std::array<double, 3> samples{};
    for (double& sample : samples) {
        sample = MeasureOnce(function, n);
    }
    std::ranges::sort(samples);
    return samples[1];
}

/// @brief Rellena una serie con valores, indicadores de coincidencia y tiempos.
/// @param series Serie que se va a rellenar.
/// @param recursive Implementación recursiva.
/// @param iterative Implementación iterativa.
/// @param closed Implementación con fórmula cerrada.
template <typename R, typename I, typename C>
void Evaluate(Series& series, R recursive, I iterative, C closed) {
    for (std::size_t n = 0; n < tif::kCount; ++n) {
        const auto index = static_cast<U64>(n);
        series.recursive[n] = recursive(index);
        series.iterative[n] = iterative(index);
        series.closed[n] = closed(index);
        series.match[n] =
            series.recursive[n] == series.iterative[n] and series.iterative[n] == series.closed[n];

        series.time_recursive[n] = Measure(recursive, index);
        series.time_iterative[n] = Measure(iterative, index);
        series.time_closed[n] = Measure(closed, index);
    }
}

/// @brief Escribe las mediciones en un archivo CSV.
/// @param path Ruta de destino.
/// @param all Series que se van a exportar.
/// @return true si la escritura fue correcta; false en caso contrario.
[[nodiscard]] bool WriteCsv(const char* path, const std::array<Series, 3>& all) {
    std::filesystem::create_directories("data");
    std::ofstream output(path);
    if (!output) {
        std::println(std::cerr, "error: could not open {}", path);
        return false;
    }

    output << "recurrence,n,recursive,iterative,closed,"
              "time_recursive_ns,time_iterative_ns,time_closed_ns,match\n";

    for (const Series& series : all) {
        for (std::size_t n = 0; n < tif::kCount; ++n) {
            output << std::format("{},{},{},{},{},{:.6e},{:.6e},{:.6e},{}\n", series.name, n,
                                  series.recursive[n], series.iterative[n], series.closed[n],
                                  series.time_recursive[n], series.time_iterative[n],
                                  series.time_closed[n], series.match[n]);
        }
    }
    return true;
}

/// @brief Imprime un resumen breve de verificación y tiempos.
/// @param all Series que se van a resumir.
void PrintSummary(const std::array<Series, 3>& all) {
    std::size_t matches = 0;
    std::size_t total = 0;

    std::println("Verification of the three implementations (n = 0..{})", tif::kMaxN);
    std::println("{:<12} {:>10} {:>14} {:>14} {:>14}", "series", "n", "recursive", "iterative",
                 "closed");
    for (const Series& series : all) {
        constexpr std::size_t kLast = tif::kMaxN;
        std::println("{:<12} {:>10} {:>14} {:>14} {:>14}", series.name, kLast,
                     series.recursive[kLast], series.iterative[kLast], series.closed[kLast]);
        for (std::size_t n = 0; n < tif::kCount; ++n) {
            ++total;
            if (series.match[n]) {
                ++matches;
            }
        }
    }
    std::println("\nMatches: {}/{}", matches, total);
    std::println("Times (n = {}), in ns per call:", tif::kMaxN);
    for (const Series& series : all) {
        std::println("  {:<10} rec = {:>12.1f}   iter = {:>8.1f}   closed = {:>8.1f}", series.name,
                     series.time_recursive[tif::kMaxN], series.time_iterative[tif::kMaxN],
                     series.time_closed[tif::kMaxN]);
    }
}

} // namespace

int main() {
    std::array<Series, 3> all{{
        {.name = "fibonacci"},
        {.name = "second"},
        {.name = "third"},
    }};

    Evaluate(all[0], tif::FibonacciRecursive, tif::FibonacciIterative, tif::FibonacciClosed);
    Evaluate(all[1], tif::SecondRecursive, tif::SecondIterative, tif::SecondClosed);
    Evaluate(all[2], tif::ThirdRecursive, tif::ThirdIterative, tif::ThirdClosed);

    PrintSummary(all);

    if (!WriteCsv("data/results.csv", all)) {
        return 1;
    }
    std::println("CSV written to data/results.csv");
    return 0;
}
