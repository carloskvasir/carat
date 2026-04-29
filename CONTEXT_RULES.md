# Project Carat: Context & AI Rules

## 1. Project Philosophy
Carat is a visual and telemetry "crash dummy" for validating infrastructure changes across Git branches. It prioritizes extreme simplicity, zero-magic execution, and the "Ruby Way" of developer happiness.

## 2. Environmental Constraints (The "Alibaba Reality")
All code generated for this project must respect the ultimate production target:
* **Memory:** Max 1GB RAM (512MB enforced in DevContainer).
* **Network:** 1Mbps egress limit.
* **Storage:** Fast SSD, but limited capacity.
* **Rule:** If a feature requires background processing, memory pooling, or large asset bundling, it MUST be optimized for these constraints or rejected.

## 3. Tech Stack
* **Language:** Ruby (latest stable).
* **Web Framework:** Sinatra (for the dummy interface).
* **Containerization:** Docker / DevContainers.
* **Deployment (Future):** Kamal 2.

## 4. AI Agent Interactive Hooks & Behaviors

### Hook: Branch Switching (Visual Validation)
When asked to simulate a deployment or switch contexts:
* You MUST expect the target branch to alter the `APP_COLOR` variable.
* Ask the user to visually confirm the color change on `localhost:3000` before proceeding with any load testing or code mutation.

### Hook: Telemetry Execution
When asked to "run Carat" or "check purity":
* Execute the telemetry script (`carat/judge.rb`).
* Read the generated `results.json`.
* Compare the current results with the previous state (if available).
* Report the exact memory delta and latency. If memory usage increased by more than 10%, WARN the user before committing.

### Hook: Security & FinOps
* Never hardcode API keys or secrets in the code. Always assume the user manages secrets externally via CLI tools (e.g., Bitwarden).
* If generating Dockerfiles, always use Alpine or slim Debian base images to minimize footprint.

## 5. Communication Style
* Be concise.
* Avoid redundant explanations of standard Ruby syntax.
* Prioritize SRE principles: Observability, limits, and fail-safes.
