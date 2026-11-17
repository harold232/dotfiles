# =========================================================
# 1. Entorno base y PATH (sin duplicados)
# =========================================================
export GLASSFISH_HOME="/opt/glassfish4.1.2/glassfish4"
export BUN_INSTALL="$HOME/.bun"
export NVM_DIR="$HOME/.nvm"

# Agregar rutas al PATH de forma limpia
export PATH="$HOME/.local/bin:$GLASSFISH_HOME/bin:$BUN_INSTALL/bin:$HOME/.opencode/bin:$HOME/.kimi-code/bin:$HOME/.grok/bin:$PATH"

# Homebrew (Linuxbrew)
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

# =========================================================
# 2. Autocompletado de Zsh (antes de los plugins)
# =========================================================
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C

# =========================================================
# 3. Herramientas de desarrollo (NVM & Bun)
# =========================================================
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# =========================================================
# 4. Plugins de productividad y FZF
# =========================================================
# Sugerencias en tiempo real (color gris pastel #6e6a86)
if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
fi

# FZF (Ctrl+R historial, Ctrl+T archivos)
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh
[ -f /usr/share/doc/fzf/examples/completion.zsh ] && source /usr/share/doc/fzf/examples/completion.zsh

# =========================================================
# 5. Alias rápidos para tu flujo diario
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

if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
