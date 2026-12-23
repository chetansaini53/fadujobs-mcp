# FaduJobs MCP Server

Open-source [Model Context Protocol (MCP)](https://modelcontextprotocol.io) server for [FaduJobs](https://fadujobs.com) — query live direct-company job openings, hiring companies, and disclosed salary benchmarks directly from Claude, Cursor, VS Code, Windsurf, or any stdio MCP client.

This repository contains the complete standalone Node.js MCP server (`index.js`) with zero external runtime dependencies, backed directly by the public FaduJobs REST API (`https://fadujobs.com/api`). No API key is required.

## Available Tools

| Tool | Description |
|---|---|
| `search_jobs` | Search live direct-company jobs with Boolean search operators (`react -senior`, `go OR rust`, `title:staff`) and filters for work mode, country, city, category, seniority, experience, visa sponsorship, and freshness |
| `get_job` | Fetch structured job details by slug or URL, including sanitized description, must-have / good-to-have skills, disclosed salary, and freshness dates |
| `search_companies` | Search hiring companies by name, country, remote roles, or startup status |
| `get_company` | Fetch a company's profile, open role count, and up to 10 current openings |
| `salary_stats` | Query disclosed yearly salary midpoints and percentiles (`p25`/`p50`/`p75`/`p90`) in `USD`, `INR`, `EUR`, or `GBP` |

## Running Locally

### With Node.js (20+)

```bash
node index.js
```

### With Docker

```bash
docker build -t fadujobs-mcp .
docker run -i --rm fadujobs-mcp
```

### MCP Client Configuration (Claude Desktop / Cursor / Windsurf)

```json
{
  "mcpServers": {
    "fadujobs": {
      "command": "node",
      "args": ["/path/to/fadujobs-mcp/index.js"]
    }
  }
}
```

### Environment Variables

| Variable | Default | Description |
|---|---|---|
| `FADUJOBS_API_BASE` | `https://fadujobs.com/api` | Base URL for the public FaduJobs REST API |
| `FADUJOBS_SITE_ORIGIN` | `https://fadujobs.com` | Public web origin used for canonical job and company links |
| `FADUJOBS_TIMEOUT_MS` | `15000` | HTTP request timeout in milliseconds |

## Links

- Browse live jobs: [https://fadujobs.com/jobs](https://fadujobs.com/jobs)
- CV reach check: [https://fadujobs.com/cv-check](https://fadujobs.com/cv-check)
- Ghost & re-stamped job detection: [https://fadujobs.com/ghost-jobs](https://fadujobs.com/ghost-jobs)
- Salary benchmarks: [https://fadujobs.com/salaries](https://fadujobs.com/salaries)

## License

MIT
