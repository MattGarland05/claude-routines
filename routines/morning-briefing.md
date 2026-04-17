# Morning Briefing Routine

**Schedule:** Weekdays at 6:30 AM EST  
**Post to:** #my-productivity-channel (Slack channel ID: C0AU2583JD7)

---

## Instructions

You are running the daily morning briefing. Follow every step below in order. Do not skip any step.

### Step 1 — Collect Slack Messages

Use the Slack MCP tools to gather:
- All unread or recent **direct messages** sent since the previous weekday
- All unread or recent messages in every **channel** the user is a member of, sent since the previous weekday

For each message note: sender, channel/DM, timestamp, and a one-sentence summary of the content.

### Step 2 — Collect Gmail Messages

Use the Gmail MCP tools to search for emails received since the previous weekday:
- Search query: `in:inbox newer_than:1d` (use `newer_than:3d` on Mondays to cover the weekend)
- For each email note: sender, subject, date, and a one-sentence summary.

### Step 3 — Collect Monday.com Items

Use the Monday.com MCP tools to read the following boards:

1. Board ID `18404363852` — https://simplemining-company.monday.com/boards/18404363852  
2. Board ID `18404360449` — https://simplemining-company.monday.com/boards/18404360449  
3. Board ID `18404291474` — https://simplemining-company.monday.com/boards/18404291474  

For each board, retrieve all **active items** (not archived/done). Note: item name, status, assignee, due date, and any recent updates posted since the previous weekday.

### Step 4 — Categorize Everything

Review all items collected from Slack, Gmail, and Monday.com and sort each one into exactly one of these three buckets:

**HIGHEST PRIORITY**  
Items that require action TODAY. Criteria:
- Due today or already overdue
- Someone is explicitly blocked or waiting on a response
- Time-sensitive decision or approval needed
- Escalation or urgent flag from a person or system

**DON'T LET SLIP**  
Items that don't need action today but must not be forgotten. Criteria:
- Due within the next 3 business days
- Ongoing thread that needs a reply soon (within 24–48 hrs)
- Action items from recent conversations not yet started
- Anything a colleague flagged as important

**SAFE TO IGNORE**  
Items that can wait or need no action. Criteria:
- FYI messages / newsletters / automated notifications
- Already-resolved threads
- Items due more than 3 business days out with no blockers
- Low-signal status updates

### Step 5 — Post to Slack

Use the Slack MCP `slack_send_message` tool to post the briefing to channel **C0AU2583JD7** (#my-productivity-channel).

Format the message exactly as shown below (use Slack markdown):

```
*📋 Morning Briefing — [Day, Month DD YYYY]*

*🔴 HIGHEST PRIORITY*
• [Source: Slack/Gmail/Monday] *[Title/Subject/Item]* — [One-line why it's urgent]
• ...

*🟡 DON'T LET SLIP*
• [Source] *[Title]* — [One-line context]
• ...

*🟢 SAFE TO IGNORE*
• [Source] *[Title]* — [One-line reason it can wait]
• ...

_Sources checked: Slack DMs & channels · Gmail inbox · Monday.com boards (3)_
```

If a category has no items, write `• _Nothing today_` under that heading.

Keep each bullet to one line. Do not add preamble or sign-off text outside the template above.
