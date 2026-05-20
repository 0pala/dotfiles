export PATH="$HOME/src/flutter/bin:$PATH"
export PATH="/usr/local/bin:$PATH"
export PATH="$HOME/scripts:$PATH"
export CHROME_EXECUTABLE=/usr/bin/google-chrome-stable
export PATH="$PATH":"$HOME/.pub-cache/bin"
export PATH="$HOME/.local/bin:$PATH"

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

export EDITOR="nano"
export VISUAL="nano"

# GDBK
if [[ -d "/opt/gbdk" ]]; then
    export GBDK_HOME=/opt/gbdk/
    export GBDKDIR=/opt/gbdk/
    export PATH=$PATH:/opt/gbdk/bin
fi

. "$HOME/.cargo/env"
