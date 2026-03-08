#!/bin/bash

IMAGE_NAME="polyglot-lab"

echo "🛠️  1/2 Building Production Image..."
# We keep --force-rm here as a best practice for disk space
docker build --force-rm -t "$IMAGE_NAME" .

if [ $? -ne 0 ]; then
    echo "❌ Production Build Failed."
    exit 1
fi

echo "🛠️  2/2 Building Development Image (with Compilers)..."
# We target the 'dev' stage in your Dockerfile
docker build --target dev -t "$IMAGE_NAME-dev" .

if [ $? -eq 0 ]; then
    echo "✅ All builds successful!"
else
    echo "❌ Development Build Failed."
    exit 1
fi