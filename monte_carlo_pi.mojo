def next_random(state: UInt64) -> UInt64:
    """Return the next value from a xorshift64 pseudorandom generator."""
    var value: UInt64 = state
    value = value ^ (value >> 12)
    value = value ^ (value << 25)
    value = value ^ (value >> 27)
    return value


def monte_carlo_pi(num_samples: Int) -> Float64:
    """Estimate pi by sampling points in the unit square."""
    var inside: Int = 0
    # A fixed, nonzero seed makes estimates reproducible between runs.
    var state: UInt64 = 88172645463325252

    for _ in range(num_samples):
        state = next_random(state)
        var x: Float64 = Float64(state >> 11) * (1.0 / 9007199254740992.0)

        state = next_random(state)
        var y: Float64 = Float64(state >> 11) * (1.0 / 9007199254740992.0)

        if x * x + y * y <= 1.0:
            inside += 1

    return (Float64(inside) / Float64(num_samples)) * 4.0


def main():
    var num_samples: Int = 1_000_000
    print("Estimating pi using Monte Carlo method with ", num_samples, " iterations:")
    print(monte_carlo_pi(num_samples))
