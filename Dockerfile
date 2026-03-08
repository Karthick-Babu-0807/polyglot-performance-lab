# --- Stage 1: Build All Rust Problems ---
FROM rust:1.94-slim AS rust-builder
WORKDIR /app
COPY . .
# Find every rust folder and build it
RUN for d in */rust/; do \
    if [ -d "$d" ]; then \
        echo "Building Rust: $d"; \
        cd "$d" && cargo build --release && cd ../..; \
    fi; \
done

# --- Stage 2: Build All Go Problems ---
FROM golang:1.26-bookworm AS go-builder
WORKDIR /app
COPY . .
# Find every go folder and build it
RUN for d in */go/; do \
    if [ -d "$d" ]; then \
        echo "Building Go: $d"; \
        go build -o "$d/go-bin" "$d/main.go"; \
    fi; \
done

# --- Stage 3: Final Runner ---
FROM python:3.13-slim
WORKDIR /app
RUN apt-get update && apt-get install -y time bash && rm -rf /var/lib/apt/lists/*
COPY . .

# Copy all compiled binaries from builders
COPY --from=rust-builder /app /app
COPY --from=go-builder /app /app

RUN chmod +x benchmarks/runner.sh
ENTRYPOINT ["/bin/bash", "/app/benchmarks/runner.sh"]


# --- DEVELOPMENT STAGE ---
# This stage is for your dev.sh script
FROM python:3.13-slim AS dev
WORKDIR /app

# Install basic build tools
RUN apt-get update && apt-get install -y git build-essential curl

# Copy Go and Rust compilers from the builder stages
COPY --from=go-builder /usr/local/go /usr/local/go
COPY --from=rust-builder /usr/local/rustup /usr/local/rustup
COPY --from=rust-builder /usr/local/cargo /usr/local/cargo

# Update PATH so the shell can find go and cargo
ENV PATH="/usr/local/go/bin:/usr/local/cargo/bin:${PATH}"
ENV RUSTUP_HOME=/usr/local/rustup
ENV CARGO_HOME=/usr/local/cargo

ENTRYPOINT ["/bin/bash"]