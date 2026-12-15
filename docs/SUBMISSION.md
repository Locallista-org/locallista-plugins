# Submission notes

Everything here is entered in the portals, not shipped in the packages.

## Anthropic (claude.ai/directory/manage)

1. **Plugin bundle**: Submit new → Plugin bundle → repository `Locallista-org/locallista-plugins`, plugin path `anthropic`, branch `main` → Validate → submit. The repository can stay private during review and must be public before the listing goes live.
2. **Pair with the connector**: the existing *Locallista* MCP connector listing stays. The plugin points at the same server URL.
3. **Connector one-liner** (Edit tab of the connector listing, goes through review):
   > Find reviewed local professionals (home services, beauty, weddings and events, lessons, health, legal and moving) in Amsterdam, Barcelona, Lisbon, Luxembourg, Madrid and Singapore.
4. Local check before pushing: `claude plugin validate ./anthropic`.

## OpenAI (ChatGPT plugin portal)

Upload `dist/locallista-openai-<version>.zip` (built by `scripts/sync.sh`).

`openai/` started from the 0.1.6 package. Listing text, review prompts, positive and negative test cases, the demo video URL and release notes all live in `openai/plugin.json` under `extensions.com.openai`. Reviewer credentials go only in the portal's **Review details**, never in the package.
