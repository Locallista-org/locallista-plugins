# Locallista plugins

The Locallista plugin for Claude and for ChatGPT. Both connect to the same server, `https://www.locallista.com/mcp`, and ship the same three skills, `local-service-prices`, `find-local-pros` and `contact-local-pro`.

```
shared/        the only files to edit: the skill, README, LICENSE and icon
anthropic/     Claude plugin (.claude-plugin/plugin.json, .mcp.json); submitted from GitHub, path "anthropic"
openai/        ChatGPT plugin (plugin.json with listing + review cases, mcp.json, assets/); uploaded as a ZIP
scripts/sync.sh  copies shared/ into both folders and builds dist/locallista-openai.zip
docs/SUBMISSION.md  portal steps and listing text
```

## Making a change

1. Edit the skills in `shared/skills/` (or `shared/README.md`).
2. Run `scripts/sync.sh`.
3. Raise `version` in both `anthropic/.claude-plugin/plugin.json` and `openai/plugin.json`.
4. Commit and push. The Anthropic directory picks up the new commit from `main`; upload the new ZIP to OpenAI.

CI runs `scripts/sync.sh --check` and fails if a plugin folder has drifted from `shared/`.

The skill holds no category lists. Categories and services come live from the server's `list_jobs` tool for each city, so one skill covers all six markets.
