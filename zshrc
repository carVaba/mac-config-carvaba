# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="candy"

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

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting sublime zoxide)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
export EDITOR='nvim'
export VISUAL='nvim'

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

# Created by `pipx` on 2026-04-08 01:11:42
# export PATH="$PATH:/Users/computer_name/.local/bin"

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

eval "$(zoxide init zsh)"
alias vim='nvim'
alias vi='nvim'
alias ls='eza --icons --color=always --git --all'
export PATH="$HOME/.local/bin:$PATH"

# fzf setup
export FZF_DEFAULT_OPTS="--style minimal --height ~90% --layout reverse --border --preview 'bat --style=numbers --color=always --line-range :500 {}'"
source <(fzf --zsh)

# Set fd as the default source for fzf
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'

# Apply fd to Ctrl+T (file finder)
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# Make the bat preview explicit for Ctrl+T, matching FZF_DEFAULT_OPTS,
# so it keeps working even if FZF_DEFAULT_OPTS changes later.
export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range :500 {}'"

# Apply fd to Alt+C (cd into directory finder)
export FZF_ALT_C_COMMAND='fd --type d --strip-cwd-prefix --hidden --follow --exclude .git'

# Ctrl+R searches history text, not files, so the default bat file preview
# does not apply here. "--no-preview" is not a real fzf flag (it was being
# silently ignored) — hide the preview window for this binding instead.
export FZF_CTRL_R_OPTS="--preview-window=hidden"

_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf "$@" --preview 'tree -C {} | head -200' ;;
    *)            fzf "$@" ;;
  esac
}

# Interactively search file contents with ripgrep inside fzf
rgi() {
  fzf --disabled --ansi --query "$1" \
      --bind "start:reload:rg --column --line-number --no-heading --color=always --smart-case {q} || true" \
      --bind "change:reload:rg --column --line-number --no-heading --color=always --smart-case {q} || true" \
      --delimiter : \
      --preview 'bat --style=numbers --color=always --highlight-line {2} {1}' \
      --preview-window 'up,60%,border-bottom,+{2}+3/3,~3'
}

fif() {
  if [ ! "$#" -gt 0 ]; then
    echo "Need a string to search for!"; return 1;
  fi
  rg --files-with-matches --no-messages "$1" | fzf --preview "bat --style=numbers --color=always --line-range :500 {}"
}

alias xcode26='/Applications/Xcode-26.6.0.app/Contents/MacOS/Xcode'

# Compress a video for sharing. Usage: compressShareVideo [-d] input [output]
# -d deletes the input file after a successful compression.
# Output defaults to output.mp4; if it exists, uses output_2.mp4, output_3.mp4, ...
# When done, the file (not the path) is copied to the clipboard, so you can paste it in Slack.
compressShareVideo() {
  local delete_input=false
  local args=()
  local arg
  for arg in "$@"; do
    if [ "$arg" = "-d" ]; then
      delete_input=true
    else
      args+=("$arg")
    fi
  done

  if [ "${#args[@]}" -lt 1 ]; then
    echo "Usage: compressShareVideo [-d] <input> [output]"; return 1
  fi
  if [ ! -f "${args[1]}" ]; then
    echo "Input file not found: ${args[1]}"; return 1
  fi

  local input="${args[1]}"
  local output="${args[2]:-output.mp4}"
  local base="${output%.*}" ext="${output##*.}"
  local n=2
  while [ -e "$output" ]; do
    output="${base}_${n}.${ext}"
    n=$((n + 1))
  done

  ffmpeg -i "$input" \
    -c:v libx264 \
    -crf 22 \
    -preset fast \
    -pix_fmt yuv420p \
    -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" \
    -movflags +faststart \
    -an \
    "$output" || return 1

  echo "Created: $output"
  if $delete_input; then
    rm -- "$input" && echo "Deleted original: $input"
  else
    echo "Tip: Add -d to delete the original file after compression. Example: compressShareVideo -d \"$input\""
  fi
  osascript -e 'on run argv' \
            -e 'set the clipboard to (POSIX file (item 1 of argv))' \
            -e 'end run' "${output:A}" \
    && echo "Copied file to clipboard. Paste it with Cmd+V."
}
 eval "$(/opt/homebrew/bin/brew shellenv)"

# Android development
export JAVA_HOME="/opt/homebrew/opt/openjdk@21"
export ANDROID_HOME="$HOME/Library/Android/sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools:$PATH"
