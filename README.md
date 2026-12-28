# Dotfiles: Space Gray & Pastel Zen

A minimal, high-performance terminal workspace designed for Java and backend development, microservices, containerized workflows, and keyboard-driven efficiency. Built around an Apple Space Gray (`#1c1c1e`) foundation with muted Pastel Zen accents to eliminate eye strain during extended development sessions.

---

## Overview

- **Terminal:** [Ghostty](https://ghostty.org/) with GPU acceleration, borderless window layout, switchable themes (`Solarized Dark - Vivid` active and `Pastel Zen - Vino`), subtle GLSL shaders (optional/disabled for performance), and built-in split management.
- **Editor:** [Neovim](https://neovim.io/) configured as a full-featured Java IDE (Eclipse JDTLS with Java 25 runtime daemon, multi-JDK targeting, JUnit test runner, DAP debugger, end-of-line CodeLens usage counters, database management, in-editor HTTP client, `snacks.nvim`, `nvim-highlight-colors`, and `todo-comments.nvim`).
- **Git & Security:** [git-delta](https://dandavison.github.io/delta/) syntax-highlighted diffs (`Monokai Extended` + `zdiff3` conflicts) and [gitleaks](https://gitleaks.io/) secret scanning via [pre-commit](https://pre-commit.com/).
- **Multiplexer & Worktrees:** [Herdr](https://herdr.dev/) (`gruvbox` theme) paired with [gwq](https://github.com/d-kuro/gwq) for parallel branch/worktree workflows.
- **Shell and Prompt:** [Zsh](https://www.zsh.org/) and [Starship](https://starship.rs/) with cross-terminal history synchronization, real-time autosuggestions, fuzzy searching, and container context detection.
- **Browser:** [Qutebrowser](https://qutebrowser.org/) keyboard-driven browser matching the Space Gray and Pastel theme, with forced dark mode and built-in adblocking.
- **Terminal Utilities:** [lazydocker](https://github.com/jesseduffield/lazydocker), [lazygit](https://github.com/jesseduffield/lazygit), and [fx](https://fx.wtf/) interactive JSON viewer.

---

## Color Palette

Ghostty supports two custom themes in `ghostty/.config/themes/` (`Solarized Dark - Vivid` active and `Pastel Zen - Vino` alternate), while Neovim (`Catppuccin Mocha`) and Starship share the Pastel Zen accents:

| Color Name | Hex Code | Role |
| :--- | :--- | :--- |
| Deep Oceanic (`Solarized Dark - Vivid`) | `#031219` / `#91a8aa` | Active Ghostty background & primary foreground |
| Deep Wine (`Pastel Zen - Vino`) | `#1a080c` / `#ffffff` | Alternate Ghostty background & primary foreground |
| Surface Dark | `#2c2c2e` | Inactive tabs, floating panels, elevated surfaces |
| Selection Slate | `#363a4f` / `#002831` | Visual mode selections, cursorline highlights |
| Muted Silver | `#dcdbe6` | Secondary text, general identifiers |
| Zen Mint | `#b8e0d2` | Running containers, HTTPS indicators, successful tests |
| Ice Blue | `#b6d0e2` | Active tabs, directory paths, ports and links |
| Soft Pink | `#f2b8c6` | Errors, warnings, stopped services |
| Vanilla Yellow | `#ead6a8` | Search matches, hint badges, caution states |
| Lavender | `#cbb8e6` | Git branches, caret navigation mode, keywords |
| Muted Purple | `#5c5a6e` | Autosuggestions, comments, dimmed line numbers |

---

## Repository Structure

```text
dotfiles/
├── .gitleaks.toml                  # Gitleaks secret-scanning allowlists
├── .pre-commit-config.yaml         # Pre-commit hook configuration (gitleaks)
├── ghostty/
│   └── .config/
│       ├── config.ghostty          # Terminal appearance, keybindings, and padding
│       ├── themes/
│       │   ├── Pastel Zen - Vino   # Alternate wine-tinted Pastel Zen theme
│       │   └── Solarized Dark - Vivid  # Active craftzdog vivid Solarized theme
│       └── shaders/
│           └── astra-space.glsl    # Subtle 3D perspective starfield shader (8% density)
├── git/
│   ├── .gitconfig                  # Delta pager, zdiff3 merge conflicts, colorMoved
│   └── .config/git/delta.gitconfig # Delta line-numbers, decorations, Monokai syntax
├── herdr/
│   └── .config/herdr/config.toml   # Herdr multiplexer base config (gruvbox, symbol status)
├── nvim/
│   ├── init.lua                    # Editor entry point
│   ├── lazy-lock.json              # Plugin manager lockfile
│   └── lua/
│       ├── config/
│       │   ├── keymaps.lua         # Buffer cycling, register-0 paste, AI context yanking
│       │   └── options.lua         # Global options, leader key, persistent undo
│       └── plugins/
│           ├── completion.lua      # Blink.cmp engine, Copilot, autopairs, surround
│           ├── ide-tools.lua       # JDTLS, Neotest, DAP, Dadbod UI, Kulala REST, Symbol Usage
│           ├── lsp.lua             # Mason, LSP servers, Snacks LSP references/implementations
│           ├── markdown.lua        # image.nvim, render-markdown, markdown-preview
│           ├── navigation.lua      # Snacks (picker/indent/words/lazygit), Neo-tree, Harpoon, Oil, ToggleTerm
│           ├── theme.lua           # Auto-synced theme (Solarized Osaka Vivid / Catppuccin Pastel Zen)
│           └── ui.lua              # Bufferline, Lualine, Noice, highlight-colors, todo-comments, Alpha
├── qutebrowser/
│   └── .config/
│       └── qutebrowser/
│           └── config.py           # Browser theme, forced dark mode, Adblock configuration
├── starship/
│   └── .config/
│       └── starship.toml           # Prompt layout with dynamic ANSI palette synced to Ghostty
├── zsh/
│   └── .zshrc                      # Shared history, completions, autosuggestions, PATH
└── install.sh                      # Cross-platform installation script (macOS and Linux)
```

---

## Configuration Details

### Ghostty
- **Themes:** Includes two custom themes in `ghostty/.config/themes/` (`Solarized Dark - Vivid` active by default, `Pastel Zen - Vino` commented in `config.ghostty` for one-line switching + `Ctrl + Shift + ,`); Starship (`[palettes.ghostty]`) and Neovim (`theme.lua`) automatically follow whichever theme is active.
- **Window Layout:** Borderless (`gtk-titlebar = false`) with typography set to `PlemolJP Console NF` at `10pt` (`JetBrainsMono Nerd Font` commented as fallback) with `5%` vertical cell expansion.
- **Padding & Opacity:** Calibrated to `window-padding-x = 8`, `window-padding-y = 6`, `background-opacity = 0.80`, and `background-blur = 35` for crisp readability and transparency.
- **Shader:** `astra-space.glsl` implements a 3D perspective starfield with smooth forward motion (stars traveling towards the viewer with depth scaling and subtle radial streak), delicate pinpoint stars, and sRGB luminance masking so stars never render behind text.
- **Split Management:**
  - `Ctrl + Shift + D`: Split vertically (open new pane to the right).
  - `Ctrl + Shift + E`: Split horizontally (open new pane below).
  - `Ctrl + Shift + Z`: Toggle split zoom (maximize focused pane, toggle back).
  - `Ctrl + Alt + Arrow Keys`: Move focus between active panes.
  - `Ctrl + Shift + W`: Close active pane.

### Neovim
- **Java Language Server (JDTLS):**
  - Powered by Eclipse JDTLS executing on a dedicated Java 25 daemon.
  - Multi-JDK runtime configuration supporting compilation targets across Java 8, Java 17, Java 21, and Java 25.
  - Dynamic discovery via `/usr/libexec/java_home` on macOS and `/usr/lib/jvm` on Linux.
- **Inline Reference Counters (`symbol-usage.nvim`):**
  - Displays real-time references and implementations right-aligned at the end of definitions.
- **Test Automation (`neotest` and `neotest-java`):**
  - `<leader>tt`: Run nearest test method.
  - `<leader>tf`: Run current test class.
  - `<leader>ts`: Toggle test summary sidebar.
  - `<leader>to`: Open test output window.
- **Interactive Debugger (`nvim-dap`):**
  - Standard JDWP debugging for Java processes with automated DAP-UI teardown on process exit.
  - Stepping shortcuts: `<leader>db` (toggle breakpoint), `<leader>dc` (continue), `<leader>do` (step over), `<leader>di` (step into), `<leader>dq` (terminate).
- **Database Client (`vim-dadbod` and `vim-dadbod-ui`):**
  - `<leader>D`: Toggle database connections sidebar.
  - `<leader>Df`: Find query buffers.
- **REST Client (`kulala.nvim`):**
  - Native execution of `.http` and `.rest` files directly within buffers.
  - `<leader>Rs`: Dispatch HTTP request under cursor and inspect latency, headers, and formatted JSON response.
- **Autocompletion (`blink.cmp`):**
  - Instant LSP, snippets, and buffer completions.
  - `Ctrl + e`: Dismiss/hide completion popup without inserting characters or extra spaces.
  - `Ctrl + Space`: Reopen/trigger completion list manually in Insert mode.
- **File, Code, and Buffer Navigation (`snacks.nvim`, `neo-tree`, `harpoon`, `bufferline`):**
  - `Ctrl + d` / `Ctrl + u`: Half-page scroll down / up with centered viewport cursor (`zz`).
  - `<leader><leader>`: Fuzzy search project files via `Snacks.picker.files()` (includes hidden files).
  - `<CR>` on image files in `Snacks.picker` files opens the image in the system viewer (`xdg-open`).
  - `<leader>fg` / `<leader>fb` / `<leader>fd` / `<leader>gs`: Live grep, open buffers, diagnostics, and Git diff hunks via `Snacks.picker`.
  - `<leader>gg`: Open `lazygit` inside Neovim via `Snacks.lazygit()`.
  - `]]` / `[[`: Jump between references of the symbol under cursor (`Snacks.words`).
  - `<leader>st`: Search `TODO`/`FIXME`/`HACK`/`NOTE` comments (`todo-comments.nvim`).
  - `<leader>yf` / `<leader>cc`: Yank `path:line` or visual selection as a Markdown code block for AI chats.
  - `<leader>p` / `<leader>P`: Paste from yank register (`"0`) so deletions don't overwrite copied text.
  - `<leader>e`: Toggle Neo-tree file explorer.
  - `<leader>bd` or `<leader>x`: Close current buffer without destroying window splits.

### Git, Security, and Herdr
- **Git Delta (`git/.gitconfig`, `git/.config/git/delta.gitconfig`):** Uses `delta` as the default pager with line numbers, `Monokai Extended` syntax highlighting, `zdiff3` merge conflict markers, and `colorMoved = default`.
- **Secret Scanning (`.pre-commit-config.yaml`, `.gitleaks.toml`):** Runs `gitleaks` on commit via `pre-commit` (`pre-commit install`).
- **Herdr (`herdr/.config/herdr/config.toml`):** Base terminal multiplexer configuration (`gruvbox` theme, symbol status indicators), designed to pair with `gwq` for parallel Git worktree sessions.

### Starship and Zsh
- **Prompt:** Shows compact directory path with substitutions, active Git branch and status, execution time for commands exceeding 1000ms, and container indicators when a `Dockerfile` or `docker-compose.yml` is detected.
- **History:** Shared across all open panes via `SHARE_HISTORY`, deduplicated via `HIST_IGNORE_DUPS`, and excluding space-prefixed sensitive entries via `HIST_IGNORE_SPACE`.
- **Productivity:** Real-time autosuggestions dimmed in muted purple, integrated with FZF for history search (`Ctrl+R`) and file location (`Ctrl+T`).

### Qutebrowser
- **Aesthetic:** Space Gray interface matching Ghostty and Neovim.
- **Forced Dark Mode:** `colors.webpage.darkmode.enabled = True` forces bright webpages into an eye-friendly dark presentation.
- **Adblock Built-in:** Preconfigured with StevenBlack/hosts covering over 82,000 ad and telemetry domains. Updatable in-browser via `:adblock-update`.
- **Keyboard Navigation:**
  - `o`: Open URL or search query in current tab.
  - `O`: Open URL or search query in a new tab.
  - `go`: Edit current URL in place (`gO` to open edited URL in new tab).
  - `f`: Follow link hints (click any button, link, or input via keyboard labels).
  - `F`: Open link hint in a background tab.
  - `d` / `u`: Close active tab / restore last closed tab.
  - `J` / `K`: Switch to next / previous tab.

---

## Keybindings

| Keybinding | Context | Action |
| :--- | :--- | :--- |
| `<leader>D` | Neovim | Toggle Database Explorer (Dadbod UI) |
| `<leader>S` | Neovim | Execute SQL query under cursor / selection (Dadbod) |
| `<leader>mp` | Neovim | Toggle Live Markdown Preview with Mermaid & KaTeX (Browser) |
| `<leader>mt` | Neovim | Toggle in-buffer visual Markdown rendering (render-markdown) |
| `<leader>Rs` | Neovim | Execute HTTP request under cursor (Kulala) |
| `<leader>tt` | Neovim | Run nearest test |
| `<leader>tf` | Neovim | Run test file |
| `<leader>db` | Neovim | Toggle breakpoint |
| `<leader>dc` | Neovim | Start / Continue debug session |
| `<leader><leader>` | Neovim | Find files (`Snacks.picker`) |
| `<leader>fg` | Neovim | Live grep project text (`Snacks.picker`) |
| `<leader>fb` | Neovim | Open buffers (`Snacks.picker`) |
| `<leader>fd` | Neovim | Project diagnostics (`Snacks.picker`) |
| `<leader>gs` | Neovim | Git diff hunks (`Snacks.picker`) |
| `<leader>gg` | Neovim | Open Lazygit (`Snacks.lazygit`) |
| `<leader>st` | Neovim | Search TODOs (`todo-comments.nvim`) |
| `]]` / `[[` | Neovim | Next / Previous symbol reference (`Snacks.words`) |
| `<leader>yf` | Neovim | Copy `relative/path:line` to clipboard |
| `<leader>cc` | Neovim (Visual) | Copy selection as Markdown code block with file path |
| `<leader>p` | Neovim | Paste last yanked text (register `"0`) |
| `<leader>bd` | Neovim | Close active buffer (keeps window layout) |
| `<leader>cf` / `<leader>F` | Neovim | Format current file or visual selection (on demand) |
| `<leader>z` | Neovim | Toggle zoom / maximize active window split |
| `Ctrl + d` / `Ctrl + u` | Neovim | Scroll half page down / up (centered cursor) |
| `Ctrl + e` | Neovim | Dismiss autocompletion menu (Insert mode) |
| `Ctrl + Space` | Neovim | Trigger / reopen autocompletion popup (Insert mode) |
| `Ctrl + Shift + D` | Ghostty | Open vertical split (right) |
| `Ctrl + Shift + E` | Ghostty | Open horizontal split (down) |
| `Ctrl + Shift + Z` | Ghostty | Toggle zoom on active pane |
| `Ctrl + Alt + Arrows` | Ghostty | Switch focus between panes |
| `f` | Qutebrowser | Follow link hints |
| `o` / `O` | Qutebrowser | Open URL or search (current / new tab) |

*(Note: In Neovim, `<leader>` is mapped to Space).*

---

## Recommended Tools

To achieve the intended terminal experience, the following CLI utilities should be present:

```bash
# Interactive JSON explorer, Git diff pager, secret scanner, and worktree manager
brew install fx git-delta gitleaks pre-commit d-kuro/tap/gwq

# Container and Git TUI management
go install github.com/jesseduffield/lazydocker@latest
go install github.com/jesseduffield/lazygit@latest

# Fuzzy finding and search
sudo apt install fzf ripgrep fd-find
```

---

## Installation

This repository is cross-platform and automatically adapts to **macOS** and **Linux**.

To set up on any machine:

```bash
# 1. Clone repository
git clone git@github.com:harold232/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 2. Run automated installer
./install.sh
```

### Automation Details
- **OS and Architecture Detection:** Automatically identifies Linux or macOS (Apple Silicon `arm64` or Intel `x86_64`).
- **Safe Backups:** Generates timestamped `.bak` archives for any pre-existing configuration before creating symlinks.
- **Symlinking:** Safely links configurations for Ghostty, Neovim, Starship, Zsh, and Qutebrowser.
- **Dependency Audit:** Checks for required CLI utilities and displays the exact installation command if anything is missing.

---

## License

MIT (c) [Harold Aquino](https://github.com/harold232)
