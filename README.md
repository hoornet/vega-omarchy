# Vega for Omarchy

![Click the pen in the Omarchy bar to write a Nostr note in Vega](preview.png)

A pen in your Omarchy bar for [Vega](https://veganostr.com), the Nostr desktop client.
Vega is free and open source: notes, long-form articles, Lightning zaps and podcasts, with
your key kept in the system keychain.

- **Click** to open Vega's compose box and write a note. If Vega is not running, it starts.
- **Right-click** to bring Vega forward, on whatever workspace it is on.

Vega holds your key; this plugin never sees it. All it does is run `vega`: no network
requests, nothing written to your config.

## Requirements

Vega 0.17.0 or later. Earlier versions start a second copy of Vega instead of handing the
request to the one that is running. Get Vega from [veganostr.com](https://veganostr.com) or
the AUR:

```bash
yay -S vega-nostr
```

## Install

```bash
omarchy plugin add https://github.com/hoornet/vega-omarchy.git --enable
```

The pen goes to the right of the bar. To put it somewhere else:

```bash
omarchy bar move com.veganostr.vega --section center
```

Tip: turn on **Start Vega when I log in** in Vega's Settings → Notifications. Vega then waits
in the tray from the moment you log in, so the pen opens the compose box at once, and your
notifications arrive even before you have opened Vega.

## A key and a menu entry

To write a note with a key, add this to `~/.config/hypr/bindings.lua`:

```lua
o.bind("SUPER + ALT + V", "Write a note in Vega", { launch = "vega --compose" })
```

To have it in the Omarchy menu, add this to `~/.config/omarchy/extensions/omarchy-menu.jsonc`:

```jsonc
"vega": {"icon":"󰏫","label":"Write a note in Vega","action":"uwsm-app -- vega --compose","when":"command -v vega"},
```

## Remove

```bash
omarchy plugin remove com.veganostr.vega
```

Remove the key binding and the menu entry too if you added them.

## Languages

English and Slovenian. A translation is one file, `i18n/<language>.json`, with the same keys as
`i18n/en.json`; the plugin follows the language set in Omarchy's Setup → Language.

## License

MIT
