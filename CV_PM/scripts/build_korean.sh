#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
SRC_DIR="$PROJECT_ROOT/src"
BUILD_DIR="$PROJECT_ROOT/build"

mkdir -p "$BUILD_DIR"

echo "Building Korean CV..."
xelatex -interaction=nonstopmode -output-directory="$BUILD_DIR" "$SRC_DIR/cvkorean.tex"

echo "Done! PDF saved to $BUILD_DIR/cvkorean.pdf"
