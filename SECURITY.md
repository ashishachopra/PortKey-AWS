# Security

Report suspected vulnerabilities privately to the repository maintainers or the
organization's admin team through an approved Westpac internal channel. Do not
disclose secrets or vulnerability details in a GitHub issue.

## Never commit secrets

Do not commit passwords, tokens, keys or credential-bearing connection strings
to this repository, including in scripts, config, notebooks, tests or example
files. Read them at runtime from an approved secret store or through OIDC, and
use obvious placeholders in samples such as `.env.example`.

If a secret is committed or a secret-scanning alert is raised, rotate the
credential first, then remove it from the code and close the alert with the
right reason. Deleting the file does not remove it from Git history. See the
[developer guide](https://ddai-westpac.ghe.com/wbc-common/ghe-as-code/blob/main/docs/developer-guide.md).

Repository security is governed by the enterprise
[security operating model](https://ddai-westpac.ghe.com/wbc-common/ghe-as-code/blob/main/docs/security-operating-model.md),
including the central pull-request security gate and remediation lanes.
