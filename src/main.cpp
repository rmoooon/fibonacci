import recurrences;
import std;

namespace {

using tif::u64;

volatile u64 black_box = 0;

#if defined(__clang__) || defined(__GNUC__)
inline void keep(u64& value) {
    __asm__ __volatile__("" : "+r"(value) : : "memory");
}
#else
inline void keep(u64& value) {
    black_box ^= value;
}
#endif

struct series {
    std::string_view name;
    std::array<u64, tif::count> recursive{};
    std::array<u64, tif::count> iterative{};
    std::array<u64, tif::count> closed{};
    std::array<double, tif::count> time_recursive{};
    std::array<double, tif::count> time_iterative{};
    std::array<double, tif::count> time_closed{};
    std::array<bool, tif::count> match{};
};

struct options {
    std::filesystem::path output{"data/results.csv"};
    bool help = false;
};

[[nodiscard]] std::expected<options, std::string> parse_options(std::span<char*> args) {
    options result;
    for (std::size_t i = 1; i < args.size(); ++i) {
        const std::string_view argument = args[i];
        if (argument == "--output" or argument == "-o") {
            if (i + 1 >= args.size()) {
                return std::unexpected("missing value for --output");
            }
            result.output = args[++i];
        } else if (argument == "--help" or argument == "-h") {
            result.help = true;
        } else {
            return std::unexpected(std::format("unknown argument: {}", argument));
        }
    }
    return result;
}

/// One measurement pass: runs f(n) `iterations` times and returns total ns.
template <class F> [[nodiscard]] double measure_once(F& function, u64 n) {
    volatile u64 input = n;
    auto run = [&](u64 iterations) -> double {
        const auto start = std::chrono::steady_clock::now();
        u64 accumulator = 0;
        for (u64 i = 0; i < iterations; ++i) {
            u64 value = function(static_cast<u64>(input));
            keep(value);
            accumulator ^= value;
        }
        const auto stop = std::chrono::steady_clock::now();
        black_box ^= accumulator;
        return std::chrono::duration<double, std::nano>(stop - start).count();
    };

    (void)run(1); // warm-up

    constexpr double target_ns = 5'000'000.0; // 5 ms per sample
    u64 iterations = 1;
    double elapsed = 0.0;
    for (;;) {
        elapsed = run(iterations);
        if (elapsed >= target_ns or iterations >= (u64{1} << 26)) {
            break;
        }
        iterations *= 2;
    }
    return elapsed / static_cast<double>(iterations);
}

/// Median of three passes; reduces scheduler noise.
template <class F> [[nodiscard]] double measure(F function, u64 n) {
    std::array<double, 3> samples{};
    for (double& sample : samples) {
        sample = measure_once(function, n);
    }
    std::ranges::sort(samples);
    return samples[1];
}

template <class R, class I, class C> void evaluate(series& s, R recursive, I iterative, C closed) {
    for (std::size_t n = 0; n < tif::count; ++n) {
        const auto index = static_cast<u64>(n);
        s.recursive[n] = recursive(index);
        s.iterative[n] = iterative(index);
        s.closed[n] = closed(index);
        s.match[n] = s.recursive[n] == s.iterative[n] and s.iterative[n] == s.closed[n];

        s.time_recursive[n] = measure(recursive, index);
        s.time_iterative[n] = measure(iterative, index);
        s.time_closed[n] = measure(closed, index);
    }
}

[[nodiscard]] std::expected<void, std::string> write_csv(const std::filesystem::path& path,
                                                         const std::array<series, 3>& all) {
    std::error_code error;
    if (path.has_parent_path()) {
        std::filesystem::create_directories(path.parent_path(), error);
        if (error) {
            return std::unexpected(std::format("could not create directory '{}': {}",
                                               path.parent_path().string(), error.message()));
        }
    }

    std::ofstream output(path);
    if (!output) {
        return std::unexpected(std::format("could not open '{}'", path.string()));
    }

    output << "recurrence,n,recursive,iterative,closed,"
              "time_recursive_ns,time_iterative_ns,time_closed_ns,match\n";

    for (const series& s : all) {
        for (std::size_t n = 0; n < tif::count; ++n) {
            output << std::format("{},{},{},{},{},{:.6e},{:.6e},{:.6e},{}\n", s.name, n,
                                  s.recursive[n], s.iterative[n], s.closed[n], s.time_recursive[n],
                                  s.time_iterative[n], s.time_closed[n], s.match[n]);
        }
    }

    if (!output) {
        return std::unexpected(std::format("error writing '{}'", path.string()));
    }
    return {};
}

void print_summary(const std::array<series, 3>& all) {
    std::size_t matches = 0;
    std::size_t total = 0;

    std::println("Verification of the three implementations (n = 0..{})", tif::max_n);
    std::println("{:<12} {:>10} {:>14} {:>14} {:>14}", "series", "n", "recursive", "iterative",
                 "closed");
    for (const series& s : all) {
        constexpr std::size_t last = tif::max_n;
        std::println("{:<12} {:>10} {:>14} {:>14} {:>14}", s.name, last, s.recursive[last],
                     s.iterative[last], s.closed[last]);
        for (std::size_t n = 0; n < tif::count; ++n) {
            ++total;
            if (s.match[n]) {
                ++matches;
            }
        }
    }
    std::println("\nMatches: {}/{}", matches, total);
    std::println("Times (n = {}), in ns per call:", tif::max_n);
    for (const series& s : all) {
        std::println("  {:<10} rec = {:>12.1f}   iter = {:>8.1f}   closed = {:>8.1f}", s.name,
                     s.time_recursive[tif::max_n], s.time_iterative[tif::max_n],
                     s.time_closed[tif::max_n]);
    }
}

} // namespace

int main(int argc, char** argv) {
    std::span<char*> args{argv, static_cast<std::size_t>(argc)};
    auto parsed = parse_options(args);
    if (!parsed) {
        std::println(std::cerr, "error: {}", parsed.error());
        return 1;
    }
    if (parsed->help) {
        std::println("Usage: tif_recurrences [--output PATH.csv]");
        return 0;
    }

    std::array<series, 3> all{{
        {.name = "fibonacci"},
        {.name = "second"},
        {.name = "third"},
    }};

    evaluate(all[0], tif::fibonacci_recursive, tif::fibonacci_iterative, tif::fibonacci_closed);
    evaluate(all[1], tif::second_recursive, tif::second_iterative, tif::second_closed);
    evaluate(all[2], tif::third_recursive, tif::third_iterative, tif::third_closed);

    print_summary(all);

    if (auto written = write_csv(parsed->output, all); !written) {
        std::println(std::cerr, "error: {}", written.error());
        return 1;
    }
    std::println("CSV written to {}", parsed->output.string());
    return 0;
}
