# Google Tasks for ChatGPT: plugin and MCP server by Sidekick

![Google Tasks for ChatGPT, a plugin and MCP server by Sidekick](.github/banner.png)

<p align="center">
  <a href="https://heysidekick.app/docs/ai/connect/chatgpt/?utm_source=github-chatgpt-plugin"><img src=".github/connect.svg" alt="Connect to ChatGPT" height="40"></a>
  &nbsp;
  <a href="https://heysidekick.app/docs/ai/quickstart/?utm_source=github-chatgpt-plugin"><img src=".github/quickstart.svg" alt="Quick start" height="40"></a>
</p>

Manage your Google Tasks by asking. ChatGPT tells you what's overdue and what can wait, plans your week from what's due, adds and reschedules tasks, and clears out the ones you wrote down twice. Every change lands in Google Tasks straight away, so it's there in Gmail, Calendar and on your phone.

## What you can ask

- "What's overdue in my Google Tasks, and what can wait?"
- "Plan my week from what's due."
- "Add 'Book the car service' for next Tuesday in my Home list."
- "Find the duplicates in my lists and clear them out."
- "Mark 'Renew the parking permit' as done."

## Connect it to ChatGPT

The plugin is in review for ChatGPT's directory. Until it's listed, add the MCP server yourself, on the ChatGPT plans that allow custom connectors:

1. In ChatGPT, open **Settings**, then **Apps & Connectors**, and turn on **Developer mode** under **Advanced settings**.
2. Choose **Create**, pick **OAuth**, name it *Sidekick* and paste this address:

   ```text
   https://mcp.heysidekick.app/mcp
   ```

3. Sign in on Google's own page and choose which lists ChatGPT can use.

The [ChatGPT guide](https://heysidekick.app/docs/ai/connect/chatgpt/?utm_source=github-chatgpt-plugin) has the steps with more detail. The same server works in Claude, Cursor, Codex and other MCP apps: see the [quick start](https://heysidekick.app/docs/ai/quickstart/?utm_source=github-chatgpt-plugin).

## What it can do

| | Tools |
|---|---|
| Read | `list_task_lists`, `list_tasks`, `search_tasks`, `get_task`, `review_pending`, `find_duplicates` |
| Change | `add_task`, `create_task_list`, `update_task`, `complete_task`, `reopen_task`, `move_task` |
| Delete, in two steps | `preview_delete`, then `delete_tasks` after you say yes |

Each one is described in the [tools reference](https://heysidekick.app/docs/ai/tools/?utm_source=github-chatgpt-plugin).

## Your data

- You sign in on Google's page. Sidekick asks only for your tasks and your email address.
- You choose which Google account and which lists ChatGPT can use, and can change that or disconnect at any time.
- Your tasks pass through to answer you: they're held only briefly, never logged, and never used to train AI.
- Deletes are shown to you first and only happen after you say yes.

More in [how Sidekick keeps your tasks safe](https://heysidekick.app/docs/ai/security/?utm_source=github-chatgpt-plugin) and the [privacy policy](https://heysidekick.app/privacy/?utm_source=github-chatgpt-plugin).

## In this repository

- `plugin.json`: the listing ChatGPT shows, with its test cases.
- `mcp.json`: where the MCP server is and how ChatGPT signs in to it.
- `skills/google-tasks/`: the skill that tells ChatGPT how to work with your tasks.
- `build.sh`: packs those into the ZIP that is uploaded to OpenAI. Each [release](https://github.com/meSingh/google-tasks-for-chatgpt/releases) carries one.

The MCP server itself is a hosted service; its code is not in this repository.

## More from Sidekick

- [Google Tasks for AI](https://heysidekick.app/google-tasks-for-ai/?utm_source=github-chatgpt-plugin): the same server for every AI app.
- [Google Tasks for Claude](https://heysidekick.app/r/claude-plugin/): the same in Claude, from its directory.
- [Google Tasks for Mac](https://heysidekick.app/google-tasks-for-mac/?utm_source=github-chatgpt-plugin): your tasks as floating cards on the desktop.

## Help

Questions and problems: [heysidekick.app/support](https://heysidekick.app/support/?utm_source=github-chatgpt-plugin), or open an issue here.

## Licence

MIT. Google Tasks is a trademark of Google LLC. ChatGPT is a trademark of OpenAI.
