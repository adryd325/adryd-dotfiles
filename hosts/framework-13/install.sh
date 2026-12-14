#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../../lib.sh
AR_MODULE="framework-13"

# Managed by NixOS now
#../../modules/common/bashrc/install.sh &
#../../modules/common/inputrc/install.sh &
#../../modules/common/gitconfig/install.sh &
#../../modules/workstation/cli/ssh/install.sh &

../../modules/workstation/gui/vscode/install.sh &

wait