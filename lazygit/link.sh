#!/usr/bin/env bash

curdir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$curdir"

CONFIG_DIR="${XDG_CONFIG_HOME:=$HOME/.config}/lazygit"
mkdir -p "${CONFIG_DIR}"

ln -sfnr "config.yml" "${CONFIG_DIR}/config.yml" 2>/dev/null || ln -sfn "${curdir}/config.yml" "${CONFIG_DIR}/config.yml"
