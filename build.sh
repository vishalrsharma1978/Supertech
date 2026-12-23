#!/bin/bash

# Create build directory
mkdir -p build

# Copy all HTML, CSS, JS, and media files to build directory
cp -v *.html build/ 2>/dev/null || true
cp -rv assets build/ 2>/dev/null || true
cp -rv imgs build/ || exit 1
cp -rv css build/ 2>/dev/null || true
cp -rv images build/ 2>/dev/null || true
cp -rv js build/ 2>/dev/null || true
cp -rv vendor build/ 2>/dev/null || true

# Verify build directory was created
if [ -d "build" ] && [ "$(ls -A build)" ]; then
    echo "✓ Build directory created successfully with files:"
    ls -la build/ | head -20
    exit 0
else
    echo "✗ Build directory is empty!"
    exit 1
fi
