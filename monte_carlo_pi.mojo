from python import Python


def monte_carlo_pi(num_samples: Int) -> Float64:
    """Estimate pi by sampling points in the unit square."""
    python_random = Python.import_module("random")
    inside = 0

    for _ in range(num_samples):
        x = Float64(python_random.random())
        y = Float64(python_random.random())

        if x * x + y * y <= 1.0:
            inside += 1

    return (Float64(inside) / Float64(num_samples)) * 4.0


def main():
    # Python's random module is used because the current Mojo release does not
    # provide the former top-level `random` module API.
    num_samples = 1_000_000
    print("Estimating pi using Monte Carlo method with ", num_samples, " iterations:")
    print(monte_carlo_pi(num_samples))
