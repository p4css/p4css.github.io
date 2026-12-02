#!/bin/sh
set -eu

webskills_installer="$(curl -fsSL https://raw.githubusercontent.com/p4css/webskill2048/main/install.sh)"
exec sh -c "$webskills_installer" webskills-install "$@"
