# The official Rust image has the stable compiler and rustup.
FROM rust:latest

# rustfmt and clippy are optional toolchain components not in the default install.
# rustup component add fetches them from the same channel as the compiler.
RUN rustup component add rustfmt clippy \
    && rustc --version \
    && cargo --version \
    && rustfmt --version \
    && cargo clippy --version

WORKDIR /workspace
CMD ["bash"]
