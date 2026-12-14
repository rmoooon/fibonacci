export module recurrences;

import std;

export namespace tif {

using U64 = std::uint64_t;

/// Índice máximo que se verifica y se mide.
inline constexpr std::size_t kMaxN = 30;
inline constexpr std::size_t kCount = kMaxN + 1;

// ---------------------------------------------------------------------------
// Fibonacci: F(0) = 0, F(1) = 1, F(n) = F(n-1) + F(n-2)
// ---------------------------------------------------------------------------

/// @brief Calcula F(n) con la definición recursiva directa.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo número de Fibonacci.
/// @note Tiempo exponencial: Theta(phi^n).
[[nodiscard]] constexpr U64 FibonacciRecursive(U64 n) noexcept {
    if (n < 2) {
        return n;
    }
    return FibonacciRecursive(n - 1) + FibonacciRecursive(n - 2);
}

/// @brief Calcula F(n) de forma iterativa.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo número de Fibonacci.
/// @note Tiempo lineal y espacio extra constante.
[[nodiscard]] constexpr U64 FibonacciIterative(U64 n) noexcept {
    U64 previous = 0;
    U64 current = 1;
    for (U64 i = 0; i < n; ++i) {
        const U64 next = previous + current;
        previous = current;
        current = next;
    }
    return previous;
}

/// @brief Calcula F(n) con la fórmula cerrada de Binet.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo número de Fibonacci, redondeado al entero más cercano.
/// @note Usa aritmética de long double.
[[nodiscard]] inline U64 FibonacciClosed(U64 n) noexcept {
    constexpr long double kSqrt5 =
        2.2360679774997896964091736687312762354406183596115257242708972454L;
    constexpr long double kPhi = (1.0L + kSqrt5) / 2.0L;
    constexpr long double kPsi = (1.0L - kSqrt5) / 2.0L;
    const auto x = static_cast<long double>(n);
    const auto value = (std::pow(kPhi, x) - std::pow(kPsi, x)) / kSqrt5;
    return static_cast<U64>(std::llround(value));
}

// ---------------------------------------------------------------------------
// a(n) = 5 a(n-1) - 6 a(n-2), con a(0) = 0 y a(1) = 1.
// Forma cerrada: a(n) = 3^n - 2^n.
// ---------------------------------------------------------------------------

/// @brief Calcula a(n) con la definición recursiva directa.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo término de la recurrencia.
/// @note Tiempo exponencial: Theta(phi^n).
[[nodiscard]] constexpr U64 SecondRecursive(U64 n) noexcept {
    if (n == 0) {
        return 0;
    }
    if (n == 1) {
        return 1;
    }
    return 5 * SecondRecursive(n - 1) - 6 * SecondRecursive(n - 2);
}

/// @brief Calcula a(n) de forma iterativa.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo término de la recurrencia.
/// @note Tiempo lineal y espacio extra constante.
[[nodiscard]] constexpr U64 SecondIterative(U64 n) noexcept {
    U64 previous = 0;
    U64 current = 1;
    for (U64 i = 2; i <= n; ++i) {
        const U64 next = 5 * current - 6 * previous;
        previous = current;
        current = next;
    }
    return n == 0 ? 0 : current;
}

/// @brief Calcula a(n) con la fórmula cerrada 3^n - 2^n.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo término de la recurrencia.
/// @note Usa aritmética de long double.
[[nodiscard]] inline U64 SecondClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(std::llround(std::pow(3.0L, x) - std::pow(2.0L, x)));
}

// ---------------------------------------------------------------------------
// a(n) = 2 a(n-1) + 1, con a(0) = 0.
// Forma cerrada: a(n) = 2^n - 1.
// ---------------------------------------------------------------------------

/// @brief Calcula a(n) con la definición recursiva.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo término de la recurrencia.
/// @note Profundidad de recursión lineal.
[[nodiscard]] constexpr U64 ThirdRecursive(U64 n) noexcept {
    return n == 0 ? 0 : 2 * ThirdRecursive(n - 1) + 1;
}

/// @brief Calcula a(n) de forma iterativa.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo término de la recurrencia.
/// @note Tiempo lineal y espacio extra constante.
[[nodiscard]] constexpr U64 ThirdIterative(U64 n) noexcept {
    U64 value = 0;
    for (U64 i = 0; i < n; ++i) {
        value = 2 * value + 1;
    }
    return value;
}

/// @brief Calcula a(n) con la fórmula cerrada 2^n - 1.
/// @param n Índice en el rango [0, kMaxN].
/// @return El n-ésimo término de la recurrencia.
/// @note Usa aritmética de long double.
[[nodiscard]] inline U64 ThirdClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(std::llround(std::pow(2.0L, x))) - 1;
}

} // namespace tif
