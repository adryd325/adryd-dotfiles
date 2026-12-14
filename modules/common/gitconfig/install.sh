#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../../lib.sh
AR_MODULE="gitconfig"

ar::log info "Installing gitconfig"
ar::install_file "./gitconfig" "${HOME}/.gitconfig"

ar::log info "Installing global gitignore"
ar::install_file "./gitignore" "${HOME}/.gitignore"
