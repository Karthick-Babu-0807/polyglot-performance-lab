#!/bin/bash

# Configuration
PROBLEM=$1
TIME_FORMAT="Time: %es | Max RAM: %M KB"

# Validation
if [ -z "$PROBLEM" ]; then
    echo "❌ Error: No problem folder specified."
    echo "Usage: docker run polyglot-lab <problem-folder>"
    exit 1
fi

if [ ! -d "$PROBLEM" ]; then
    echo "❌ Error: Folder '$PROBLEM' not found."
    exit 1
fi

echo "--- 🚀 POLYGLOT BENCHMARK: $PROBLEM ---"

# --- 1. Python ---
# We use 'python3 -u' to ensure output isn't buffered (real-time updates)
if [ -f "$PROBLEM/python/main.py" ]; then
    echo -n "🐍 Python: "
    /usr/bin/time -f "$TIME_FORMAT" python3 -u "$PROBLEM/python/main.py" > /dev/null
else
    echo "🐍 Python: [Not Found]"
fi

# --- 2. Go ---
GO_BIN="$PROBLEM/go/go-bin"
if [ -f "$GO_BIN" ]; then
    echo -n "🐹 Go:     "
    /usr/bin/time -f "$TIME_FORMAT" "$GO_BIN" > /dev/null
else
    echo "🐹 Go:     [Not Found]"
fi

# --- 3. Rust ---
# Improved dynamic binary discovery
RUST_BIN=$(find "$PROBLEM/rust/target/release" -maxdepth 1 -type f -executable ! -name "*.d" | head -n 1)

if [ -n "$RUST_BIN" ] && [ -f "$RUST_BIN" ]; then
    echo -n "🦀 Rust:   "
    /usr/bin/time -f "$TIME_FORMAT" "$RUST_BIN" > /dev/null
else
    echo "🦀 Rust:   [Not Found]"
fi

echo "---------------------------------------------"