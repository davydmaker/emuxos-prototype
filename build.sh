#!/bin/bash

set -e

echo "EmuxOS Build Script"

mkdir -p build
cd build

cmake ..

# Build for macOS or Linux
if [[ "$OSTYPE" == "darwin"* ]]; then
    make -j$(sysctl -n hw.ncpu)
else
    make -j$(nproc)
fi

echo ""
echo "Build completed successfully!"
echo ""
echo "Run: ./build/emuxos"
