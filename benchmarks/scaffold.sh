#!/bin/bash

PROBLEM=$1
if [ -z "$PROBLEM" ]; then
    echo "Usage: ./scaffold.sh <problem-name>"
    exit 1
fi

echo "Creating scaffold for: $PROBLEM"

# 1. Create Folder Structure
mkdir -p "$PROBLEM/python"
mkdir -p "$PROBLEM/go"
mkdir -p "$PROBLEM/rust/src"

# 2. Python Boilerplate
cat <<EOF > "$PROBLEM/python/main.py"
print("Starting $PROBLEM (Python)...")
# TODO: Add logic here
EOF

# 3. Go Boilerplate
cat <<EOF > "$PROBLEM/go/main.go"
package main
import "fmt"

func main() {
    fmt.Println("Starting $PROBLEM (Go)...")
}
EOF

# 4. Rust Boilerplate (Cargo.toml + main.rs)
cat <<EOF > "$PROBLEM/rust/Cargo.toml"
[package]
name = "rust-solution"
version = "0.1.0"
edition = "2024"

[[bin]]
name = "rust-bin"
path = "src/main.rs"
EOF

cat <<EOF > "$PROBLEM/rust/src/main.rs"
fn main() {
    println!("Starting $PROBLEM (Rust)... ");
}
EOF

echo "✅ Folders and files created for $PROBLEM"
