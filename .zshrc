# ==========================================
# 1. INSTALACIÓN DE PAQUETES DE SISTEMA
# ==========================================
# (En un sistema sin Home Manager, debes instalar manualmente los paquetes):
# nix-env -iA nixpkgs.pokemon-colorscripts nixpkgs.yazi
# O con el gestor de paquetes de tu distro (ej. sudo pacman -S yazi)


# ==========================================
# 2. VARIABLES DE ENTORNO Y PATH
# ==========================================
export EDITOR="nvim"
export VISUAL="nvim"

# Agregar directorio global de NPM al PATH de forma segura
if [[ ! ":$PATH:" == *":$HOME/.npm-global/bin:"* ]]; then
  export PATH="$HOME/.npm-global/bin:$PATH"
fi


# ==========================================
# 3. CONFIGURACIÓN DEL HISTORIAL
# ==========================================
HISTFILE="$HOME/.histfile"
HISTSIZE=1000
SAVEHIST=1000


# ==========================================
# 4. OH MY ZSH Y PLUGINS
# ==========================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

# Habilitar autocompletado avanzado de Zsh
autoload -U compinit && compinit

# Plugins de Oh My Zsh (asegúrate de tener clonados zsh-autosuggestions y zsh-syntax-highlighting)
plugins=(
  z
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Cargar Oh My Zsh
if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# NOTE:
# ==========================================
# 5. ALIASES
# ==========================================

# clear
alias c="clear"
alias cc="clear && pokemon-colorscripts -r --no-title"

# aplicaciones
alias y="yazi"
alias gg="lazygit"
alias n="nvim"
alias nn="gio open ."
alias co="codium ."

# Dowload Multimedia
alias opus="yt-dlp -x --audio-format opus --audio-quality 0"
alias mp4="yt-dlp -f 'bv*[height<=1080][ext=mp4]+ba[ext=m4a]/b[height<=1080][ext=mp4]/bv*[height<=1080]+ba/b' --merge-output-format mp4"

# pokemon
alias pk="pokemon-colorscripts -r --no-title"
alias pkk="clear && pokemon-colorscripts --no-title -n "
alias pkkex="clear && pokemon-colorscripts --no-title -n excadrill"
alias pkkgen="clear && pokemon-colorscripts --no-title -n gengar"

# directory shortcuts
alias nir="cd ~/.config/niri/"
alias nv="cd ~/.config/nvim"
alias ng="cd ~/.config/ghostty"
alias nz="cd ~/dotfiles_zsh"

# Fedora
alias update="sudo dnf upgrade --refresh"
alias brewup="brew update && brew upgrade && brew cleanup"
alias flatup="flatpak update -y && flatpak uninstall --unused -y"

#Docker
alias dk="docker"
alias dkr="docker run"
alias dkb="docker build"
alias dkup="docker compose up"
alias dkclean="docker system prune -a"

# Git
alias ggi="git init"
alias gge="git commit --allow-empty -m 'chore: empty commit'"
alias gskip="git update-index --skip-worktree"
alias gnoskip="git update-index --no-skip-worktree"
  # Github
alias ghpub="gh repo create --public --source=. --push"
alias ghpriv="gh repo create --private --source=. --push"
alias ghdesc="gh repo edit --description"

#Mis aplicaciones
alias initru="~/Documentos/01-proyectos_personales/Rust/Initru/target/release/InitRu"

# ==========================================
# 6. INICIALIZACIÓN / STARTUP (initContent)
# ==========================================
# Muestra un pokémon aleatorio al abrir la terminal
if command -v pokemon-colorscripts &> /dev/null; then
  pokemon-colorscripts -r --no-title
fi


# Added by Antigravity CLI installer
export PATH="/home/mteo/.local/bin:$PATH"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
