# ===============================
# ~/.zshrc - Configuración optimizada
# ===============================

# -------------------------------
# Instant Prompt de Powerlevel10k
# -------------------------------
# Este bloque debe estar al inicio para que el prompt aparezca rápido
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Activar Instant Prompt en modo 'quiet' para evitar warnings
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

# -------------------------------
# Rutas y PATH
# -------------------------------
export ZSH="$HOME/.oh-my-zsh"
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# -------------------------------
# Tema y Powerlevel10k
# -------------------------------
ZSH_THEME="powerlevel10k/powerlevel10k"
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# -------------------------------
# Plugins de Oh My Zsh
# -------------------------------
plugins=(git zsh-autosuggestions zsh-syntax-highlighting web-search)

# Cargar Oh My Zsh
source $ZSH/oh-my-zsh.sh

# Funciones personalizadas
source $ZSH_CUSTOM/functions.zsh

# -------------------------------
# Fastfetch: ejecutar después de que el prompt esté listo
# -------------------------------
function show_fastfetch_once() {
  fastfetch
  unset -f show_fastfetch_once
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd show_fastfetch_once

# -------------------------------
# Node Version Manager (NVM)
# -------------------------------
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# -------------------------------
# Zoxide: Navegación rápida por directorios
# -------------------------------
eval "$(zoxide init zsh)"

## -------------------------------
#Alias
# -------------------------------

if [ -f ~/.zsh/aliases.zsh ]; then
    source ~/.zsh/aliases.zsh
fi

# Set up fzf key bindings and fuzzt completion
eval "$(fzf --zsh)"

# -------------------------------
# Sugerencias adicionales
# -------------------------------
# 1. Cualquier comando que genere salida (echo, neofetch, fastfetch) debe ejecutarse en hooks como precmd.
# 2. Mantener Instant Prompt en 'quiet' mejora la velocidad y evita warnings.
# 3. Organiza aliases y funciones en $ZSH_CUSTOM para mantener .zshrc limpio.
#4. Desactiva plugins que no uses para mejorar la velocidad de inicio.



