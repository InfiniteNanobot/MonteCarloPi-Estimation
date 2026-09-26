from random import rand


fn monte_carlo_pi(num_samples: Int) -> Float64:
    """Estimate pi by sampling points in the unit square."""
    var inside: Int = 0

    for _ in range(num_samples):
        # rand[Float64]() returns a value in the [0, 1) interval.
        let x = rand[Float64]()
        let y = rand[Float64]()

        if x * x + y * y <= 1.0:
            inside += 1

    return (Float64(inside) / Float64(num_samples)) * 4.0


fn main():
    # Keep the sample count in line with the Julia implementation.  It can
    # be reduced when running on a machine where a shorter example is useful.
    let num_samples: Int = 1_000_000_000
    print("Estimating pi using Monte Carlo method with ", num_samples, " iterations:")
    print(monte_carlo_pi(num_samples))
