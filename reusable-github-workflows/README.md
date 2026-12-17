# Reusable workflows

Executable workflows must live in `.github/workflows` at repository root. This directory documents their contracts.
`java-ci.yml` accepts a working-directory input; `java-security.yml` accepts an optional NVD_API_KEY secret. Both
require the parent POM to be resolvable in the consumer environment. See caller example. Private repository sharing must
be enabled in GitHub settings. Action major tags are baseline pins; replace with verified full SHAs before production
adoption.
