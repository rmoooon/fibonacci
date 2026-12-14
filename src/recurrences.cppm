export module recurrences;

import std;

export namespace tif {

using U64 = std::uint64_t;

/// Índice máximo que se verifica y se mide
inline constexpr std::size_t kMaxN = 30;
inline constexpr std::size_t kCount = kMaxN + 1;

// ---------------------------------------------------------------------------
// Fibonacci: F(0) = 0, F(1) = 1, F(n) = F(n-1) + F(n-2)
// ---------------------------------------------------------------------------

/// Calcula el n-ésimo número de Fibonacci con la definición recursiva directa
///
/// Repite el mismo cálculo muchas veces, así que el tiempo crece de forma
/// exponencial. Se usa como referencia para comparar con las otras versiones
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de F(n)
/// @note tiempo exponencial
[[nodiscard]] constexpr U64 FibonacciRecursive(U64 n) noexcept {
    if (n < 2) {
        return n;
    }
    return FibonacciRecursive(n - 1) + FibonacciRecursive(n - 2);
}

/// Calcula el n-ésimo número de Fibonacci de forma iterativa
///
/// Avanza desde 0 hasta n guardando solo los dos valores anteriores. El tiempo
/// es lineal y el espacio extra es constante
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de F(n)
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

/// Calcula el n-ésimo número de Fibonacci con la fórmula de Binet
///
/// Usa la forma cerrada con phi y psi. El resultado se redondea al entero más
/// cercano porque se calcula con aritmética de long double
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de F(n) redondeado
/// @note usa aritmética de long double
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

/// Calcula el n-ésimo término de a(n) = 5a(n-1) - 6a(n-2) con recursión directa
///
/// El árbol de llamadas es el mismo que el de Fibonacci, así que el tiempo
/// también crece de forma exponencial
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de a(n)
/// @note tiempo exponencial
[[nodiscard]] constexpr U64 SecondRecursive(U64 n) noexcept {
    if (n == 0) {
        return 0;
    }
    if (n == 1) {
        return 1;
    }
    return 5 * SecondRecursive(n - 1) - 6 * SecondRecursive(n - 2);
}

/// Calcula el n-ésimo término de a(n) = 5a(n-1) - 6a(n-2) de forma iterativa
///
/// Avanza desde 0 hasta n guardando los dos valores anteriores. El tiempo es
/// lineal y el espacio extra es constante
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de a(n)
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

/// Calcula el n-ésimo término de a(n) = 5a(n-1) - 6a(n-2) con la forma cerrada
///
/// Usa la expresión 3^n - 2^n y redondea el resultado al entero más cercano
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de a(n)
/// @note usa aritmética de long double
[[nodiscard]] inline U64 SecondClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(std::llround(std::pow(3.0L, x) - std::pow(2.0L, x)));
}

// ---------------------------------------------------------------------------
// a(n) = 2 a(n-1) + 1, con a(0) = 0.
// Forma cerrada: a(n) = 2^n - 1.
// ---------------------------------------------------------------------------

/// Calcula el n-ésimo término de a(n) = 2a(n-1) + 1 con recursión
///
/// Solo hace una llamada por nivel, por lo que el tiempo y la profundidad de
/// recursión son lineales
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de a(n)
/// @note profundidad de recursión lineal
[[nodiscard]] constexpr U64 ThirdRecursive(U64 n) noexcept {
    return n == 0 ? 0 : 2 * ThirdRecursive(n - 1) + 1;
}

/// Calcula el n-ésimo término de a(n) = 2a(n-1) + 1 de forma iterativa
///
/// Actualiza un solo valor en cada paso. El tiempo es lineal y el espacio
/// extra es constante
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de a(n)
[[nodiscard]] constexpr U64 ThirdIterative(U64 n) noexcept {
    U64 value = 0;
    for (U64 i = 0; i < n; ++i) {
        value = 2 * value + 1;
    }
    return value;
}

/// Calcula el n-ésimo término de a(n) = 2a(n-1) + 1 con la forma cerrada
///
/// Usa la expresión 2^n - 1, que se obtiene al hacer b(n) = a(n) + 1
///
/// @param n índice entre 0 y kMaxN
/// @return el valor de a(n)
/// @note usa aritmética de long double
[[nodiscard]] inline U64 ThirdClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(std::llround(std::pow(2.0L, x))) - 1;
}

} // namespace tif
