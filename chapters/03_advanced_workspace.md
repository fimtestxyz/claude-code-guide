# Chapter 3: System Memory & Advanced Workspace Patterns

To achieve maximum synergy with Claude Code, you must look outside of individual prompt commands and leverage its sophisticated **workspace coordination framework**. This framework relies on static files, working directory profiles, and branch isolations to align Claude Code's agentic execution perfectly with your project boundaries.

---

## 1. Documentation-Driven Alignment: `CLAUDE.md` vs. `MEMORY.md`

Claude Code searches for and ingests two highly specific markdown files located in your project's root folder. These act as the steering wheel and memory block of the AI agent:

```text
               ┌───────────────────────┐
               │    Developer Agent    │
               └───────────┬───────────┘
                           │
             ┌─────────────┴─────────────┐
             ▼                           ▼
 ┌───────────────────────┐   ┌───────────────────────┐
 │       CLAUDE.md       │   │       MEMORY.md       │
 ├───────────────────────┤   ├───────────────────────┤
 │ Permanent Manifesto   │   │ Mutable Scratchpad    │
 │   - Build Commands    │   │   - Active Goals      │
 │   - Test Frameworks   │   │   - Known Quirks      │
 │   - Styling Rules     │   │   - Incident History   │
 └───────────────────────┘   └───────────────────────┘
```

### A. The Blueprint: `CLAUDE.md` (Checked into git)
`CLAUDE.md` represents your project's permanent technical manifesto. It is checked into vision control and shared across the entire developer team. Whenever Claude Code launches, it reads this file to align itself with your stack without guessing.

**Crucial Sections to Include**:
* **Compilation and Build Commands**: Run loops, compilers, dev server commands (e.g., `npm run dev`, `cargo build`).
* **Test Suite Commands**: Full or targeted runs (e.g., `vitest run`, `gradlew test`).
* **Rigid Code Styling Preferences**: ESLint rules, formatting packages (Prettier, Biome), indentation structures (2 spaces, tabs).
* **Guiding Patterns**: Design conventions (e.g. absolute paths only, avoiding deprecated library scopes).

*Example `CLAUDE.md` template*:
```markdown
# Project Name: API Engine
## Commands
- Build: `cargo build`
- Format: `cargo fmt`
- Test: `cargo test`
- Lint: `cargo clippy`

## System Guidelines
- Always use absolute paths for imports.
- Never mock network connections; use dynamic test-containers.
- Errors must be mapped to corporate system codes in `errors.rs`.
```

### B. The Scratchpad: `MEMORY.md` (Ignored or tracked local scratchpad)
Whereas `CLAUDE.md` defines static regulations, `MEMORY.md` represents dynamic conversational recall. It is the agent's active workspace memory block that carries context between isolated execution threads.

**Key Responsibilities**:
* **Task State Tracking**: Enumerates completed steps, what's currently in progress, and what remains pending.
* **Architectural Findings**: Discoveries related to complex legacy modules, obscure database linkages, or hardcoded configurations.
* **Incident History**: Diagnostic reports from previous runtime failures. When Claude encounters a bug that it has resolved in past sessions, `MEMORY.md` provides instant recipes to skip long discovery chains.

---

## 2. Advanced Isolation via Git Worktrees

When working on active development branches, a common issue is switching context—e.g., stopping active implementation to address an urgent production bug. This usually requires stashing messy files or creating premature commits. 

Claude Code provides built-in isolation using **Git Worktrees**:

* **`EnterWorktree`**: Creates an completely isolated workspace directory on a parallel branch under `.claude/worktrees/[branch-name]`. Claude Code temporarily relocates its active terminal lifecycle directly into this worktree.
* **`ExitWorktree`**: Wipes or preserves your current environment coordinates, merges modified code trees securely back into main pipelines, deletes the worktree folder, and restores context layout back to the repository's base directory.

### Structural Benefits:
1. **Directory Zero-Pollution**: Any dependencies generated during secondary runs never pollute your primary workspace folder.
2. **Parallel Testing**: You can compile and evaluate fixes in the worktree while your primary terminal continues running local dev servers undisturbed.

---

## 3. Keyboard Shortcut Tuning: `keybindings.json`

Interactive CLI efficiency can be supercharged by editing custom terminal keybind settings. These are managed locally in `~/.claude/keybindings.json`.

```json
{
  "keybindings": [
    {
      "key": "ctrl+s",
      "command": "session.submitQuery",
      "when": "inputFocus"
    },
    {
      "key": "ctrl+alt+c",
      "command": "session.cancelTask",
      "when": "taskRunning"
    },
    {
      "key": "up",
      "command": "history.previous",
      "when": "!inputFocus"
    }
  ]
}
```

By customizing key combinations, you can submit complex prompts, toggle search triggers, or abort running processes instantly.
