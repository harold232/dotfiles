# 🌌 Dotfiles — Space Gray & Pastel Zen

A minimal, high-performance terminal workspace tailored for **Java & Backend Development**, microservices, Docker, and keyboard-centric workflows. Built around an **Apple Space Gray (`#1c1c1e`)** palette with soothing, low-saturation **Pastel Zen** accents to eliminate visual fatigue during long coding sessions.

---

## 📸 Highlights

- **Terminal:** [Ghostty](https://ghostty.org/) with native GPU acceleration, borderless GTK layout, subtle custom GLSL starfield shader, and built-in split multiplexing.
- **Editor:** [Neovim](https://neovim.io/) configured as a full-featured Java IDE (Eclipse JDTLS with Java 25 daemon, multi-JDK runtimes, JUnit test runner, DAP debugger, right-aligned CodeLens usages, DBeaver-like database manager, and Postman-like REST client).
- **Prompt & Shell:** [Zsh](https://www.zsh.org/) + [Starship](https://starship.rs/) with shared multi-terminal history, autosuggestions, fuzzy searching, and container/runtime context.
- **Browser:** [Qutebrowser](https://qutebrowser.org/) keyboard-driven web browser themed to match the Space Gray & Pastel palette, with forced dark mode and built-in adblocking.
- **TUI Utilities:** [lazydocker](https://github.com/jesseduffield/lazydocker), [lazygit](https://github.com/jesseduffield/lazygit), and [fx](https://fx.wtf/) interactive JSON viewer.

---

## 🎨 Color Palette & Aesthetics

| Color Name | Hex | Role & Usage |
| :--- | :--- | :--- |
| **Space Gray** | `#1c1c1e` | Main window & editor background |
| **Surface Dark** | `#2c2c2e` | Inactive tabs, elevated panels |
| **Selection Slate** | `#363a4f` | Active selections, visual mode |
| **Pure White** | `#ffffff` | Primary text, bar cursor |
| **Muted Silver** | `#dcdbe6` | Secondary body text |
| **Zen Mint** | `#b8e0d2` | Running containers, HTTPS secure, success indicators |
| **Ice Blue** | `#b6d0e2` | Active tabs, directory path, open ports |
| **Soft Pink** | `#f2b8c6` | Errors, warnings, stopped containers |
| **Vanilla Yellow** | `#ead6a8` | Search matches, hint labels, alerts |
| **Lavender** | `#cbb8e6` | Git branches, caret mode, special syntax |
| **Muted Purple** | `#5c5a6e` | Zsh autosuggestions, comments |

---

## 🗂️ Repository Structure

```text
dotfiles/
├── ghostty/
│   └── .config/
│       ├── config.ghostty          # Ghostty config (Space Gray, padding, keybinds)
│       └── shaders/
│           └── astra-space.glsl    # Subtle GLSL animated star shader (14% density)
├── nvim/
│   ├── init.lua                    # Neovim entry point
│   ├── lazy-lock.json              # Plugin lockfile
│   └── lua/
│       ├── config/
│       │   ├── keymaps.lua         # Buffer navigation, safe buffer closing (<leader>bd)
│       │   └── options.lua         # Leader key (Space), persistent undo, relative line numbers
│       └── plugins/
│           ├── completion.lua      # Blink.cmp autocompletion, Copilot, autopairs, surround
│           ├── ide-tools.lua       # JDTLS, Neotest, DAP, Dadbod UI, Kulala REST, Symbol Usage
│           ├── lsp.lua             # Mason, LSP config, formatting, code actions
│           ├── navigation.lua      # Telescope (image cards), Neo-tree, Harpoon, ToggleTerm
│           ├── theme.lua           # Core colorscheme and statusline integration
│           └── ui.lua              # Bufferline, Noice notifications, Persistence session
├── qutebrowser/
│   └── .config/
│       └── qutebrowser/
│           └── config.py           # Space Gray theme, forced dark mode, Adblock lists
├── starship/
│   └── .config/
│       └── starship.toml           # Pastel Calm prompt, docker context, execution timer
└── zsh/
    └── .zshrc                      # Shared history, Zsh autosuggestions, FZF, dev tool paths
```

---

## ⚙️ Module Breakdown

### 1. 🖥️ Ghostty
- **Minimalist Window:** Borderless (`gtk-titlebar = false`) with clean typography (`JetBrainsMono Nerd Font` at `10pt` with `5%` cell breathing room).
- **Subtle Padding:** `window-padding-x = 8`, `window-padding-y = 6` with `window-padding-balance = true`.
- **Portability:** `copy-on-select = false`, 50,000 lines scrollback, single GTK instance.
- **Custom Starfield Shader:** `astra-space.glsl` features a 14% star density with sRGB luminance masking so stars render only over empty background areas and never overlap text.
- **Splits & Multiplexing:**
  - `Ctrl + Shift + D` — Split terminal vertically (opens panel to the right).
  - `Ctrl + Shift + E` — Split terminal horizontally (opens panel below).
  - `Ctrl + Shift + Z` — Toggle zoom (maximize current split, toggle back).
  - `Ctrl + Alt + Arrow Keys` — Navigate across splits.
  - `Ctrl + Shift + W` — Close active split.

### 2. ⚡ Neovim (Backend Java IDE)
- **Java LSP (`jdtls`):**
  - Powered by Eclipse JDTLS with a dedicated Java 25 JVM daemon.
  - Multi-JDK runtime support: seamless compilation for projects on **Java 8**, **Java 17**, **Java 21**, and **Java 25**.
- **CodeLens Usages (`symbol-usage.nvim`):**
  - Displays real-time references and implementations (`3 usages | 1 impl`) right-aligned at the end of function and class declarations.
- **JUnit Testing (`neotest` + `neotest-java`):**
  - `<leader>tt` — Run nearest test.
  - `<leader>tf` — Run current test file.
  - `<leader>ts` — Toggle test summary panel.
  - `<leader>to` — Open test output popup.
- **Debugging (`nvim-dap`):**
  - Standard JDWP debugging with automatic DAP-UI close on process termination.
  - `<leader>db` (breakpoint), `<leader>dc` (continue), `<leader>do` (step over), `<leader>di` (step into), `<leader>dq` (terminate).
- **Database Client (`vim-dadbod` + `vim-dadbod-ui`):**
  - `<leader>D` — Toggle interactive database explorer (MySQL, PostgreSQL, MariaDB, SQLite).
  - `<leader>Df` — Find DB query buffers.
- **REST Client (`kulala.nvim`):**
  - Full Postman alternative using `.http` / `.rest` files.
  - `<leader>Rs` — Execute HTTP request under cursor and view status, latency, and formatted JSON response.
- **File & Image Navigation:**
  - `<leader><leader>` — Telescope find files (includes hidden `.env` and unignored configs).
  - Instant metadata card for images; pressing `<CR>` opens image in native system viewer (`Loupe` / `xdg-open`).
  - `<leader>e` — Neo-tree explorer.
  - `<leader>bd` or `<leader>x` — Smart buffer deletion without breaking window layouts.

### 3. 🚀 Starship & Zsh
- **Prompt:** Displays truncated path (`Documents` $\rightarrow$ `docs`), active Git branch/status, and developer environments.
- **Docker Context:** Displays `` when a `Dockerfile` or `docker-compose.yml` is present in the current working directory.
- **History:** Shared across all open panes and windows (`SHARE_HISTORY`), deduplicated (`HIST_IGNORE_DUPS`), and ignores commands prefixed with space (`HIST_IGNORE_SPACE`).
- **Productivity:** Real-time autosuggestions highlighted in soft muted gray (`fg=8`), FZF for fuzzy directory and history jumps.

### 4. 🌐 Qutebrowser
- **Theme:** Matched to Space Gray (`#1c1c1e`) and Pastel Zen.
- **Forced Dark Mode:** `colors.webpage.darkmode.enabled = True` converts light websites into dark mode.
- **Adblock Built-in:** Preconfigured with StevenBlack/hosts (82,000+ blocked ad and tracker domains). Run `:adblock-update` anytime to fetch the latest lists.
- **Key Navigation:**
  - `o` — Open URL or search query.
  - `O` — Open URL in a new tab.
  - `go` — Edit current URL in place (`gO` in a new tab).
  - `f` — Link hints (type visible letters to click without a mouse).
  - `F` — Open link hint in a background tab.
  - `d` / `u` — Close tab / Undo closed tab.
  - `J` / `K` — Switch to next / previous tab.

---

## ⌨️ Essential Keyboard Shortcuts

| Shortcut | Context | Action |
| :--- | :--- | :--- |
| `<leader>D` | Neovim | Toggle Database Explorer (Dadbod UI) |
| `<leader>Rs` | Neovim | Send HTTP Request under cursor (Kulala) |
| `<leader>tt` | Neovim | Run nearest JUnit test |
| `<leader>tf` | Neovim | Run entire test file |
| `<leader>db` | Neovim | Toggle debug breakpoint |
| `<leader>dc` | Neovim | Start / Continue debugger |
| `<leader><leader>` | Neovim | Fuzzy search files (Telescope) |
| `<leader>fg` | Neovim | Live text search / grep project |
| `<leader>bd` | Neovim | Close current buffer (keeps window split) |
| `Ctrl + Shift + D` | Ghostty | Open vertical terminal split (right) |
| `Ctrl + Shift + E` | Ghostty | Open horizontal terminal split (down) |
| `Ctrl + Shift + Z` | Ghostty | Toggle zoom on active split |
| `Ctrl + Alt + Arrows` | Ghostty | Navigate between terminal splits |
| `f` | Qutebrowser | Follow link hints (click via keyboard) |
| `o` / `O` | Qutebrowser | Open URL or search (current / new tab) |

*(Note: In Neovim, `<leader>` is mapped to `Space`).*

---

## 📦 Recommended Tooling

To get the full 10/10 terminal developer experience, ensure the following CLI tools are installed:

```bash
# JSON explorer
brew install fx

# Container & Git TUI managers
go install github.com/jesseduffield/lazydocker@latest
go install github.com/jesseduffield/lazygit@latest

# Fuzzy finder & search
sudo apt install fzf ripgrep fd-find
```

---

## 💻 Installation (One-Click Setup)

This dotfiles repository is **100% cross-platform** and auto-detects **macOS** and **Linux**.

To install on any new machine (Mac or Linux), simply clone and run the automated installer:

```bash
# 1. Clone your dotfiles repository
git clone git@github.com:harold232/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 2. Run the cross-platform installer
./install.sh
```

### What `install.sh` does automatically:
- **OS Detection:** Automatically identifies whether you are running macOS (Apple Silicon `arm64` or Intel) or Linux.
- **Safety First:** Automatically creates `.bak` backups of any existing configurations before linking.
- **Symlinking:** Safely links `ghostty`, `nvim`, `starship`, `zsh`, and `qutebrowser`.
- **Tooling Verification:** Checks that essential tools (`zsh`, `nvim`, `ghostty`, `fx`, `ripgrep`, `fzf`) are present and provides the exact `brew` or `apt` command if anything is missing.

---

## 📄 License

MIT © [Harold Aquino](https://github.com/harold232)
