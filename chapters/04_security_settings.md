# Chapter 4: Under the Hood: Security, Settings & Permissions

Operating an autonomous coding agent directly inside your local development terminal requires a robust, transparent, and highly configurable security and permission model. Claude Code guarantees complete control over its access lines through systematic settings hierarchies, command search-match allowlists, and execution hooks.

---

## 1. Global vs. Local Settings Hierarchy

Claude Code resolves its active settings and tool permissions by checking and combining parameters across two distinct configurations:

```text
       ~/.claude/settings.json             [Global Settings]
                  │
                  ▼
         [Project Folder]
       .claude/settings.json              [Local / Repository Settings]
```

### A. Global Configuration (`~/.claude/settings.json`)
This houses settings that apply across your entire operating system, regardless of which workspace or directory you start Claude Code in.
- **Identity & Accounting**: Billing gates, default token limits, and Anthropic API keys.
- **Engine Selection**: Defaults for chosen LLMs (e.g. Sonnet 4.6, Opus 4.7) and speed priorities.
- **Developer Settings**: Global terminal themes, styling features, and telemetry tracking toggles.

### B. Project Local Configuration (`.claude/settings.json`)
Placed at your codebase's root directory, this overrides global setups and acts as a code-controlled, project-specific manual.
- **Project Limits**: Token ceiling controls for thread sizes, preventing recursive script loops in that codebase.
- **Local Allowlist Rules**: Defining which test framework or compilation steps are pre-trusted.
- **Lifecycle Overrides**: Defining execution shell hooks triggers unique to that project structure.

---

## 2. Security & The Permission Architecture

By default, Claude Code enforces a **Zero Trust** security posture. Whenever it wants to run a shell command, read/edit files, or fetch a website, it halts and asks for your direct permission:

```text
Command Request: [npm run build]
   └─ Approved? [Yes / No / Auto-approve]
```

### Eliminating Prompt Fatigue via Allowlists
Confirming every command can slow down flow. To speed up execution, you can define **Allowed Commands Allowlists** using regular expression matchers in your local `.claude/settings.json`:

```json
{
  "permissions": {
    "allowedCommands": [
      "^npm run test$",
      "^cargo test$",
      "^git status$",
      "^git diff( --[a-zA-Z0-9-]+)?$"
    ],
    "autoApproveOnlyListed": true
  }
}
```

* **Dynamic Safe Commands**: Any command matching the regex strings (e.g. standard tests or git statuses) executes immediately without asking.
* **Regex Protection**: Strict patterns (like using anchor elements `^` and `$`) prevent command injection attacks (e.g., bypassing approvals via suffix appends like `npm run test && rm -rf /`).

---

## 3. Shell Execution Hooks

Automation is supercharged in Claude Code by wiring native processes directly into execution lifecycle events. This is managed under the `"hooks"` key in local configs.

```json
{
  "hooks": {
    "onEnter": "git pull origin main --rebase || echo 'Could not fetch remote branch updates'",
    "onTaskComplete": "rtk lint -- --fix && rtk prettier --write ."
  }
}
```

### Common Hook Triggers:
1. **`onEnter`**: Triggered when interactive sessions initialize. Useful to ensure local branches are up-to-date or to launch back-end mock services.
2. **`onTaskComplete`**: Triggered immediately after the agent finishes a coding task successfully. Best practice is to run formatting checkers (ESLint, Prettier, or Clippy) automatically to verify code quality.
3. **`onExit`**: Run cleanups, wipe temporary directories, or spin down test databases when closing the CLI.
