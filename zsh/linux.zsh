# PATH

path=(
  "/usr/local/bin"
  $path
)


# Homebrew

BREW_PREFIX="/home/linuxbrew/.linuxbrew"

if [[ -x "$BREW_PREFIX/bin/brew" ]]; then
  export HOMEBREW_PREFIX="$BREW_PREFIX"

  path=(
    "$BREW_PREFIX/bin"
    "$BREW_PREFIX/sbin"
    $path
  )
fi


# Proxy

ZSH_PROXY_PORT=7890


# SDKMAN

export SDKMAN_DIR="$HOME/.sdkman"

if [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]]; then
  source "$SDKMAN_DIR/bin/sdkman-init.sh"
fi

# RISC-V toolchain
export RISCV_TOOLS="$HOME/riscv-tools-priv1.7/riscv-tools-mini"
export PATH="$RISCV_TOOLS/bin:$PATH"
export LD_LIBRARY_PATH="$RISCV_TOOLS/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export PATH="$HOME/.local/bin:$PATH"
