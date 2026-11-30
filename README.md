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

The maintainer verifies the PR head and base again after validation, then
publishes `salesforce/check-only` on the tested merge commit and its PR
head. Strict branch protection requires the branch to be up to date.
Success means Salesforce returned `checkOnly: true` and the Apex test
passed. Only the status and a short description appear in GitHub.
Salesforce access and detailed validation output stay in the private
session.

[GitHub commit status API](https://docs.github.com/en/rest/commits/statuses#create-a-commit-status)

To reproduce the failure, change the greeting without updating the test.
After updating the expected greeting, validate the new proposed merge.
GitHub evaluates the status on that new commit.
