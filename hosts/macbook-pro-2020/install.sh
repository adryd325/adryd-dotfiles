#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../lib.sh
AR_MODULE="macbook-pro-2020"

../../modules/common/install-brew/install.sh

brew install bash visual-studio-code

ar::log info setting shell to homebrew bash
sudo chsh -s /opt/homebrew/bin/bash adryd

../../modules/common/etcshells/install.sh &
../../modules/common/bashrc/install.sh &
../../modules/common/inputrc/install.sh &
../../modules/common/gitconfig/install.sh &
../../modules/workstation/cli/ssh/install.sh &
../../modules/workstation/gui/vscode/install.sh &

wait