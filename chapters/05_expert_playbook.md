# Chapter 5: Elevating to Mastery: Advanced Professional Playbook

Transitioning from a basic user to an **expert developer** with Claude Code requires mastering token economics, directory-filtering configurations, prompt optimization strategies, and robust secrets management. This playbook provides absolute guidelines to maximize execution speed, minimize billing expenses, and safeguard codebases.

---

## 1. The Rule of Token Keeping (RTK): High-Efficiency Dev Workflows

Tokens represent the fundamental unit of inputs and outputs in LLMs. In large developer repositories, recursive commands or raw file parses can create **Token Bloat**, which slows down execution and increases API usage.

Expert operators follow the **Rule of Token Keeping (RTK)** by wrapping system actions inside thin token-filtering proxies.

### The Golden Rule: Token-Optimized Command Wrappers
In this workspace, we have a custom tool called **RTK (Rust Token Killer)**. Always prefix your bash commands with `rtk`. If RTK has a dedicated filter for a command, it intercepts and compresses the output. If not, it executes raw. 

Using `rtk` achieves a **60% to 99% reduction in tokens** for common operations. Even inside command chains (using `&&`), prefix every step with `rtk`:

```bash
# ❌ Avoid token bloat (sends raw, sprawling logs):
git status && cargo test && git add .

# ✅ Correct - highly optimized (filters output streams directly):
rtk git status && rtk cargo test && rtk git add .
```

### RTK Direct Savings Metrics:
- **`rtk cargo test` / `rtk jest` (90-99% savings)**: Intercepts verbose success logs; parses and prints **failures only**.
- **`rtk git status` / `rtk git diff` (59-80% savings)**: Serves ultra-compact file maps and line diffs.
- **`rtk tsc` / `rtk lint` (80-84% savings)**: Automatically groups compiler and format errors by target file codes.
- **`rtk ls <path>` (65% savings)**: Renders compact directory trees rather than verbose long-forms.

---

## 2. Managing Workspace Noise with `.claudeignore`

Just as you use `.gitignore` to prevent committing unnecessary files, you must use `.claudeignore` to block Claude Code from parsing and indexing bloated directories.

If a directory is not ignored, the agent might run broad scans that pull huge chunks of binary data, images, or build targets into the conversational prompt window.

**Create a robust `.claudeignore` file inside your project root compiling these matches**:
```text
# Exclude build targets and compilation outputs
dist/
build/
target/
.next/
out/

# Suppress package manager folders
node_modules/
.pnpm-store/

# Ignore binary resources, images and media packages
*.png
*.jpg
*.jpeg
*.pdf
*.zip
*.tar.gz

# Exclude local caches and telemetry logs
.cargo/
.gradle/
.turbo/
*.log
```

---

## 3. High-Efficiency Prompt Caching Mechanics

Claude Code utilizes **Anthropic Prompt Caching** to speed up operations. The first ~1,024 to 2,048 tokens (the system system files, `CLAUDE.md`, directory layout, and initial chat history) are placed in a warm memory cache.

```text
Prompt 1 (System + CLAUDE.md)  ──>  [ Stores in cache ]  ──>  Fast & cheap
Prompt 2 (Task Instruction)    ──>  [ Reads from cache ]  ──>  Instant execution
```

### The Caching Rules for Experts:
1. **Group your work**: Instead of opening new terminal runs for minor changes, complete consecutive changes in a single interactive REPL thread to benefit from cache hits.
2. **Limit workspace changes**: Frequent, massive changes to code files invalidate the cache, forcing the engine to compile and re-index the workspace. Git-stage your changes incrementally.
3. **Use `/compact` frequently**: When threads grow long, type `/compact` to compress the history. This creates a fresh, cached summary baseline that simplifies subsequent prompts.

---

## 4. Secrets Safeguarding & Sandboxed Security

When using AI agents, leaking API keys or system secrets (such as `.env` configurations or database credentials) is a serious risk.

### Secrets Protection Guidelines:
- **Configure Exclusions**: Ensure `.env`, `credentials.json`, or `secrets.yml` match patterns inside `.claudeignore`.
- **Environment-based keys**: Load configurations through environment variables or CLI arguments rather than hardcoding them in files. Claude Code can pull these variables from the shell safely without committing them back to version control.
- **Inspect diffs before committing**: Always run `rtk git diff` before committing to verify no keys were accidentally committed during changes.
