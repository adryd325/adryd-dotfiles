#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../../lib.sh
AR_MODULE="nix-config"

ar::log info "Installing nix config"
mkdir -p "${HOME}/.config/nix"
ar::install_file "./nix.conf" "${HOME}/.config/nix/nix.conf"
