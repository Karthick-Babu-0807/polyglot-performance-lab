#!/bin/bash

# Configuration
IMAGE_NAME="polyglot-lab"
PROBLEM=$1

if [ -z "$PROBLEM" ]; then
    echo "❌ Error: Please provide a problem name."
    echo "Usage: ./benchmarks/run.sh 01-hello-world"
    exit 1
fi

# The --rm flag ensures the container is deleted after the run
docker run --rm $IMAGE_NAME "$PROBLEM"