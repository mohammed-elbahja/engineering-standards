#!/usr/bin/env bash

set -euo pipefail

# Run from the consuming project. GPG must already be configured.
mvn -B -ntp -Psecurity,release clean verify
