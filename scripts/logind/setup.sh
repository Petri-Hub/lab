#!/usr/bin/env bash
# Installs the lid configuration on the lab host and reloads logind.
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo install -D -m 644 "$script_dir/10-lab-lid.conf" /etc/systemd/logind.conf.d/10-lab-lid.conf
sudo systemctl reload systemd-logind
