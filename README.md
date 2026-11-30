# Salesforce PR gate demo

This synthetic Salesforce project shows how a required GitHub status check
can gate pull requests. The project contains a greeting class and one Apex
test. GitHub branch protection on `main` requires `salesforce/check-only`
for the current proposed merge, including for repository administrators.

## How the check runs

A maintainer validates the proposed merge from a private session against a
disposable Salesforce scratch org. After checking out the proposed merge
commit, run the Salesforce CLI with the scratch org's local alias.

```sh
sf project deploy start --dry-run --source-dir force-app \
  --target-org <scratch-org-alias> --test-level RunLocalTests --wait 10 --json
```

The maintainer publishes a commit status for that proposed merge. Success
means the deployment returned `checkOnly: true` and its Apex test passed.
A failed Apex test produces a failing status. Only the result and a short
description appear in GitHub. Salesforce access and detailed validation
output stay in the private session.

To reproduce the failure, change the greeting without updating the test.
After updating the expected greeting, validate the new proposed merge.
GitHub evaluates the status on that new commit.
