# shellcheck shell=bash

# Load the user's bashrc from the XDG config directory.
# The ownership check keeps a root shell that preserved $HOME from running it.
_user_bashrc="${XDG_CONFIG_HOME:-$HOME/.config}/bash/bashrc"

if [[ -O $_user_bashrc && -r $_user_bashrc ]]; then
    # shellcheck source=/dev/null
    source "$_user_bashrc"
fi

unset -v _user_bashrc
