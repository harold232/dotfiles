	# =========================================================
# 1. Entorno base y PATH (sin duplicados y portable con $HOME)
# =========================================================
export GLASSFISH_HOME="/opt/glassfish4.1.2/glassfish4"
export BUN_INSTALL="$HOME/.bun"
export NVM_DIR="$HOME/.nvm"

export PATH="$HOME/.local/bin:$GLASSFISH_HOME/bin:$BUN_INSTALL/bin:$HOME/.opencode/bin:$HOME/.kimi-code/bin:$HOME/.grok/bin:$PATH"

# =========================================================
# 2. Homebrew (Multiplataforma Linux & macOS)
# =========================================================
if [ "$(uname -s)" = "Darwin" ]; then
  if [ -f /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ -f /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
else
  if [ -f /home/linuxbrew/.linuxbrew/bin/brew ]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  fi
fi

# =========================================================
# 2. Autocompletado de Zsh
# =========================================================
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C

# =========================================================
# 3. Herramientas de desarrollo (NVM & Bun)
# =========================================================
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"


# --- Historial global y persistente ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt SHARE_HISTORY          # Comparte comandos al instante entre todas las pestañas/ventanas
setopt HIST_IGNORE_DUPS       # Evita guardar el mismo comando repetido varias veces seguidas
setopt HIST_IGNORE_SPACE      # Si empiezas un comando con espacio, no se guarda (útil para tokens/claves)
setopt HIST_REDUCE_BLANKS     # Limpia espacios extra

# Sugiere primero desde el historial global y luego desde comandos del sistema
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20

# =========================================================
# 5. Plugins de productividad y FZF (Linux & macOS)
# =========================================================
# Sugerencias en tiempo real
if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
elif [ -n "$HOMEBREW_PREFIX" ] && [ -f "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# FZF (Ctrl+R historial, Ctrl+T archivos)
if [ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh
  source /usr/share/doc/fzf/examples/completion.zsh
elif [ -n "$HOMEBREW_PREFIX" ] && [ -f "$HOMEBREW_PREFIX/opt/fzf/shell/key-bindings.zsh" ]; then
  source "$HOMEBREW_PREFIX/opt/fzf/shell/key-bindings.zsh"
  source "$HOMEBREW_PREFIX/opt/fzf/shell/completion.zsh"
fi

# =========================================================
# 5. Alias rápidos
# =========================================================
alias idea='/snap/bin/intellij-idea-ultimate'
alias ld='lazydocker'
alias lg='lazygit'
alias v='nvim'

# Atajos para GlassFish (asadmin)
alias asstart='asadmin start-domain'
alias asstop='asadmin stop-domain'
alias aslist='asadmin list-domains'

# =========================================================
# 6. Prompt y Resaltado de Sintaxis (siempre al final)
# =========================================================
eval "$(starship init zsh)"

typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#b8e0d2'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#b8e0d2'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#b8e0d2'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f2b8c6'

if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
