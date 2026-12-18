# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# history setup
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# git aliases
alias gca="git commit -a -m"
alias gs="git status"
alias gp="git push"

# completion using arrow keys (based on history)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# plugins
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ---- Eza (better ls) -----
alias ls="eza --icons=always"
alias l="eza -l --icons --git -a"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/sabari/.local/opt/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/sabari/.local/opt/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/sabari/.local/opt/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/sabari/.local/opt/google-cloud-sdk/completion.zsh.inc'; fi
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

# ---- Strix (AI pentesting) ----
# gpt-5.5 is the ChatGPT-subscription model that works: gpt-5.4 is unavailable, gpt-6.x hits content guardrails.
export STRIX_LLM=chatgpt/gpt-5.5
export STRIX_TELEMETRY=0

# ---- Zoxide (better cd) ---- (keep at end of .zshrc)
eval "$(zoxide init zsh)"
alias cd="z"

# added by harness installer
export PATH="$HOME/.local/bin:$PATH"

# Added by jcode installer
export PATH="/Users/sabari/.local/bin:$PATH"

# pnpm
export PNPM_HOME='/Users/sabari/Library/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
export PATH="$HOME/.local/share/go/bin:$PATH"

# >>> bast completions >>>
if typeset -f compdef >/dev/null 2>&1; then
  . "/Users/sabari/.local/share/bast/completions/_bast"
fi
# <<< bast completions <<<

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac
export KUBECONFIG=~/.config/qpn/kubeconfig
