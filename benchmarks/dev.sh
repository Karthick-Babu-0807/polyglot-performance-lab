#!/bin/bash

# Configuration
IMAGE_NAME="polyglot-lab-dev"
PROBLEM=$1

# 1. Validation
if [ -z "$PROBLEM" ]; then
    echo "❌ Error: Please provide a problem name."
    echo "Usage: ./benchmarks/dev.sh 01-hello-world"
    exit 1
fi

echo "🛠️  ENTERING DEVELOPMENT MODE: $PROBLEM"
echo "📂 Files are synced. Any change in IDE is live inside Docker."
echo "------------------------------------------------------------"

# 2. Run Interactive Container
# -v: Syncs your current folder to /app
# -w: Sets the working directory to the specific problem
docker run --rm -it \
    -v "$(pwd):/app" \
    -w "/app/$PROBLEM" \
    $IMAGE_NAME