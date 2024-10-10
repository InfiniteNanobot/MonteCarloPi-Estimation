# MonteCarloPi-Estimation

Monte Carlo Pi Estimation in Julia and SageMath.

This project provides a program that uses the Monte Carlo method to estimate the value of pi, written in Julia and SageMath.

## Project Overview

The Monte Carlo method is a statistical technique that uses random sampling to solve mathematical problems. In this project, we utilize this method to estimate the value of pi by calculating the area ratio of a circle to a square.

## Installation

To clone and run this project, you'll need [Git](https://git-scm.com) and [Julia](https://julialang.org/downloads/) or [SageMath](https://doc.sagemath.org/html/en/installation/index.html) installed on your computer. From your command line:

```bash
# Clone this repository
git clone https://gitlab.com/InfiniteNanobot/MonteCarloPi-Estimation.git
# Go into the repository
cd MonteCarloPi-Estimation
# Install dependencies
julia --project=@. -e 'using Pkg; Pkg.instantiate()'
```

# How to Run

Once you have the Julia runtime and the necessary packages installed, you can run the program with the following command:

```bash
julia monte_carlo_pi.jl
```
or
```bash
sage monte_carlo_pi.sage
```


This command runs the program and outputs the approximate value of pi.

## How to Run Using Docker

Here are the steps to run `MonteCarloPi-Estimation` using Docker.

### 1. Build the Docker Image

First, execute the following command to build the Docker image in the directory where the `Dockerfile` is located.

```bash
docker build -t montecarlopi-estimation .
```

This command builds a Docker image named montecarlopi-estimation using the Dockerfile.

### 2. Run the Docker Container

Next, run the Docker container with the following command.
```bash
docker run -it --rm montecarlopi-estimation
```

This command runs a Docker container using the montecarlopi-estimation image. The container will be automatically deleted after it is stopped.

You can execute the above two commands together by running `./run.sh`.
