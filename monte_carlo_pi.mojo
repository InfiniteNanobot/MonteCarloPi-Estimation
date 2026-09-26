from std.random import random_float64, seed


def monte_carlo_pi(num_samples: Int) -> Float64:
    """Estimate pi by sampling points in the unit square."""
    var inside: Int = 0

    for _ in range(num_samples):
        var x: Float64 = random_float64()
        var y: Float64 = random_float64()

        if x * x + y * y <= 1.0:
            inside += 1

    return (Float64(inside) / Float64(num_samples)) * 4.0


def main():
    var num_samples: Int = 100_000_000
    seed()
    print("Estimating pi using Monte Carlo method with ", num_samples, " iterations:")
    print(monte_carlo_pi(num_samples))
