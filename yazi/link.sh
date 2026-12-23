#!/usr/bin/env bash

curdir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$curdir"

CONFIG_DIR="${XDG_CONFIG_HOME:=$HOME/.config}/yazi"
mkdir -p "${CONFIG_DIR}"

ln -sfnr "yazi.toml" "${CONFIG_DIR}/yazi.toml" 2>/dev/null || ln -sfn "${curdir}/yazi.toml" "${CONFIG_DIR}/yazi.toml"
