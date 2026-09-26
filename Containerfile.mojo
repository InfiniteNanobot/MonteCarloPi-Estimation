# Mojo is distributed as part of the official Modular MAX container.
FROM modular/max:latest

WORKDIR /app
COPY monte_carlo_pi.mojo /app/monte_carlo_pi.mojo

CMD ["mojo", "monte_carlo_pi.mojo"]
