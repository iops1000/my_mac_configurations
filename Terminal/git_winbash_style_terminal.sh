#!/bin/bash

# ===================================================
#           Git Bash-style zsh prompt installer
#      Adds Git-aware colors and case-insensitive
#      tab completion to your macOS Terminal
# ===================================================

# Backup existing .zshrc
cp ~/.zshrc ~/.zshrc.backup
echo "Backup of ~/.zshrc saved as ~/.zshrc.backup"

# Append the prompt configuration
cat << 'EOF' >> ~/.zshrc
# ===================================================
#              Git Bash-style zsh prompt
# ===================================================

# Enable colors
autoload -Uz colors
colors

# Enable zsh completion system
autoload -Uz compinit
compinit

# Case-insensitive tab completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Git branch/status function with conditional coloring
git_branch_prompt() {
  if git rev-parse --is-inside-work-tree &>/dev/null; then
    local branch="$(git symbolic-ref --short HEAD 2>/dev/null)"
    local git_status=""
    local branch_color="%F{green}"  # clean branch

    # Staged changes
    if ! git diff --cached --quiet &>/dev/null; then
      git_status+="%F{blue}+%f"
      branch_color="%F{yellow}"
    fi

    # Unstaged changes
    if ! git diff --quiet &>/dev/null; then
      git_status+="%F{red}*%f"
      branch_color="%F{yellow}"
    fi

    # Directory in orange + branch/status
    echo "%F{208}%~%f(${branch_color}${branch}%f${git_status})"
  else
    # Plain directory outside Git repo
    echo "%~"
  fi
}

# Set the main prompt
setopt prompt_subst
PS1='%n@%m:$(git_branch_prompt) $ '

# ===================================================
#            End of Git Bash-style prompt
# ===================================================
EOF

echo "Git Bash-style zsh prompt added to ~/.zshrc"
echo "Reload your terminal or run 'source ~/.zshrc' to apply changes."
