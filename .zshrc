# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export PATH=$PATH:/home/cyberspace/tools/john/run
# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

export PATH="$HOME/.cargo/bin:$PATH"
export PATH=$PATH:/snap/bin
# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# plugins=(git zsh-autosuggestions zsh-syntax-highlighting fast-syntax-highlighting zsh-autocomplete)
plugins=(
  git 
  zsh-autosuggestions 
  zsh-syntax-highlighting 
  fzf-tab
)
source $ZSH/oh-my-zsh.sh


zstyle ':completion:*' menu no

zstyle ':fzf-tab:*' fzf-flags \
  --ansi \
  --height=40% \
  --layout=reverse \
  --preview-window=right:50%

zstyle ':fzf-tab:complete:cd:*' fzf-preview \
  'eza --tree --icons --level=2 $realpath'
# ─────────────────────────────────────────────
# fzf history (Ctrl+R)
# ─────────────────────────────────────────────
if [[ -f /usr/share/fzf/shell/key-bindings.zsh ]]; then
  source /usr/share/fzf/shell/key-bindings.zsh
fi

# Disable oh-my-zsh Ctrl+R binding
export DISABLE_AUTO_TITLE="true"
# ===========================



eval "$(starship init zsh)"
# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"


# Custom Aliases ======================
alias cat=bat
# ==========================
#
#
#

# ─────────────────────────────────────────────
# Omarchy-like colors for eza/ls
# ─────────────────────────────────────────────

# Load Archcraft dircolors
eval "$(dircolors ~/.dircolors_archcraft)"
export LS_COLORS="\
di=38;5;33:\
fi=38;5;252:\
ln=38;5;213:\
pi=38;5;215:\
so=38;5;209:\
bd=38;5;220:\
cd=38;5;220:\
or=38;5;196:\
ex=38;5;82:\
*.tar=38;5;214:\
*.zip=38;5;214:\
*.rpm=38;5;214:\
*.deb=38;5;214:\
*.7z=38;5;214:\
*.gz=38;5;214:\
*.bz2=38;5;214:\
*.xz=38;5;214:\
*.jpg=38;5;175:\
*.jpeg=38;5;175:\
*.png=38;5;175:\
*.gif=38;5;175:\
*.mp4=38;5;39:\
*.mkv=38;5;39:\
*.mp3=38;5;99:\
*.wav=38;5;99:\
*.py=38;5;45:\
*.js=38;5;220:\
*.ts=38;5;220:\
*.sh=38;5;82:\
*.md=38;5;81:\
*.txt=38;5;252:\
"
# ─────────────────────────────────────────────
# Omarchy-style ls using eza (forced)
# ─────────────────────────────────────────────

# Disable alias expansion inside function definitions
setopt no_aliasfuncdef

# remove any existing aliases
unalias ls 2>/dev/null
unalias ll 2>/dev/null
unalias la 2>/dev/null

# define functions (these override aliases)
ls() {
  eza --icons --group-directories-first "$@"
}

ll() {
  eza -lah --icons --group-directories-first --git "$@"
}

la() {
  eza -a --icons --group-directories-first "$@"
}

lt() {
  eza --tree --icons "$@"
}

# My Aliases =====================
alias start_oracle_ee='docker start oracle11g-ee'
alias stop_oracle_ee='docker stop oracle11g-ee'
alias open_oracle_ee='docker exec -it -u oracle oracle11g-ee bash'
alias john='/home/cyberspace/tools/john/run/john'
fastfetch
