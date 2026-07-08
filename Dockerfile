FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# 1. Install standard build tools and the ARM64 cross-compiler
RUN apt-get update && apt-get install -y \
    build-essential cmake ninja-build git curl zip unzip tar \
    pkg-config gcc-aarch64-linux-gnu g++-aarch64-linux-gnu \
    python3 python3-pip yasm nasm \
    && rm -rf /var/lib/apt/lists/*

# 2. Install Meson
RUN pip3 install meson --break-system-packages

# 3. Bootstrap vcpkg
WORKDIR /opt
RUN git clone https://github.com/microsoft/vcpkg.git
WORKDIR /opt/vcpkg
RUN ./bootstrap-vcpkg.sh

# 4. Build FFmpeg for ARM64 via vcpkg
# Tip: You can append features here, e.g., ffmpeg[x264,vpx]:arm64-linux
RUN ./vcpkg install ffmpeg:arm64-linux

# 5. Set up the workspace for your code
WORKDIR /workspace
