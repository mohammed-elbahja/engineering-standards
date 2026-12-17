# Security policy
- Dependency scan: `mvn -Psecurity clean verify`; CVSS >= 7 fails, scanner errors fail. Configure NVD_API_KEY as a secret; never commit it.
- Generate CycloneDX SBOM at package. Review dependency and license changes before release.
- CI uses read-only contents and package access; publication alone has package write permission. Never use pull_request_target to build untrusted code with secrets.
- Require protected main, required CI checks and release environment approval where supported. For solo operation do not require unavailable independent reviewers.
- Pin actions to reviewed immutable commit SHAs before production rollout; current major tags are bootstrap defaults.
- Exceptions must record owner, affected component, justification, mitigation, expiry and review date. No blanket scanner suppression.
- CodeQL, secret scanning and dependency review are additional repository settings or workflows to enable where licensed; not enforced by this package.
