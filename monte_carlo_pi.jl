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
  n = 10^9
  println("Estimating pi using Monte Carlo method with ", n, " iterations:")
  println(monte_carlo_pi(n))
end

end

if abspath(PROGRAM_FILE) == @__FILE__
  runtime = @elapsed begin
    using .MonteCarloPi
    MonteCarloPi.main()
  end
  print(runtime, " seconds elapsed.\n")
end
