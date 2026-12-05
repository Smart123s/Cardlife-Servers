# syntax=docker/dockerfile:1

FROM rust:1-bookworm AS builder

WORKDIR /app

# Copy workspace manifests and source
COPY Cargo.toml Cargo.lock ./
COPY src ./src
COPY cl_auth ./cl_auth
COPY assets ./assets
COPY .git ./.git

RUN cargo build --release -p oj_cl_auth --bin oj_cl_auth

FROM debian:bookworm-slim AS runtime

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --shell /bin/bash appuser

WORKDIR /app

COPY --from=builder /app/target/release/oj_cl_auth /usr/local/bin/oj_cl_auth
COPY --from=builder /app/cl_auth/Rocket.toml /app/Rocket.toml
COPY --from=builder /app/assets /app/assets

ENV ROCKET_ADDRESS=0.0.0.0
ENV ROCKET_PORT=8001
ENV RUST_LOG=info

EXPOSE 8001

USER appuser

CMD ["oj_cl_auth"]
