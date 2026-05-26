# Chapter 2: Command & Control

## 1. Operating Modes: Interactive vs. Non-Interactive CLI

Claude Code is versatile and adapts directly to your active developer workflow via two primary operational mechanisms:

### A. The Interactive Shell (REPL Mode)
Triggered by running the base command:
```bash
claude
```
This spawns a stateful, interactive terminal loop dashboard. 
* **State Preservation**: The session keeps a rolling memory of conversations, directory structures, and staged files.
* **Console Experience**: Features rich multi-line text input fields, scrollback pagination, syntax-highlighted code outputs, and animated task spinner modules representing tool executions.
* **Real-time Interrupts**: At any point during a running background subagent process, hitting `Ctrl + C` immediately intercepts the active tasks lifecycle and gives hands-on CLI control back to you.

### B. Non-Interactive Command Piping
Triggered by passing instructions directly inside command quotes:
```bash
claude "fix imports in App.tsx and run pnpm lint --fix"
```
* **Automation**: Perfect for quick, one-shot code updates or scripting in custom developer utilities.
* **Pipeline Integration**: Can be chained with standard shell scripts or wired into developer environments (like CI/CD validation steps) to enforce quality blocks.
* **CLI Flags**: Supports useful execution overrides, such as `--auto-approve` (bypasses tool prompts for trusted environments or scripted runbooks).

---

## 2. Interactive Slash Commands: Utility Overrides

Interactive sessions support specialized instant-action slash commands that execute operations immediately inside the console without burning LLM input/output tokens:

| Command | Action Description | Best Practice & Pro-Tips |
| :--- | :--- | :--- |
| **`/help`** | Displays the standard CLI features documentation guide and commands index list. | Run this to check active shortcuts and key configurations. |
| **`/clear`** | Clears the current physical terminal interface viewport buffer. | This does not wipe conversational history context from active memory; it simply cleans your screen. |
| **`/compact`** | Compacts the conversational history thread context manually. | Re-summarizes historical logs to free up massive amounts of active prompt tokens. Essential for long debugging sessions. |
| **`/fast`** | Toggles high-speed mode (available on Opus models). | Activates faster output generation timings while remaining in high-fidelity reasoning layers. |
| **`/model`** | Shows the active LLM engine or toggles models (Sonnet vs. Opus). | Switch to faster models for minor changes (Sonnet) or advanced reasoning (Opus) for architectural planning. |
| **`/config`** | Opens an interactive configuration panel. | Configure preferences like themes, telemetry flags, or localized keybindings paths. |

---

## 3. The Core Tool Ecosystem: Capabilities & Mechanics

Claude Code achieves its goals by selecting and executing specialized system tools. Understanding the mechanics of these tools allows you to guide the developer agent precisely:

### 1. Bash Tool (The Subprocess Runner)
* **Under the Hood**: Spawns standard OS subprocesses inheriting the environment of your primary shell session.
* **Buffer & Output Catching**: Rather than polluting your terminal with long-running output logs, the Bash tool streams logs to a sandboxed buffer. If a command runs extensively, the agent pauses, reviews the cumulative logs, and decides whether to continue or abort to prevent infinite loop scenarios.
* **Command Chains**: Can chain multiple commands using standard shell operators (`&&`, `||`, `;`), which is incredibly efficient for running compile-and-test steps sequentially.

### 2. Surgical File Editors (`Read`, `Write`, `Edit`)
* **`Read` (The Scope Slicer)**: Pages code files. To avoid loading massive files and bloating tokens, it supports optional line offset limits.
* **`Write` (The Rewriter)**: Creates new workspace files or completely overwrites targets.
* **`Edit` (The Scalpel)**: The most advanced local tool. Instead of sending full code payloads over the wire, it uses exactly defined **search-and-replace block matchers**:
  ```text
  <<<<<<< ORIGINAL
  const isAvailable = (status) => status === 'pending';
  =======
  const isAvailable = (status) => status === 'pending' || status === 'active';
  >>>>>>> UPDATED
  ```
  If the original block is not unique, the match fails, forcing the agent to fetch more unique context lines before attempting another edit.

### 3. Web Intelligence & Fetching (`WebSearch`, `WebFetch`)
* **`WebSearch`**: Executes query indexing across external search search engines to bring in up-to-date knowledge beyond static training cutoffs.
* **`WebFetch`**: Retreives raw URL pages, refines structural HTML markup into clean, readable Markdown blocks, and feeds them as pure document context straight into the prompt memory layer.

### 4. Background Schedulers (`CronCreate`, `CronList`, `CronDelete`)
* **Dynamic Schedulers**: Allows staging alarms, reminder events, or scheduling recurring background scripts right inside the active session. The agent will wake up at defined intervals to run tests or perform periodic monitoring tasks.
