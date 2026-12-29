# opencode-stash

A prompt stash for **OpenCode Desktop**. Halfway through a prompt and need to ask something else first? Press **Ctrl+S**, ask it, then bring your draft back.

![The stash list above the prompt box](assets/screenshot.png)

## Install

Linux and macOS:

```sh
curl -fsSL https://get.eshayat.com/opencode-stash/install.sh | sh
```

Then:

1. Quit OpenCode Desktop completely and open it again.
2. Allow the **Stash** plugin when Desktop asks. It asks once for any plugin that does not ship with the app, and again after an update changes its files.

Want to read the script before running it? It is [install.sh](install.sh).

### Windows, or by hand

Copy [`plugin/plugin.toml`](plugin/plugin.toml) and [`plugin/init.js`](plugin/init.js) into a folder named `stash` inside your OpenCode plugins folder:

```
~/.config/opencode/plugins/stash/
```

On Windows that is `%USERPROFILE%\.config\opencode\plugins\stash\`.

## Use

| You do | What happens |
|---|---|
| **Ctrl+S** with text in the prompt | The text is stashed and the prompt is cleared |
| **Ctrl+S** on an empty prompt, one draft | The draft comes back |
| **Ctrl+S** on an empty prompt, several drafts | The list opens |
| Click **N stashed** above the prompt | Same as the two rows above |
| **↑ / ↓** in the list | Pick a draft |
| **Enter** or click a draft | Restore it |
| **Delete**, **Backspace** or **Remove** | Delete it |
| **Esc** | Close the list |

The command palette also has **Stash or restore prompt** and **Open stashed prompts**. You can change the shortcut in **Settings → Shortcuts**.

Restoring a draft while you have other text in the prompt stashes that text first, so nothing is lost.

## Good to know

- **Text only.** Attachments are not stashed; they stay in the prompt. Mentions come back as plain text.
- Drafts are saved on your computer by OpenCode's plugin storage and shared between its windows.
- This is for the Desktop app, not the terminal interface.

## Requirements

OpenCode Desktop **2.7.0** or newer. It was tested on 2.7.0 on Linux; macOS and Windows have not been tested.

## Update or remove

Update by running the install command again.

Remove:

```sh
curl -fsSL https://get.eshayat.com/opencode-stash/install.sh | sh -s -- --uninstall
```

## License

[MIT](LICENSE)
