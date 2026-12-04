# sites/
One folder per client site, created by `tools/new-site.sh <slug> "<Client>" [url] [role]` from `_template/`. No secrets ever (CI runs `tools/secret-scan.sh`). Each build or settings change: snapshot before and after, add a CHANGELOG line, `tools/site-commit.sh <slug> "<message>"`, PR to main.
