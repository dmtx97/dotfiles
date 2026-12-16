if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -gx EDITOR nvim

# Set up fzf key bindings
fzf --fish | source

# Pi
fish_add_path "/home/daniel/.pi/agent/bin"
fish_add_path --path --append "$HOME/.local/bin"
