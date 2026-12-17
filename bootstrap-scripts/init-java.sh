#!/usr/bin/env bash

set -euo pipefail

if [[ $# != 2 ]]; then echo "Usage: $0 NEW_DIRECTORY ARTIFACT_ID" >&2; exit 2; fi

[[ $2 =~ ^[a-z][a-z0-9-]*$ ]] || {
  echo 'Invalid artifact ID' >&2; exit 2;
}

src="$(cd "$(dirname "$0")/../repository-templates/java-project" && pwd)"

mkdir -- "$1"
cp -R "$src/." "$1/"

python3 - "$1/pom.xml" "$2" <<'PY'
import pathlib,sys
p=pathlib.Path(sys.argv[1]); p.write_text(p.read_text().replace('<artifactId>example-java</artifactId>',f'<artifactId>{sys.argv[2]}</artifactId>'))
PY

echo 'Configure registry access and replace workflow ref with an actual released tag before pushing.'
