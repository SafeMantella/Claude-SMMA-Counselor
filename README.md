# Claude SMMA Counselor

A plug-and-play skill pack that turns [Claude Code](https://claude.ai/code) into a Social Media Marketing Agency (SMMA) specialist — **completely free, no API keys required**.

## What's included

### 3 Skills

| Skill | Invoke with | What it does |
|---|---|---|
| **Profile Analyzer** | `/profile-analyzer` | Audits public profiles on Instagram, TikTok, YouTube, Twitter/X, LinkedIn |
| **Content Strategist** | `/content-strategist` | Writes captions, researches hashtags, builds editorial calendars |
| **SEO Web** | `/seo-web` | Full on-page SEO audit with 35-point checklist + SERP analysis |

### 2 MCPs (Model Context Protocol servers)

| MCP | Package | What it does |
|---|---|---|
| `fetch` | `mcp-server-fetch` (Anthropic official) | Fetches any URL and converts to clean text/Markdown |
| `duckduckgo` | `ddg-mcp-search` | Web search without API key or tracking |

Both MCPs provide real-time web access so Claude can analyze live profiles and pages.

---

## Prerequisites

- [Claude Code CLI](https://claude.ai/code) installed and authenticated
- Python 3.10+ with pip
- Node.js 18+ with npm

---

## Installation

```bash
git clone https://github.com/SafeMantella/Claude-SMMA-Counselor.git
cd Claude-SMMA-Counselor
chmod +x install.sh
./install.sh
```

Then **restart Claude Code** and you're ready.

---

## Uninstall

```bash
chmod +x uninstall.sh
./uninstall.sh
```

---

## Usage

### Analyze a social media profile

```
/profile-analyzer

Analyze the Instagram profile @username
```

Claude will fetch the public profile, supplement with DuckDuckGo search, and generate a structured report covering: positioning, content strategy, engagement signals, strengths, gaps, and opportunities.

**Supported platforms:** Instagram · TikTok · YouTube · Twitter/X · LinkedIn

---

### Create content

```
/content-strategist

Write 3 caption variations for an Instagram Reel about [topic].
Tone: [casual/professional/inspirational]. Target: [audience].
```

Also works for:
- Hashtag research: `Research hashtags for [niche] on Instagram`
- Editorial calendar: `Build a 4-week content calendar for [brand] posting 5x/week`
- Repurposing: `Give me a repurposing plan for this blog post: [URL]`

---

### SEO audit

```
/seo-web

Audit the SEO of [URL] for the keyword "[target keyword]"
```

Outputs a full report with: tag extraction, 35-point checklist score, SERP competitor comparison, prioritized issues, and quick wins.

---

## Limitations

- **Instagram** heavily blocks scrapers — if the profile page returns a login wall, Claude will fall back to DuckDuckGo search + indexed data
- **LinkedIn** limits public data significantly — analysis relies mostly on Google-indexed content
- **Follower counts and engagement rates** are shown only when publicly visible; Claude will not fabricate metrics
- This tool uses **public data only** — it cannot access private accounts or paid analytics platforms

---

## Security & Privacy

- Zero API keys required
- No data sent to third-party services (DuckDuckGo does not track searches)
- Skills run locally inside your Claude Code session
- No telemetry or analytics in any installed component

---

## How it works

```
User request
    ↓
Claude Code loads the skill (SKILL.md)
    ↓
Claude uses MCP Fetch → fetches the target URL/page
Claude uses MCP DuckDuckGo → runs supplementary searches
    ↓
Claude analyzes the data and fills the report template
    ↓
Output delivered in your terminal
```

---

## Acknowledgements

Built on:
- [Claude Code](https://claude.ai/code) by Anthropic
- [mcp-server-fetch](https://pypi.org/project/mcp-server-fetch/) — official Anthropic MCP
- [ddg-mcp-search](https://www.npmjs.com/package/ddg-mcp-search) — community DuckDuckGo MCP
- [Model Context Protocol](https://modelcontextprotocol.io/)
