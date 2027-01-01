#!/usr/bin/env bash
# Adds the simulation and test tools to the OpenROAD image.
set -euo pipefail
apt-get update -qq
apt-get install -y -qq iverilog yosys python3-pytest python3-yaml curl >/dev/null
