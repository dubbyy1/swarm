#!/usr/bin/env bash
set -euo pipefail

if command -v kicad-cli >/dev/null && [[ "$(kicad-cli version)" == 10.* ]]; then
  exit 0
fi

sudo_cmd=()
if [[ "$(id -u)" != 0 ]]; then
  sudo_cmd=(sudo)
fi

export DEBIAN_FRONTEND=noninteractive
"${sudo_cmd[@]}" apt-get update
"${sudo_cmd[@]}" apt-get install -y --no-install-recommends software-properties-common ca-certificates
"${sudo_cmd[@]}" add-apt-repository --yes ppa:kicad/kicad-10.0-releases
"${sudo_cmd[@]}" apt-get update
"${sudo_cmd[@]}" apt-get install -y --no-install-recommends kicad kicad-symbols kicad-footprints
kicad-cli version
