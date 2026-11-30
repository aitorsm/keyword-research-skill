# Keyword research skill for AI assistants

Ask Claude Code, Cursor, Codex or any assistant that reads skills for search volumes, and get Google's numbers back as a table.

- **Search volume, CPC and trend** for a keyword list, in any country and language.
- **Related keywords** for a seed, each with its volume.
- **Long-tail searches and questions** people type into Google, YouTube and Bing.

One number per keyword, not a range, and no Google Ads account needed.

## Example prompts

- "Get US search volume and CPC for these 30 keywords and sort them by volume."
- "Which of these blog topics get more than 1,000 searches a month in Germany, in German?"
- "I sell standing desks in the UK. Find related keywords and the questions people ask, with volumes."

It does not do keyword difficulty, backlinks, competitor keywords or rank tracking.

## Who maintains it, and what it costs

I'm Aitor Sánchez ([@aitorsm](https://github.com/aitorsm)). I maintain this skill, and I build and sell the two Apify Actors it runs: [Keyword Volume](https://apify.com/aitorsm/keyword-volume) and [Long Tail Keyword Generator](https://apify.com/aitorsm/keyword-fanout). The skill is free and MIT licensed. The data is paid:

| What you get | Price per row |
|---|---|
| Volume, CPC and trend for a keyword | $0.012 |
| A long-tail keyword or question | $0.005 |
| A long-tail keyword with volume | $0.012 |

You pay Apify for the rows returned. There is no subscription. 100 keywords cost $1.20. The skill tells the assistant to estimate the cost first and to ask you above about $5.

This repository contains no tracking or affiliate links.

## Requirements

- An [Apify](https://apify.com) account.
- The Apify CLI: `npm install -g apify-cli`, then `apify login`. Setting `APIFY_TOKEN` in your environment works too.

The skill never asks for your token and never prints it.

## Install

Claude Code, as a plugin:

```
/plugin marketplace add aitorsm/keyword-research-skill
/plugin install keyword-research@keyword-research-skill
```

Any assistant, with the skills CLI:

```bash
npx skills add aitorsm/keyword-research-skill
```

Or with the script, which copies the skill into `~/.claude/skills/keyword-research` and changes nothing else:

```bash
git clone https://github.com/aitorsm/keyword-research-skill.git
cd keyword-research-skill
bash install.sh
```

Remove it with `bash uninstall.sh`.

## Use it without the CLI

Both Actors answer a single request through Apify's hosted MCP server. Add this address as an MCP server in your assistant and sign in with your Apify account:

```
https://mcp.apify.com/?tools=aitorsm/keyword-volume,aitorsm/keyword-fanout
```

## With Claude SEO

The skill works next to [Claude SEO](https://github.com/AgriciDaniel/claude-seo) as a separate install. It adds keyword volumes without a Google Ads account and does not change Claude SEO's files or dependencies.

## Support

Open an issue in this repository.
