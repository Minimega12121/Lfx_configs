#!/bin/bash

# Script to run WASI tests in WasmEdge Docker container

set -e  # Exit on any error

cd WasmEdge

echo "Starting WasmEdge WASI test automation..."

# Run Docker container with the build and test commands
sudo docker run -it --rm \
    -v $(pwd):/root/wasmedge \
    wasmedge/wasmedge:latest \
    bash -c "
        cd /root/wasmedge && \
        mkdir -p build && \
        cd build && \
        cmake -DCMAKE_BUILD_TYPE=Release -DWASMEDGE_BUILD_TESTS=ON .. && \
        make -j16 && \
        ctest -V -R wasiTests
    "