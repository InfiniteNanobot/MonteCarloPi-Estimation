#!/bin/bash

# Build the Docker image
docker build -t monte_carlo_pi_sage . -f Dockerfile.sage 

# Run the Docker container
docker run monte_carlo_pi_sage
