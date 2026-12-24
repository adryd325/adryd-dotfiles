#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../../lib.sh
AR_MODULE="install-nix"

# if [[ -z "$(ls -A /nix)" ]]; then
    ar::log info Handing control to Nix\'s interactive installer
    tempDir=$(ar::mktemp)
    (
        cd "${tempDir}" || exit $?
        ar::download https://nixos.org/nix/install install
        if [[ $(ar::get_distro) = "macos" ]]; then
            bash install
        elif [[ $(ar_get_kernel) = "linux" ]]; then
            if [[ ! -x "$(command -v getenforce)" ]] && [[ $(getenforce) = "Enforcing" ]]; then
                bash install
            else
                bash install --daemon
            fi
        fi
    )
    rm -rf "${tempDir}"
# fi

