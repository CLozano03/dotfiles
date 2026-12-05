#!/bin/sh

# Default editor
export EDITOR='/usr/bin/nvim'
export VEDITOR='/usr/bin/code'

# Language in date
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# export XDG_DATA_DIRS=$XDG_DATA_DIRS:/var/lib/flatpak/exports/share:/home/$USER/.local/share/flatpak/exports/share
# Java version can be changed between 8, 11 and 22
# export JAVA_VERSION=22
# export JAVA_HOME=/usr/lib/jvm/java-"$JAVA_VERSION"-openjdk
# export PATH=$JAVA_HOME/bin:$PATH

export CACHE_DIR=$HOME/.cache/
export PATH="$HOME/.local/bin:$HOME/cargo/.bin:$PATH"

export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
export PATH="/home/cesar/.gentle-shell/bin:$PATH" # gentle-shell bundled install
