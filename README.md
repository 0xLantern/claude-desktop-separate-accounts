# Claude Desktop, separate accounts

Keep two Claude Desktop accounts open side by side, for example personal and
work. Each one has its own window, sign-in, chats and MCP servers.

One small script per system, no extra software. Each script adds a launcher
that starts the normal Claude app with a second data folder. Your first account
is never moved, changed or deleted.

This is an unofficial project. It is not made or supported by Anthropic.

## Windows

You need [Claude Desktop](https://claude.ai/download) installed.

1. On this page, choose **Code**, then **Download ZIP**, and extract it.
2. Open the extracted folder, click the address bar, type `powershell` and
   press Enter.
3. Run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\windows.ps1
   ```

4. Open **Claude - Account 2** from your desktop or Start menu and sign in with
   the other account.

## Mac

The Mac script has **not been tested on a Mac yet**. Its syntax is checked, and
it only adds one launcher and one folder. If something goes wrong, please open
an issue.

1. Download and extract the ZIP as above, then open Terminal.
2. Type `cd `, drag the extracted folder into the window and press Return.
3. Run:

   ```bash
   bash mac.sh
   ```

4. Open **Claude - Account 2** from the Applications folder inside your home
   folder and sign in with the other account.

To keep it in the Dock, drag that launcher there. The icon of a running Claude
window belongs to the normal app, so pinning it opens your first account.

## Pick another name, or add more accounts

| | Windows | Mac |
|---|---|---|
| Name it "Work" | `powershell -ExecutionPolicy Bypass -File .\windows.ps1 -Name Work` | `bash mac.sh Work` |
| Undo it | `powershell -ExecutionPolicy Bypass -File .\windows.ps1 -Name Work -Remove` | `bash mac.sh --remove Work` |

Run it once per account. The scripts stop if a launcher with that name already
exists and opens something else.

Undo removes the launcher and keeps the data. To remove the data too, close
that Claude window and delete its folder inside `ClaudeProfiles` in your home
folder. That signs the account out on this computer and deletes its local
settings.

## Good to know

- **Sign in with an email code.** On Windows, links that return from the browser
  to the app open your first account. So sign in to the second account with
  email and type the code, not with Google. Expect the same on a Mac.
- **Updates.** Both windows run the same installed app, so there is one app to
  update. The Windows shortcut uses the app's fixed alias, not a path with a
  version number in it, so it still works after an update.
- **MCP servers.** Each account reads its own `claude_desktop_config.json`. The
  second one is in `ClaudeProfiles`, inside the folder with the account's name.
- **Claude Code is shared.** The Code tab uses the same `.claude` folder in your
  home folder for every account, so settings, skills and memory there are not
  separate.
- **Memory.** The second window is a second full copy of the app. Close it when
  you do not need it.
- **Plans and limits.** Each account keeps its own plan and its own terms. This
  is for accounts you already use for different things, not a way around
  Anthropic's rules.

## Why not a folder in AppData?

Most guides put the second folder in `%LOCALAPPDATA%`. The current Windows app
is a packaged app, so Windows keeps what it writes there in a private copy and
deletes it when you uninstall Claude. A folder in your home folder stays where
you can see it.

## Credit

The idea came from
[Run Two Claude Desktop Accounts Side by Side](https://sumptuous-abrosaurus-899.notion.site/Run-Two-Claude-Desktop-Accounts-Side-by-Side-100-Free-Unlimited-3f645777f1d08059b7edfd0dd2f85cfe).
The scripts and this guide are written from scratch.
