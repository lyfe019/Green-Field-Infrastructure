#!/usr/bin/env bash
# Exercise the actual input declarations and calculated maps without Azure.
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cp "$root/infrastructure/locals.tf" "$root/infrastructure/variables.tf" "$work/"
cp "$root"/tests/offline/*.tftest.hcl "$work/"
unset TF_DATA_DIR TF_WORKSPACE
cd "$work"
terraform init -backend=false -input=false -no-color
terraform validate -no-color
terraform test -no-color
