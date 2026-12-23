# FaduJobs MCP Server

Official read-only remote [Model Context Protocol (MCP)](https://modelcontextprotocol.io) server for [FaduJobs](https://fadujobs.com) — search live direct-company job openings, hiring companies, and salary benchmarks directly from Claude, Cursor, VS Code, Windsurf, or any Streamable HTTP MCP client.

- **Endpoint:** `https://fadujobs.com/mcp` (Streamable HTTP, JSON-RPC 2.0)
- **Setup Guide & Client Tabs:** [https://fadujobs.com/docs/mcp](https://fadujobs.com/docs/mcp)
- **Official MCP Registry:** `com.fadujobs/fadujobs`
- **Glama Connector:** [glama.ai/mcp/connectors/com.fadujobs/fadu-jobs](https://glama.ai/mcp/connectors/com.fadujobs/fadu-jobs)
- **Auth:** None required — 100% free, read-only, no API key needed

## Available Tools

| Tool | Description |
|---|---|
| `search_jobs` | Search live direct-company roles by keyword, skills, category, work mode (`REMOTE` / `HYBRID` / `ONSITE`), country, city, seniority, salary, and freshness |
| `get_job` | Fetch full structured details for a specific role by slug |
| `search_companies` | Search hiring companies with active openings |
| `get_company` | Fetch company profile and live openings summary |
| `salary_stats` | Query disclosed salary benchmarks by skill, category, and location |

## Quick Setup

### Claude Desktop / Cursor / Windsurf / VS Code

Add the remote Streamable HTTP endpoint to your MCP client configuration:

```json
{
  "mcpServers": {
    "fadujobs": {
      "url": "https://fadujobs.com/mcp"
    }
  }
}
```

For client-specific setup instructions (Claude Desktop, Claude Code, Cursor, VS Code, Windsurf, ChatGPT, Codex, and custom clients), see [https://fadujobs.com/docs/mcp](https://fadujobs.com/docs/mcp).

### Run Locally (Stdio / Docker)

For clients that require a local stdio MCP server, run the included zero-dependency bridge directly with Node.js 20+ or Docker:

```bash
node index.js
```

```bash
docker build -t fadujobs-mcp .
docker run -i --rm fadujobs-mcp
```

### Test with `curl`

```bash
curl -sS -X POST https://fadujobs.com/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"search_jobs","arguments":{"query":"react","limit":5}}}'
```

## Links

- Browse live jobs: [https://fadujobs.com/jobs](https://fadujobs.com/jobs)
- Check your CV reach privately (zero AI, offline PDF parse): [https://fadujobs.com/cv-check](https://fadujobs.com/cv-check)
- Ghost & re-stamped job detection: [https://fadujobs.com/ghost-jobs](https://fadujobs.com/ghost-jobs)
- Salary benchmarks: [https://fadujobs.com/salaries](https://fadujobs.com/salaries)

## License

MIT
