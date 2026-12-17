#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

python3 tests/validate_structure.py

command -v mvn >/dev/null || {
  echo 'Maven 3.9+ is required' >&2; exit 1;
}

repo=$(mktemp -d)

trap 'rm -rf -- "$repo"' EXIT

args=(-B -ntp "-Dmaven.repo.local=$repo")

mvn "${args[@]}" -f quality-standards/pom.xml clean install
mvn "${args[@]}" -f maven-parent/pom.xml clean install
mvn "${args[@]}" -f repository-templates/java-project/pom.xml clean verify

bash tests/quality-gates.sh "$repo"
