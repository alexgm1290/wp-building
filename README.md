# wp-building

Our system for building and running WordPress + Etch + ACSS sites with an agent, from the cloud.

**Start here:** [docs/wp-etch-build-playbook.md](docs/wp-etch-build-playbook.md): the goal, the skills, our plugins, the step-by-step build, the rules, new-site setup and what is still open.

Scripts, fixtures and Etch/ACSS references currently live in `alexgm1290/twoeleven-studio` under `skills/`.

**Per-site tracking:** `sites/<client-slug>/` holds each site's brief, `site.json`, design tokens, page specs/copy, dated snapshots and `CHANGELOG.md`. Scaffold with `tools/new-site.sh <slug> "<Client>" [url] [role]`; commit with `tools/site-commit.sh`. No secrets, ever (`tools/secret-scan.sh`, CI).
