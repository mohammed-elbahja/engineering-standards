#!/usr/bin/env python3

"""Update coordinated standards artifact versions before a reviewed release."""

import pathlib, re, sys, xml.etree.ElementTree as ET

root=pathlib.Path(__file__).resolve().parents[1]

if len(sys.argv)!=2 or not re.fullmatch(r'\d+\.\d+\.\d+(?:-SNAPSHOT)?',sys.argv[1]):
    raise SystemExit('Usage: set-version.py X.Y.Z[-SNAPSHOT]')

ns={'m':'http://maven.apache.org/POM/4.0.0'}
old=ET.parse(root/'pom.xml').findtext('m:version',namespaces=ns)

for name in ['pom.xml','quality-standards/pom.xml','maven-parent/pom.xml','repository-templates/java-project/pom.xml']:
    p=root/name
    p.write_text(p.read_text().replace(f'<version>{old}</version>',f'<version>{sys.argv[1]}</version>'))

print(f'Updated {old} to {sys.argv[1]}; review git diff before committing')
