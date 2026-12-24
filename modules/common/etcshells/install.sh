#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../../lib.sh
AR_MODULE="etcshells"

ar::log info "adding homebrew bash to allowable shells"
ar::install_snippet_el "/etc/shells" "# adryd-dotfiles BEGIN bashrc" "# adryd-dotfiles END bashrc" <<EOF
/opt/homebrew/bin/bash
EOF
