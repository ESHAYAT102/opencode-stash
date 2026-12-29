# opencode-stash

A prompt stash for **OpenCode Desktop**. Halfway through a prompt and need to ask something else first? Press **Ctrl+S**, ask it, then bring your draft back.

![The stash list open over the prompt box](assets/screenshot.png)

## Install

macOS and Linux:

```sh
curl -fsSL https://get.eshayat.com/opencode-stash/scripts/install.sh | sh
```

Windows PowerShell:

```powershell
irm https://get.eshayat.com/opencode-stash/scripts/install.ps1 | iex
```

Then:

1. Quit OpenCode Desktop completely and open it again.
2. Allow the **Stash** plugin when Desktop asks. It asks once for any plugin that does not ship with the app, and again after an update changes its files.

The plugin is installed to:

```
~/.config/opencode/plugins/stash/          # macOS and Linux
$HOME\.config\opencode\plugins\stash\       # Windows
```

If `OPENCODE_CONFIG_DIR` is set, the scripts use its `plugins/stash` folder.

### By hand

Copy [`plugin/plugin.toml`](plugin/plugin.toml) and [`plugin/init.js`](plugin/init.js) into the folder above.

## Use

| You do | What happens |
|---|---|
| **Ctrl+S** with text in the prompt | The text is stashed and the prompt is cleared |
| **Ctrl+S** on an empty prompt, one draft | The draft comes back |
| **Ctrl+S** on an empty prompt, several drafts | The list opens |
| Click **N stashed** next to the model picker | Same as the two rows above |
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

OpenCode Desktop **2.7.0** or newer. It was tested on 2.7.0 on Linux; The app itself has not been tested on macOS or Windows.

## Update

Run the install command again.

## Uninstall

macOS and Linux:

```sh
curl -fsSL https://get.eshayat.com/opencode-stash/scripts/uninstall.sh | sh
```

Windows PowerShell:

```powershell
irm https://get.eshayat.com/opencode-stash/scripts/uninstall.ps1 | iex
```

## License

[MIT](LICENSE)
