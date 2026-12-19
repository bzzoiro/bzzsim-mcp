# Bzzsim eSIM MCP server

Remote [Model Context Protocol](https://modelcontextprotocol.io) server that lets AI assistants search and buy **travel data eSIMs for 190+ countries** (plus regional and worldwide plans) from [Bzzsim](https://bzzsim.com).

- **Endpoint:** `https://bzzsim.com/mcp` (Streamable HTTP, no API key)
- **Registry:** `com.bzzsim/esim` in the [official MCP Registry](https://registry.modelcontextprotocol.io)
- Prices in USD, from $0.99. Data only: no phone number, calls or SMS.

The agent never pays: `create_order` returns a checkout link that the **user** opens to pay (card, Apple Pay, Google Pay). After payment the eSIM is issued automatically, usually in 1-5 minutes, and `get_order` returns the QR code and LPA activation string.

## Tools

| Tool | What it does |
|---|---|
| `list_destinations` | Every country with plans and its lowest price |
| `list_regional_esims` | Regional (`eu`, `as`, `am`, `mea`) and worldwide (`world`) eSIMs, optionally only those covering a country |
| `search_plans` | Plans for a country (ISO code) or regional product, filtered by days, minimum GB, type (total / daily / unlimited) and max price |
| `get_plan` | Coverage, networks and restrictions (throttling, uncovered regions…) to tell the user before buying |
| `create_order` | Creates an order for the user's email and returns `checkout_url` |
| `get_order` | Status; when delivered: `qr_png_url`, `lpa`, `smdp_address`, `activation_code` |

## Connect

**Claude (web / desktop):** Settings → Connectors → Add custom connector → `https://bzzsim.com/mcp`

**Claude Code**

```bash
claude mcp add --transport http bzzsim https://bzzsim.com/mcp
```

**Cursor / VS Code / any client with remote MCP** (`mcp.json`)

```json
{
  "mcpServers": {
    "bzzsim": { "url": "https://bzzsim.com/mcp" }
  }
}
```

**Clients that only speak stdio** (via [mcp-remote](https://www.npmjs.com/package/mcp-remote))

```json
{
  "mcpServers": {
    "bzzsim": { "command": "npx", "args": ["-y", "mcp-remote", "https://bzzsim.com/mcp"] }
  }
}
```

## Example

> "I'm going to Japan for 10 days and use a lot of Instagram. Find me an eSIM."

The assistant calls `search_plans(country="JP", days=10, min_gb=5)`, checks `get_plan` for restrictions, and after the user confirms, `create_order(package_id, email)` and hands over the payment link.

Raw JSON-RPC test: see [`examples/curl.sh`](examples/curl.sh).

## Also available

- Public REST API (OpenAPI): https://bzzsim.com/api/v1/docs
- Reseller API with wholesale prices: https://bzzsim.com/en/resellers
- LLM guide: https://bzzsim.com/llms.txt

Support: hello@bzzsim.com

## License

MIT for the contents of this repository. The service itself is operated by Bzzsim.
