# start-manager

`/manager` for Claude Code: turn one chat into the manager of every other open Claude Code chat on your computer. One board, one list of questions for you, no two chats stepping on each other.

```
/manager                          start: find every open chat, ask each for its status, build the board
/manager status                   show the board
/manager assign <chat> <task>     give a task or issue to a chat
/manager ask <chat|all> <msg>     ask one chat, or all of them, something
/manager stop                     stop checking and write a final summary
```

## What it manages

1. **The board:** every open chat, its repo, branch, task, and whether it's working, idle, waiting for you, blocked or done.
2. **Handing out work:** tasks and issues to idle chats, never the same issue to two chats.
3. **Collisions:** two chats on the same repo and branch, the same files, or both about to push, render or deploy.
4. **Questions for you:** every question and approval from every chat in one numbered "Needs you" list. Your answers go back to the right chat.
5. **Your rules:** reminds chats of your CLAUDE.md rules (approval stops, no deploys, no secrets).
6. **Progress:** commits, pull requests and finished outputs, opening anything you can look at or listen to.
7. **Stuck chats:** nudges them, or moves their task to another chat.
8. **Handoffs:** tells a chat when what it's waiting for from another chat is ready.
9. **Reviews:** after each batch, an agent checks the code and the pages for bugs, UX problems and user flow, and files what it finds as issues.
10. **Reports:** the board on demand, and a summary for when you're back.

**Personal rules (optional):** put how you talk and how you like decisions made in `~/.claude/manager/rules.md`. Only the manager reads it, and it stays on your computer.

The manager doesn't do the work itself, and can't approve anything you haven't already approved. The board is kept at `~/.claude/manager/board.md`. Checks run every 10 minutes, only while the manager chat is idle.

## See it in a terminal

```
board          live screen, refreshes by itself (arrows scroll, q quits)
board --once   print it once
```

Each task is a row: number, done or not, task, time needed, time spent. The task column grows and shrinks with the window. Times come from the task lines in the /overtime log, or from the project's `issue-estimates.md`. When `board` is updated, it reloads in the same window.

**KPI TODAY** counts, for each project on the board since midnight: issues closed, issues filed, issues left open and commits, plus issues closed in the last 7 days. The issue numbers come from GitHub every 2 minutes, through `gh`.

Five parts: **WORKING**, **ON HOLD**, **OVERNIGHT PLAN**, **STUCK** and **NEEDS YOU**. It reads files on your computer, so it uses no tokens. The plan comes from each chat's [/overtime](https://github.com/kendramoss/start-overtime) log, and the Needs you list from the manager's board. A chat counts as stuck when it's busy but silent for 20 minutes, stopped for 30 minutes with tasks left, or closed with work unfinished. In the day (8 AM to midnight), a plan of 10 tasks or fewer is shown under WORKING and ON HOLD instead, because it's being done now. Needs Linux and Python 3.

## Install

```bash
git clone https://github.com/kendramoss/start-manager ~/code/start-manager
~/code/start-manager/install.sh
```

Or install every skill at once from [start-skills](https://github.com/kendramoss/start-skills). Needs Claude Code with ListAgents, SendMessage and scheduled prompts (CronCreate).
