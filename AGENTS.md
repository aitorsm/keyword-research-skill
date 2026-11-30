# AGENTS.md

- `plugin/` is what the Claude plugin directory publishes, and auto-publish is on: a push to `main` that changes `plugin/` reaches users once it passes the directory's checks. Show the maintainer the changed text and get a yes before pushing anything under `plugin/`.
- Keep scripts and any non-Markdown, non-JSON, non-image file out of `plugin/`; the directory rejects them. `install.sh` and `uninstall.sh` stay at the repository root.
- The skill text also lives in apify/awesome-skills (`skills/apify-keyword-research`). Keep both copies in step; that copy carries the `--user-agent` flag its repository requires.
- No tracking or affiliate links, no credentials, no Actor source code in this repository.
