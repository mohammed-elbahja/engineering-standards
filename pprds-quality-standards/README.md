# Quality standards

The pprds-quality-rules JAR carries centrally versioned Checkstyle rules, resolved as a plugin dependency. The Java
parent binds Enforcer, Surefire, Failsafe, JaCoCo, Checkstyle, SpotBugs and PMD to the Maven lifecycle. Line coverage
80%, branch coverage 70% when coverage data exists. Enable pprd.tests.required and pprd.integration.required for
executable modules; aggregator modules may leave them false. JaCoCo does not enforce coverage when execution data is
missing; review reports and do not skip tests in CI. SpotBugs high-priority defects and PMD violations fail
verification. The custom Checkstyle baseline is intentionally smaller than Google style. Exceptions require documented
owner, rationale and expiry. Run the isolated validation script before publishing any rules change.
