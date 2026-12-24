#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../../lib.sh
AR_MODULE="brew"

if [[ $(ar::get_kernel) = "darwin" ]]; then
    if [[ ! -x "$(command -v brew)" ]]; then
        temp_dir=$(ar::mktemp)
        (
            cd "${temp_dir}" || exit $?
            ar::log info Downloading Homebrew\'s installer
            ar::download https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh install.sh
            ar::log info Handing control to Homebrew\'s interactive installer
            bash install.sh
        )
        rm -rf "${tempDir}"
    fi
else
    ar::log error Why are you trying to install Homebrew on a non MacOS system?
fi


