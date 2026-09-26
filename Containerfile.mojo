FROM ubuntu:22.04

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN set -eux; \
        export DEBIAN_FRONTEND=noninteractive; \
        apt-get update; \
        apt-get install -y --no-install-recommends \
                ca-certificates \
                curl \
                libedit-dev \
                python3 \
        ; \
        rm -rf /var/lib/apt/lists/*

RUN set -eux; \
        curl --fail --silent --show-error --location https://astral.sh/uv/install.sh | sh -; \
        /root/.local/bin/uv pip install --system mojo

ENV PATH=/root/.local/bin:$PATH

WORKDIR /app
COPY monte_carlo_pi.mojo /app/monte_carlo_pi.mojo

CMD ["mojo", "monte_carlo_pi.mojo"]
