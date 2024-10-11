# Use the official Julia image from the Docker Hub
FROM julia:1.10.4-bookworm

# Set the working directory in the container to /app
WORKDIR /app

# Copy the current directory contents into the container at /app
COPY . /app

# Run the monte_carlo_pi.jl when the container launches
CMD ["julia", "monte_carlo_pi.jl"]
