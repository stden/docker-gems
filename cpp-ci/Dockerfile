# Build C and C++ projects in CI: GCC 14, CMake, Ninja, ccache, and mold.
FROM ubuntu:26.04

# Install security updates of the base image, then the build tools. The default cc is GCC 15.
# For GCC 14, use gcc-14 and g++-14.
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
      ca-certificates build-essential gcc-14 g++-14 cmake ninja-build ccache mold \
      pkg-config libssl-dev jq python3-venv git && \
    rm -rf /var/lib/apt/lists/*

# Verify the tools at build time. A missing tool stops the build before publication.
RUN gcc-14 --version && g++-14 --version && cmake --version && ninja --version && \
    ccache --version && mold --version

WORKDIR /workspace
CMD ["bash"]
