#!/usr/bin/env bash
set -euo pipefail

sudo_cmd=()
if [[ "$(id -u)" != 0 ]]; then
  sudo_cmd=(sudo)
fi

if ! command -v kicad-cli >/dev/null || [[ "$(kicad-cli version)" != 10.* ]] ||
  [[ ! -f /usr/share/kicad/template/sym-lib-table || ! -f /usr/share/kicad/template/fp-lib-table ]]; then
  export DEBIAN_FRONTEND=noninteractive
  "${sudo_cmd[@]}" apt-get update
  "${sudo_cmd[@]}" apt-get install -y --no-install-recommends software-properties-common ca-certificates
  "${sudo_cmd[@]}" add-apt-repository --yes ppa:kicad/kicad-10.0-releases
  "${sudo_cmd[@]}" apt-get update
  "${sudo_cmd[@]}" apt-get install -y --no-install-recommends kicad kicad-symbols kicad-footprints
fi

config_dir="${KICAD_CONFIG_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}/kicad}/10.0"
mkdir -p "$config_dir"
for table in sym-lib-table fp-lib-table; do
  if [[ ! -f "$config_dir/$table" ]]; then
    cp "/usr/share/kicad/template/$table" "$config_dir/$table"
  fi
done
kicad-cli version
