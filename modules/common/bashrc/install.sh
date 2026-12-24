#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../../lib.sh
AR_MODULE="bash"
module_path="$(realpath $PWD)"

ar::log info "Installing bashrc to \"${HOME}/.bashrc\""
ar::install_snippet "${HOME}/.bashrc" "# adryd-dotfiles BEGIN bashrc" "# adryd-dotfiles END bashrc" <<EOF
source "${module_path}"/bashrc.sh
EOF
