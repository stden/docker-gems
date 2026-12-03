# Build and test Rust projects with current stable tools.
FROM rust:1.100.0

ARG BINSTALL_VERSION=1.29.0

# Install the security updates of the base image before the tools. The official image
# can be days behind the security repository of the distribution.
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends \
        build-essential ca-certificates clang curl git jq libssl-dev lld mold pkg-config protobuf-compiler \
    && rm -rf /var/lib/apt/lists/* \
    && rustup component add rustfmt clippy llvm-tools-preview

# Check the installer archive against the official release checksum.
# Delete the crate download caches. They hold crate sources that a scanner reports.
SHELL ["/bin/bash", "-o", "pipefail", "-c"]
RUN set -eu; \
    case "$(uname -m)" in \
        x86_64) binstall_sha=c8e8f2b51819b8b58603d38419898a610b9e571182a3344afe5e728004c62609 ;; \
        aarch64) binstall_sha=0c68315ba8b896fdcade22d1b570466a5c0f042bf16f7ca7f45a1cec6b47157f ;; \
        *) echo "Unsupported CPU architecture." >&2; exit 1 ;; \
    esac; \
    curl -fsSL --retry 3 \
        "https://github.com/cargo-bins/cargo-binstall/releases/download/v${BINSTALL_VERSION}/cargo-binstall-$(uname -m)-unknown-linux-musl.tgz" \
        -o /tmp/binstall.tgz; \
    echo "$binstall_sha  /tmp/binstall.tgz" | sha256sum -c -; \
    tar -xzf /tmp/binstall.tgz -C /usr/local/cargo/bin cargo-binstall; \
    rm /tmp/binstall.tgz; \
    cargo binstall --no-confirm --disable-telemetry --strategies crate-meta-data,compile sccache cargo-nextest cargo-audit; \
    rm -rf /usr/local/cargo/registry /usr/local/cargo/git

# Install prebuilt coverage, policy, database, and mutation tools. Do not compile them.
# sqlx-cli has no upstream release binaries. Use the signed cargo-quickinstall build.
# Delete the crate download caches again after the last installation.
RUN cargo binstall --no-confirm --disable-telemetry --strategies crate-meta-data \
        cargo-tarpaulin cargo-llvm-cov cargo-deny cargo-mutants \
    && cargo binstall --no-confirm --only-signed --disable-telemetry --strategies quick-install sqlx-cli \
    && rm -rf /usr/local/cargo/registry /usr/local/cargo/git

# Verify the tools at build time. A missing tool stops the build before publication.
RUN rustc --version && cargo --version && cargo-nextest --version

WORKDIR /workspace
CMD ["bash"]
