# browserstack-mcp-http

BrowserStack's official stdio MCP server over HTTP, behind a fixed API key and a Cloudflare tunnel.

**You may not need this.** BrowserStack hosts its own HTTP server at `https://mcp.browserstack.com/mcp`, with an OAuth login:

```
claude mcp add --transport http browserstack https://mcp.browserstack.com/mcp
```

Use this project only when a client can't do an OAuth login and needs a fixed key.

## Setup

1. Copy `.env.example` to `.env` and fill it in.
2. In the Cloudflare dashboard, create a tunnel and put its token in `TUNNEL_TOKEN`.
   Add a public hostname to it that points to `http://proxy:8080`.
3. Start it:

   ```
   docker compose up -d --build
   ```

4. Connect a client:

   ```
   claude mcp add --transport http browserstack https://YOUR_HOSTNAME/mcp --header "X-API-Key: YOUR_MCP_API_KEY"
   ```

## Try it without a Cloudflare account

This prints a temporary `trycloudflare.com` address. `TUNNEL_TOKEN` can stay empty.

```
docker compose run --rm --build tunnel tunnel --url http://proxy:8080
```

Afterwards, run `docker compose down`.

## Good to know

- Clients must send the key as `X-API-Key: <MCP_API_KEY>`. `Authorization: Bearer` is not accepted.
- Anyone with `MCP_API_KEY` can use your BrowserStack account.
- Tools that take a local file path or test `localhost` see the container, not your computer.
- It serves MCP revision 2026-07-28 and the older ones, whichever the client speaks.
- To update, change the versions in `Dockerfile` and `compose.yaml`, then run the start command again.
