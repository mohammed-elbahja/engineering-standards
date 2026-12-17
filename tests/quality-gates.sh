#!/usr/bin/env bash

set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
repo=${1:?isolated Maven repository required}
work=$(mktemp -d)

trap 'rm -rf -- "$work"' EXIT

cp -R "$root/repository-templates/java-project/." "$work/"

# A deliberately failing test must prevent verify from succeeding.
cat > "$work/src/test/java/com/pprdsystems/example/FailureTest.java" <<'JAVA'

package com.pprdsystems.example;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.fail;
class FailureTest {
  @Test void fails() { fail("intentional negative control"); }
}
JAVA

if mvn -B -ntp "-Dmaven.repo.local=$repo" -f "$work/pom.xml" clean verify > "$work/negative.log" 2>&1; then
  echo 'ERROR: failing test was accepted' >&2; exit 1
fi

grep -q 'intentional negative control' "$work/negative.log" || { cat "$work/negative.log"; exit 1; }
echo 'Negative test gate passed'
