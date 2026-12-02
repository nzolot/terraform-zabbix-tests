#!/usr/bin/env bash
# Exercises the update path (item/prototype/LLD/trigger/... update calls) of an already applied
# directory: copies it to a temp dir, changes every description and every 5m delay, applies, and
# checks that the next plan is empty. The real state of the directory is not touched, so a normal
# `terraform apply` afterwards changes everything back (the reverse update).
# Usage: ./update-test.sh host [terraform args, e.g. -var zabbix_server_host=192.168.56.117]
set -euo pipefail
dir=${1:?usage: update-test.sh <host|template|trigger> [terraform args]}
shift
src=$(cd "$(dirname "$0")/$dir" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -r "$src"/*.tf "$src"/terraform.tfstate "$src"/.terraform "$src"/.terraform.lock.hcl "$work"/
cd "$work"
perl -pi -e 's/(\bdescription\s*=\s*")/$1UPDATED /; s/(\bdelay\s*=\s*)"5m"/$1"10m"/' *.tf
terraform apply -auto-approve "$@"
terraform plan -detailed-exitcode "$@"
echo "update test passed"
