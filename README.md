# 🚀 Polyglot Performance Lab 

A systematic exploration of modern programming languages. I solve the same logic challenges in **Python, Go, and Rust** (and more) to compare execution speed, binary efficiency, and developer experience.

> **Goal:** To move beyond syntax and understand the mechanical sympathy of different runtimes—from interpreted Python to bare-metal Rust.

---

## 🏆 Global Leaderboard (Latest Benchmarks)
| Problem            | Winner (Time)  | Runner-up    | The "Slow" One   |
| :----------------- | :------------- | :----------- | :--------------- |
| **01-Hello-World** | 🦀 Rust (0.00s) | 🐹 Go (0.00s) | 🐍 Python (0.05s) |

---

## 🛠️ Infrastructure & Tech Stack
This lab is fully containerized and automated to ensure "Level Playing Field" benchmarks.
* **Languages**: Rust (1.94), Go (1.26), Python (3.13)
* **Runtime**: Docker (Multi-stage builds for slim images)
* **Automation**: Bash (Custom CLI for scaffolding and execution)

---

## 📅 Journey Log

### **Phase 1: Foundation**
- [x] **01-Hello-World**: Infrastructure setup. Verified the Dockerized environment and automated runner script.

---

## 🚀 How to Run
I've built a custom CLI suite under benchmarks/ to make running tests seamless.
1. **Setup:**
   ```bash
   git clone https://github.com/Karthick-Babu-0807/polyglot-performance-lab.git
   cd polyglot-performance-lab
   chmod +x benchmarks/*.sh
   ```
2. **Build the Lab:**
   This creates a multi-stage Docker image with all compilers and binaries.
   ```bash
   ./benchmarks/build.sh
   ```
3. **Run a Benchmark:**
   Pass the folder name of the problem you want to test.
   ```bash
   ./benchmarks/run.sh 01-hello-world
   ```

## 🏗️ Project Structure
```
.
├── 01-hello-world/    # Problem definitions
├── benchmarks/        # CLI Tooling (build, run, scaffold)
├── Dockerfile         # Multi-stage automated build
└── README.md
```

**Developed by Karthick Babu | 2026**