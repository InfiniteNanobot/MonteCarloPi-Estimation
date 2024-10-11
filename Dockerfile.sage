# Use the official Julia image from the Docker Hub
FROM sagemath/sagemath:10.3

# Set the working directory in the container to /app
WORKDIR /app

# Copy the current directory contents into the container at /app
COPY . /app

# Run the monte_carlo_pi.jl when the container launches
CMD ["sage", "monte_carlo_pi.sage"]
