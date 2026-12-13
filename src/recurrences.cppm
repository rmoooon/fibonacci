export module recurrences;

import std;

export namespace tif {

using u64 = std::uint64_t;

/// Largest n that is verified and measured.
inline constexpr std::size_t max_n = 30;
inline constexpr std::size_t count = max_n + 1;

// ---------------------------------------------------------------------------
// Fibonacci: F(0) = 0, F(1) = 1, F(n) = F(n-1) + F(n-2)
// ---------------------------------------------------------------------------

[[nodiscard]] constexpr u64 fibonacci_recursive(u64 n) noexcept {
    if (n < 2) {
        return n;
    }
    return fibonacci_recursive(n - 1) + fibonacci_recursive(n - 2);
}

[[nodiscard]] constexpr u64 fibonacci_iterative(u64 n) noexcept {
    u64 previous = 0;
    u64 current = 1;
    for (u64 i = 0; i < n; ++i) {
        const u64 next = previous + current;
        previous = current;
        current = next;
    }
    return previous;
}

/// F(n) = (phi^n - psi^n) / sqrt(5), with phi = (1+sqrt(5))/2 and psi = (1-sqrt(5))/2.
[[nodiscard]] inline u64 fibonacci_closed(u64 n) noexcept {
    constexpr long double sqrt5 =
        2.2360679774997896964091736687312762354406183596115257242708972454L;
    constexpr long double phi = (1.0L + sqrt5) / 2.0L;
    constexpr long double psi = (1.0L - sqrt5) / 2.0L;
    const auto x = static_cast<long double>(n);
    const auto value = (std::pow(phi, x) - std::pow(psi, x)) / sqrt5;
    return static_cast<u64>(std::llround(value));
}

// ---------------------------------------------------------------------------
// a(n) = 5 a(n-1) - 6 a(n-2), with a(0) = 0, a(1) = 1.
// Closed form: a(n) = 3^n - 2^n.
// ---------------------------------------------------------------------------

[[nodiscard]] constexpr u64 second_recursive(u64 n) noexcept {
    if (n == 0) {
        return 0;
    }
    if (n == 1) {
        return 1;
    }
    return 5 * second_recursive(n - 1) - 6 * second_recursive(n - 2);
}

[[nodiscard]] constexpr u64 second_iterative(u64 n) noexcept {
    u64 previous = 0;
    u64 current = 1;
    for (u64 i = 2; i <= n; ++i) {
        const u64 next = 5 * current - 6 * previous;
        previous = current;
        current = next;
    }
    return n == 0 ? 0 : current;
}

[[nodiscard]] inline u64 second_closed(u64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<u64>(std::llround(std::pow(3.0L, x) - std::pow(2.0L, x)));
}

// ---------------------------------------------------------------------------
// a(n) = 2 a(n-1) + 1, with a(0) = 0.
// Closed form: a(n) = 2^n - 1.
// ---------------------------------------------------------------------------

[[nodiscard]] constexpr u64 third_recursive(u64 n) noexcept {
    return n == 0 ? 0 : 2 * third_recursive(n - 1) + 1;
}

[[nodiscard]] constexpr u64 third_iterative(u64 n) noexcept {
    u64 value = 0;
    for (u64 i = 0; i < n; ++i) {
        value = 2 * value + 1;
    }
    return value;
}

[[nodiscard]] inline u64 third_closed(u64 n) noexcept {
    const auto x = static_cast<long double>(n);
    return static_cast<u64>(std::llround(std::pow(2.0L, x))) - 1;
}

// Concept that documents the contract of a recurrence implementation.
template <class F>
concept recurrence = requires(F f, u64 n) {
    { f(n) } -> std::convertible_to<u64>;
};

template <recurrence R, recurrence I, recurrence C>
[[nodiscard]] constexpr bool agree(R recursive, I iterative, C closed, u64 n) {
    const u64 r = recursive(n);
    const u64 i = iterative(n);
    const u64 c = closed(n);
    return r == i and i == c;
}

} // namespace tif
