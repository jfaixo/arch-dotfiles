set -U fish_greeting
set -gx EDITOR nvim

if status is-interactive
    # Commands to run in interactive sessions can go here
end

fish_add_path /home/julien/.local/bin


# Added by Antigravity CLI installer
set -gx PATH "/home/julien/.local/bin" $PATH
