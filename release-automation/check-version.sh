#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

python3 - "${1:?version required}" <<'PY'
import re, sys, pathlib, xml.etree.ElementTree as ET
v=sys.argv[1]
if not re.fullmatch(r'[0-9]+\.[0-9]+\.[0-9]+',v): raise SystemExit('Expected release version X.Y.Z')
ns={'m':'http://maven.apache.org/POM/4.0.0'}
for name in ['pom.xml','quality-standards/pom.xml','maven-parent/pom.xml','repository-templates/java-project/pom.xml']:
    r=ET.parse(name)
    actual=r.findtext('m:version', namespaces=ns) or r.findtext('m:parent/m:version',namespaces=ns)
    if actual!=v: raise SystemExit(f'{name}: {actual} != {v}')
for d in ET.parse('maven-parent/pom.xml').findall('.//m:dependency',ns):
    if d.findtext('m:artifactId',namespaces=ns)=='pprd-quality-rules' and d.findtext('m:version',namespaces=ns)!=v: raise SystemExit('Quality rules version mismatch')
print('Release versions consistent')
PY
