#!/usr/bin/env bash
# Call the Bzzsim MCP server directly (stateless Streamable HTTP, JSON responses).
H=(-H 'content-type: application/json' -H 'accept: application/json, text/event-stream')
URL=https://bzzsim.com/mcp

curl -s "$URL" "${H[@]}" -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
echo
curl -s "$URL" "${H[@]}" -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"search_plans","arguments":{"country":"JP","days":7,"min_gb":3,"limit":3}}}'
echo
