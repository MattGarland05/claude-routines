# Claude Routines

This repository stores automated Claude Code routines — scheduled prompts that Claude runs on a recurring basis using connected MCP tools.

## Repository Structure

```
routines/          Prompt files that define what Claude does each run
cron/              Cron setup scripts and configuration
```

## Running a Routine Manually

```bash
claude --dangerously-skip-permissions --print "$(cat routines/morning-briefing.md)"
```

## Scheduling

See `cron/setup.sh` to install the cron job that triggers routines automatically.

## Routines

| File | Schedule | Description |
|------|----------|-------------|
| `routines/morning-briefing.md` | Weekdays 6:30 AM EST | Checks Slack, Gmail, Monday.com and posts a prioritized briefing to #my-productivity-channel |

## MCP Tools Required

- **Slack** — reading DMs/channels, posting messages
- **Gmail** — reading inbox
- **Monday.com** — reading board items
