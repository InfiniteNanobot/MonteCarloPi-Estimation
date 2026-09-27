# MonteCarloPi-Estimation

Monte Carlo Pi Estimation in Julia, SageMath, and Mojo.

This project provides programs that use the Monte Carlo method to estimate the value of pi, written in Julia, SageMath, and Mojo.

## Project Overview

The Monte Carlo method is a statistical technique that uses random sampling to solve mathematical problems. In this project, we utilize this method to estimate the value of pi by calculating the area ratio of a circle to a square.

## Installation

To clone and run this project, you'll need [Git](https://git-scm.com) and at least one of [Julia](https://julialang.org/downloads/), [SageMath](https://doc.sagemath.org/html/en/installation/index.html), or [Mojo](https://docs.modular.com/mojo/manual/install/). From your command line:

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
or
```bash
mojo monte_carlo_pi.mojo
```


Each program reports the estimated value of π and the elapsed time for the calculation.

## Comparing Performance

All three implementations use 100 million iterations and report the time spent estimating π, excluding startup time. Run them on the same machine and runtime environment for a meaningful comparison; results may vary between runs.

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

## How to Run Mojo Using Podman

Build the Mojo container with Podman using the provided Containerfile:

```bash
podman build -t montecarlopi-mojo -f Containerfile.mojo .
podman run --rm -v "$PWD:/workspace:Z" -w /workspace montecarlopi-mojo mojo monte_carlo_pi.mojo
```

`Containerfile.mojo` starts from Ubuntu 22.04 and installs Mojo in an isolated Python 3.12 virtual environment with `uv`. The repository is mounted into the container when running the program. Optional local CA certificates can be added as `.crt` files under `certs/`.
