# hello-world

Learning space for AI agent email infrastructure.

## AgenticMail

This repo has [AgenticMail](https://github.com/agenticmail/agenticmail) set up — a self-hosted email platform that gives AI agents real email addresses.

### How it works

- **Mail server**: Stalwart runs in Docker, stores and routes email locally
- **API**: REST API at `http://127.0.0.1:3829`
- **MCP tools**: 62 `mcp__agenticmail__*` tools available in Claude Code sessions
- **Agent address**: `claudecode@localhost`

### Session startup

The `.claude/hooks/session-start.sh` hook automatically starts Docker and agenticmail at the beginning of each remote session.

### Useful commands

```bash
agenticmail status        # check all services
agenticmail start         # start services manually
agenticmail setup         # connect external email (Gmail/Outlook/custom domain)
agenticmail logs          # view logs
```

### Config

Credentials and settings are stored in `~/.agenticmail/config.json`.
The MCP server is registered in `~/.claude.json`.
