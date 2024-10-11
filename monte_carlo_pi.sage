from sage.misc.prandom import random
import time

def monte_carlo_pi(n):
    inside = 0
    for _ in range(n):
        x = random()
        y = random()
        if x**2 + y**2 <= 1.0:
            inside += 1
    return (inside / n) * 4

def main():
    n = 10**8
    print(f"Estimating pi using Monte Carlo method with {n} iterations:")
    start_time = time.time()
    pi_estimate = float(monte_carlo_pi(n))
    end_time = time.time()
    print(f"Estimated π: {pi_estimate:.10f}")
    print(f"Elapsed time: {end_time - start_time:.4f} seconds")

if __name__ == "__main__":
    main()

