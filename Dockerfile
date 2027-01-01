FROM node:22-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update \
    && apt install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && npm install -g freebuff \
    && npm cache clean --force

WORKDIR /workspace

CMD ["freebuff"]
