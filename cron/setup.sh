#!/usr/bin/env bash
# Installs the cron job that runs the morning briefing every weekday at 6:30 AM EST.
# Run this script once to register the job: bash cron/setup.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ROUTINE_FILE="$REPO_DIR/routines/morning-briefing.md"
LOG_FILE="$REPO_DIR/cron/morning-briefing.log"

# 6:30 AM EST = 11:30 AM UTC (EDT/summer = 10:30 AM UTC)
# Using 10:30 UTC to align with EDT (UTC-4), which covers most of the year.
# Adjust to 11:30 if you are on EST (UTC-5) in winter and not on daylight saving.
CRON_SCHEDULE="30 10 * * 1-5"

CRON_CMD="$CRON_SCHEDULE cd \"$REPO_DIR\" && claude --dangerously-skip-permissions --print \"\$(cat '$ROUTINE_FILE')\" >> \"$LOG_FILE\" 2>&1"

# Remove any existing entry for this routine, then add the new one
(crontab -l 2>/dev/null | grep -v "morning-briefing"; echo "$CRON_CMD") | crontab -

echo "Cron job installed:"
echo "  $CRON_SCHEDULE  →  morning-briefing.md"
echo ""
echo "Logs will be written to: $LOG_FILE"
echo ""
echo "To verify: crontab -l | grep morning-briefing"
echo "To remove: crontab -l | grep -v morning-briefing | crontab -"
