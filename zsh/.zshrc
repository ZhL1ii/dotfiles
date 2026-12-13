# PATH

typeset -U path

path=(
  "$HOME/.local/bin"
  "$HOME/bin"
  "$HOME/.cargo/bin"
  "$HOME/go/bin"
  $path
)

# config directory

ZSH_CONFIG_DIR="${${(%):-%x}:A:h}"

# platform

case "$OSTYPE" in
  darwin*)
    source "$ZSH_CONFIG_DIR/macos.zsh"
    ;;
  linux*)
    source "$ZSH_CONFIG_DIR/linux.zsh"
    ;;
esac

# public config

source "$ZSH_CONFIG_DIR/common.zsh"

unset ZSH_CONFIG_DIR

# RISC-V toolchain
export RISCV_TOOLS="$HOME/riscv-tools-priv1.7/riscv-tools-mini"
export PATH="$RISCV_TOOLS/bin:$PATH"
export LD_LIBRARY_PATH="$RISCV_TOOLS/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
