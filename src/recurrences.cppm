export module recurrences;

import std;

export namespace tif {

using U64 = std::uint64_t;

/// Largest index that is verified and measured.
inline constexpr std::size_t kMaxN = 30;
inline constexpr std::size_t kCount = kMaxN + 1;

// ---------------------------------------------------------------------------
// Fibonacci: F(0) = 0, F(1) = 1, F(n) = F(n-1) + F(n-2)
// ---------------------------------------------------------------------------

/// @brief Computes F(n) with the naive recursive definition.
/// @param n Index in [0, kMaxN].
/// @return The n-th Fibonacci number.
/// @note Exponential time: Theta(phi^n).
[[nodiscard]] constexpr U64 FibonacciRecursive(U64 n) noexcept {
    if (n < 2) {
        return n;
    }
    return FibonacciRecursive(n - 1) + FibonacciRecursive(n - 2);
}

/// @brief Computes F(n) iteratively.
/// @param n Index in [0, kMaxN].
/// @return The n-th Fibonacci number.
/// @note Linear time and constant extra space.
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

/// @brief Computes F(n) with Binet's closed form.
/// @param n Index in [0, kMaxN].
/// @return The n-th Fibonacci number, rounded to the nearest integer.
/// @note Uses long double arithmetic.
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
// a(n) = 5 a(n-1) - 6 a(n-2), with a(0) = 0, a(1) = 1.
// Closed form: a(n) = 3^n - 2^n.
// ---------------------------------------------------------------------------

/// @brief Computes a(n) with the naive recursive definition.
/// @param n Index in [0, kMaxN].
/// @return The n-th term of the recurrence.
/// @note Exponential time: Theta(phi^n).
[[nodiscard]] constexpr U64 SecondRecursive(U64 n) noexcept {
    if (n == 0) {
        return 0;
    }
    if (n == 1) {
        return 1;
    }
    return 5 * SecondRecursive(n - 1) - 6 * SecondRecursive(n - 2);
}

/// @brief Computes a(n) iteratively.
/// @param n Index in [0, kMaxN].
/// @return The n-th term of the recurrence.
/// @note Linear time and constant extra space.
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

/// @brief Computes a(n) with the closed form 3^n - 2^n.
/// @param n Index in [0, kMaxN].
/// @return The n-th term of the recurrence.
/// @note Uses long double arithmetic.
[[nodiscard]] inline U64 SecondClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(std::llround(std::pow(3.0L, x) - std::pow(2.0L, x)));
}

// ---------------------------------------------------------------------------
// a(n) = 2 a(n-1) + 1, with a(0) = 0.
// Closed form: a(n) = 2^n - 1.
// ---------------------------------------------------------------------------

/// @brief Computes a(n) with the recursive definition.
/// @param n Index in [0, kMaxN].
/// @return The n-th term of the recurrence.
/// @note Linear recursion depth.
[[nodiscard]] constexpr U64 ThirdRecursive(U64 n) noexcept {
    return n == 0 ? 0 : 2 * ThirdRecursive(n - 1) + 1;
}

/// @brief Computes a(n) iteratively.
/// @param n Index in [0, kMaxN].
/// @return The n-th term of the recurrence.
/// @note Linear time and constant extra space.
[[nodiscard]] constexpr U64 ThirdIterative(U64 n) noexcept {
    U64 value = 0;
    for (U64 i = 0; i < n; ++i) {
        value = 2 * value + 1;
    }
    return value;
}

/// @brief Computes a(n) with the closed form 2^n - 1.
/// @param n Index in [0, kMaxN].
/// @return The n-th term of the recurrence.
/// @note Uses long double arithmetic.
[[nodiscard]] inline U64 ThirdClosed(U64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<U64>(std::llround(std::pow(2.0L, x))) - 1;
}

} // namespace tif
