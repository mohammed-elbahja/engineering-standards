# Release runbook

1. Run `python3 release-automation/set-version.py 1.0.0` and review the diff.
2. Run `bash bootstrap-scripts/validate.sh` and `bash release-automation/check-version.sh 1.0.0`.
3. Commit and merge into main. Configure the GitHub environment standards-release and package permissions.
4. Manually dispatch Publish engineering standards with version 1.0.0. This publishes the quality JAR and parent POM to
   GitHub Packages; publication is not atomic across artifacts. Investigate partial publication before retrying.
5. After verifying both packages, create and push tag v1.0.0 on the published commit. Consumers pin this tag or its SHA
   and the Maven version.
6. For application artifact signing use `verify-release.sh` from the application root with configured GPG credentials.
   Standards publication itself is not signed by default.
