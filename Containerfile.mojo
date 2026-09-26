FROM ubuntu:22.04

RUN set -eux; \
        export DEBIAN_FRONTEND=noninteractive; \
        apt-get update; \
        apt-get install -y --no-install-recommends \
                ca-certificates \
                curl \
                gcc \
                libedit2 \
                libtinfo5 \
        ; \
        rm -rf /var/lib/apt/lists/*

# Add optional local CA certificates (for example, a corporate TLS proxy).
COPY certs/ /usr/local/share/ca-certificates/
RUN set -eux; \
        if find /usr/local/share/ca-certificates -type f -name '*.crt' -print -quit | grep -q .; then \
                update-ca-certificates; \
        fi

RUN set -eux; \
        curl --fail --silent --show-error --location \
                --output /tmp/uv-install.sh \
                https://astral.sh/uv/install.sh; \
        sh /tmp/uv-install.sh; \
        rm /tmp/uv-install.sh; \
        /root/.local/bin/uv venv --python 3.12 /opt/mojo; \
        /root/.local/bin/uv pip install \
                --no-cache \
                --python /opt/mojo/bin/python \
                mojo; \
        rm -rf /root/.cache/uv; \
        /opt/mojo/bin/mojo --version

# Keep Mojo isolated from Ubuntu's externally-managed system Python while making
# both Mojo and uv available to interactive shells.
ENV PATH=/opt/mojo/bin:/root/.local/bin:$PATH
