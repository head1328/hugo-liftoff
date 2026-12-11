FROM mcr.microsoft.com/devcontainers/base:trixie

ARG HUGO_VERSION
ARG TARGETARCH

RUN curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-${TARGETARCH}.tar.gz" \
    | tar -xz -C /usr/local/bin hugo \
 && hugo version

# Codeberg accepts only the mldsa44-ed25519 key, which trixie's OpenSSH
# does not support.
RUN echo "deb http://deb.debian.org/debian trixie-backports main" > /etc/apt/sources.list.d/backports.list \
 && apt-get update \
 && apt-get install -y --no-install-recommends -t trixie-backports openssh-client \
 && rm -rf /var/lib/apt/lists/* \
 && ssh -Q key | grep -q mldsa44
