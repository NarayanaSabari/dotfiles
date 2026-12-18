
# Created by `pipx` on 2026-03-11 11:01:54
export PATH="/Users/sabari/.local/bin:$PATH"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac

# Jcode does not detect Rex's inline graphics without probing.
if [[ ${TERM_PROGRAM:-} == rex ]]; then
  export JCODE_MERMAID_PICKER_PROBE=${JCODE_MERMAID_PICKER_PROBE:-1}
fi
