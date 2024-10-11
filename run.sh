#!/bin/bash

# Build the Docker image
docker build -t monte_carlo_pi . -f Dockerfile

# Run the Docker container
docker run monte_carlo_pi

