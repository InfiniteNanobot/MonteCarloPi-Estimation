module MonteCarloPi

using Random

export monte_carlo_pi, main

function monte_carlo_pi(n::Int)
  inside = 0

  for _ in 1:n
    x = rand()
    y = rand()

    if x^2 + y^2 <= 1.0
      inside += 1
     end
  end

  return (inside / n) * 4
end

function main()
  n = 10^8
  println("Estimating pi using Monte Carlo method with ", n, " iterations:")
  monte_carlo_pi(1) # Warm up to exclude Julia compilation from the measurement.
  pi_estimate = 0.0
  runtime = @elapsed begin
    pi_estimate = monte_carlo_pi(n)
  end
  println("Estimated π: ", round(pi_estimate; digits=10))
  println("Elapsed time: ", runtime, " seconds")
end

end

if abspath(PROGRAM_FILE) == @__FILE__
  using .MonteCarloPi
  MonteCarloPi.main()
end
