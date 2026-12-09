if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -gx FZF_CTRL_T_OPTS "--reverse --preview 'cat {}'"
set -gx EDITOR nvim

pyenv init - fish | source

# opencode
fish_add_path /home/daniel/.opencode/bin

# aliases
alias wm="workmux"

# Created by `pipx` on 2026-08-28 01:28:43
set PATH $PATH /home/daniel/.local/bin
