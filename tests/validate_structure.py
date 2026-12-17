from pathlib import Path
import subprocess
import xml.etree.ElementTree as ET

root = Path(__file__).resolve().parents[1]

for p in root.rglob('*.xml'):
    ET.parse(p)
for p in root.rglob('*.sh'):
    subprocess.run(['bash', '-n', str(p)], check=True)

ns = {'m': 'http://maven.apache.org/POM/4.0.0'}
pom = ET.parse(root / 'maven-parent/pom.xml')
plugins = {e.text for e in pom.findall('.//m:plugin/m:artifactId', ns)}
required = {'maven-enforcer-plugin','maven-compiler-plugin','maven-surefire-plugin','maven-failsafe-plugin','jacoco-maven-plugin','maven-checkstyle-plugin','spotbugs-maven-plugin','maven-pmd-plugin','dependency-check-maven','cyclonedx-maven-plugin','maven-javadoc-plugin','maven-source-plugin','maven-gpg-plugin'}

assert required <= plugins, required - plugins

for name in ('java-ci','java-security','standards-ci','publish-standards'):
    assert (root / '.github/workflows' / (name + '.yml')).is_file(), name

print('Structure, XML and shell syntax passed')
