<div align="center">

<img src="data/wgdeck.svg" width="112" alt="WGDeck icon">

# WGDeck

**A simple, lightweight desktop client for WireGuard on Linux.**

All your tunnels in one window: connect in one click, see what is happening,
and stay protected with a built-in kill switch.

![Made in Ukraine](https://img.shields.io/badge/made_in-ukraine-ffd700.svg?labelColor=0057b7)
[![AUR version](https://img.shields.io/aur/version/wgdeck?logo=archlinux&label=AUR)](https://aur.archlinux.org/packages/wgdeck)
[![License: MIT](https://img.shields.io/badge/license-MIT-2fa866)](LICENSE)
![Python](https://img.shields.io/badge/python-3-3776ab?logo=python&logoColor=white)
![GTK](https://img.shields.io/badge/GTK-3-4a86cf?logo=gtk&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Arch%20Linux-1793d1?logo=archlinux&logoColor=white)

<img src="screenshots/hero.png" alt="WGDeck in light and dark themes" width="860">

</div>

---

## Why WGDeck

WireGuard itself is wonderfully simple, but managing many tunnels from the terminal is
not always convenient. WGDeck was made to be the everyday tool for that job: something you
open, click once, and forget about.

- **Built on `wg-quick`.** WGDeck uses the standard WireGuard tools and works on any
  setup, with or without NetworkManager. If a tunnel works with `wg-quick up`, it works
  in WGDeck.
- **Light.** About 90 MB while the window is open, and nothing at all once you close it.
  The tunnel lives in the kernel and keeps running.
- **Careful with security.** The window runs as your user. Everything that needs root goes
  through a small, separate helper that never hands private keys back to the window and
  refuses to run commands from imported configs.

## Features

| | |
|---|---|
| 🔌 **One-click switching** | Connecting to a server first takes down any other full tunnel, so two tunnels never fight over your traffic. Split tunnels (work networks, your own `wg0`) are left alone. |
| 📊 **Live status** | Server, public IP, download and upload speed, total traffic and handshake health, refreshed every two seconds. |
| 🛡️ **Kill switch** | An nftables rule set that blocks all traffic outside the tunnel. It stays on after you close WGDeck and is active right after boot, before you even log in. |
| 📥 **Drag-and-drop import** | Drop `.conf` files, a folder or a `.zip` from your VPN provider onto the window. Long names are shortened to fit the 15-character interface limit, duplicates are skipped. |
| ⌫ **Quick removal** | Delete profiles with the ✕ button or the <kbd>Delete</kbd> key, several at once, with an eight-second undo instead of a confirmation dialog. |
| 📜 **Log** | Full `wg-quick` output and clear errors in the window, plus a copy in `~/.local/state/wgdeck/wgdeck.log`. |
| 🧷 **System tray** | Optionally hide to the tray instead of closing, with quick disconnect from the tray menu. |
| 🚀 **Start with the system** | Launch at login, hidden in the tray, and reconnect to the last server automatically. |
| 🔒 **Password on launch** | Optionally require your system password (via polkit) every time WGDeck starts. |
| 🌐 **DNS your way** | Use the DNS servers from your VPN configs, or ignore them if `dnscrypt-proxy` or another local resolver handles DNS. |
| 🗣️ **English and Ukrainian** | Switch the interface language from the menu. |

## Screenshots

<table>
  <tr>
    <td align="center"><img src="screenshots/connected-light.png" width="380" alt="Connected"><br><sub>Connected, with live speed and public IP</sub></td>
    <td align="center"><img src="screenshots/killswitch-light.png" width="380" alt="Kill switch"><br><sub>Kill switch on, VPN off: the internet is blocked</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/settings-light.png" width="380" alt="Settings"><br><sub>Settings</sub></td>
    <td align="center"><img src="screenshots/undo-light.png" width="380" alt="Undo after deleting"><br><sub>Deleting profiles, with undo</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/connected-uk.png" width="380" alt="Ukrainian interface"><br><sub>Ukrainian interface</sub></td>
    <td align="center"><img src="screenshots/about-light.png" width="380" alt="About"><br><sub>About</sub></td>
  </tr>
</table>

## Installation

> **Requirements:** Linux with systemd and polkit, Python 3, GTK 3, `wireguard-tools`,
> `nftables`. WGDeck is developed and tested on Arch Linux.

### Arch Linux (AUR) — recommended

```bash
yay -S wgdeck        # or: paru -S wgdeck
```

The PKGBUILD verifies the signature of the release tag. AUR helpers offer to import the
signing key automatically; see [Verifying releases](#verifying-releases).

### Arch Linux, from this repository

The same PKGBUILD is included here. Import the signing key first:

```bash
curl -s https://github.com/krlabs.gpg | gpg --import
git clone https://github.com/krlabs/wgdeck.git
cd wgdeck/packaging/arch
makepkg -si
```

### Other distributions

Install the dependencies with your package manager (Python 3 with PyGObject, GTK 3,
wireguard-tools, nftables, polkit), then:

```bash
git clone https://github.com/krlabs/wgdeck.git
cd wgdeck
sudo make install
```

### Optional packages

| Package | What for |
|---|---|
| `libayatana-appindicator` | Tray icon on KDE Plasma and GNOME (with the AppIndicator extension). XFCE and most other panels work without it. |
| `openresolv` | Applying the `DNS =` line from your VPN configs. |
| `systemd-resolvconf` | The same, if you use `systemd-resolved`. |

## Getting started

1. Open **WGDeck** from your application menu.
2. Drag your `.conf` files, a folder or a `.zip` onto the window, or press <kbd>+</kbd>.
3. Double-click a server, or press **Connect**.

That's it. Profiles live in `/etc/wireguard`, the same place `wg-quick` uses, so any
tunnels you already have there show up in the list right away.

### Keyboard shortcuts

| Shortcut | Action |
|---|---|
| <kbd>Ctrl</kbd>+<kbd>F</kbd> | Search servers |
| <kbd>Enter</kbd> in search | Connect, if only one server matches |
| <kbd>Delete</kbd> | Delete the selected profiles |
| <kbd>Ctrl</kbd>+<kbd>Z</kbd> | Undo the last deletion |
| <kbd>Ctrl</kbd>+<kbd>O</kbd> | Add configs |
| <kbd>Ctrl</kbd>+<kbd>,</kbd> | Settings |
| <kbd>Ctrl</kbd>+<kbd>Q</kbd> | Quit, even when hiding to the tray |

## Kill switch

When the kill switch is on, WGDeck installs an `inet wgdeck` table in nftables that drops
every outgoing packet except:

- traffic through your WireGuard interfaces;
- encrypted WireGuard packets to the servers in your profiles;
- DHCP, so you keep your local address;
- your local network (optional, on by default), for printers, the router and NAS.

The rules are written to `/etc/wgdeck/killswitch.nft` and loaded at boot by
`wgdeck-killswitch.service`, before the network comes up. They stay in place when you
close WGDeck. Turning the kill switch off, or uninstalling the package, removes them.

**Check it yourself:** turn the kill switch on, disconnect, and run

```bash
curl -m 5 https://1.1.1.1/cdn-cgi/trace
```

It should fail right away instead of printing your real IP address.

> **Limits:** the kill switch filters traffic from this computer only. Virtual machines
> and containers that route through it are not covered. Restarting `nftables.service`
> (which usually flushes the whole rule set) removes it until WGDeck is opened again.

## Using a local DNS resolver

If `dnscrypt-proxy`, Unbound or another resolver on `127.0.0.1` handles your DNS, turn
off **Settings → Use DNS from VPN configs**. Your resolver's own traffic then goes through
the tunnel.

With the kill switch on, a resolver that starts at boot cannot reach the internet until
the VPN is up. Make sure it can cache its server list on disk so it recovers on its own.
For `dnscrypt-proxy` on Arch, point the source caches to its writable cache directory in
`/etc/dnscrypt-proxy/dnscrypt-proxy.toml`:

```toml
[sources.public-resolvers]
cache_file = '/var/cache/dnscrypt-proxy/public-resolvers.md'

[sources.relays]
cache_file = '/var/cache/dnscrypt-proxy/relays.md'
```

## Security model

```mermaid
flowchart LR
    UI["wgdeck<br/>GTK window<br/>runs as you"] -- "JSON over a pipe" --> H["wgdeck-helper<br/>runs as root"]
    PK["pkexec + polkit"] -. "authorizes once per launch" .-> H
    H --> WQ["wg-quick"]
    H --> NFT["nftables<br/>kill switch"]
    H --> ETC["/etc/wireguard<br/>root only, 0700"]
```

- **Privilege separation.** The window never runs as root. It starts `wgdeck-helper`
  once through `pkexec`, then talks to it over a private pipe. The helper is the only
  part that touches `/etc/wireguard`, `wg-quick` and nftables.
- **Keys stay put.** The helper returns server names, endpoints and status only.
  Profiles are stored with mode `0600` in a `0700` directory; runtime copies live in
  `/run/wgdeck` (tmpfs).
- **No commands from configs.** On import, only known WireGuard fields are accepted.
  `PostUp`, `PreDown` and similar lines are dropped, because `wg-quick` would run them
  as root. Names are validated against a strict pattern, so imports cannot escape
  `/etc/wireguard`.
- **No shell.** Every command runs as an argument list, with a fixed `PATH`, in Python's
  isolated mode (`python3 -I`).
- **Password on launch** switches polkit to ask for your admin password (the one you use
  for `sudo`) each time WGDeck starts. The window also marks itself non-dumpable, so other
  programs running as you cannot open its pipe to the helper and bypass the prompt.

**What it does not protect against:** with the password option off, any program running
as your user can control the VPN through WGDeck, for example import a config and connect
to it. This is the same trust model as NetworkManager. Turn the password on if that
matters to you. Anyone who already has root, or your `sudo` password, can of course
manage WireGuard directly.

Found a security issue? Please follow [SECURITY.md](SECURITY.md) instead of opening a
public issue.

## Verifying releases

Release tags are signed with the maintainer's OpenPGP key, kept on a hardware token:

```
Vitaly Krasheninin <vitaly@krasheninin.tech>
FA7B 7EC5 0167 FD38 7F34  B88D 4598 0CC4 152F D9A5
```

The PKGBUILD checks this signature automatically. To verify a tag by hand:

```bash
curl -s https://github.com/krlabs.gpg | gpg --import
git clone https://github.com/krlabs/wgdeck.git && cd wgdeck
git tag -v v0.5.0
```

## Files

| Path | Contents |
|---|---|
| `/etc/wireguard/*.conf` | Your profiles (root only) |
| `/etc/wgdeck/settings.json` | Kill switch, local network and DNS settings |
| `/etc/wgdeck/killswitch.nft` | Kill switch rules, when enabled |
| `/run/wgdeck/` | Runtime copies of active profiles |
| `~/.config/wgdeck/settings.json` | Tray, language, reconnect and last server |
| `~/.config/autostart/wgdeck.desktop` | Present when "Start with the system" is on |
| `~/.local/state/wgdeck/wgdeck.log` | Log |

## Troubleshooting

<details>
<summary><b>"Password required" or the helper does not start</b></summary>

WGDeck needs a polkit authentication agent to ask for your password. KDE, GNOME, XFCE and
most desktops start one automatically. On a bare window manager, start one yourself, for
example `lxqt-policykit-agent` or `polkit-gnome`.
</details>

<details>
<summary><b>"resolvconf: command not found"</b></summary>

Your profile has a `DNS =` line and **Use DNS from VPN configs** is on. Install
`openresolv` (or `systemd-resolvconf` with `systemd-resolved`), or turn the option off.
</details>

<details>
<summary><b>The tray icon does not appear</b></summary>

On KDE Plasma and GNOME install `libayatana-appindicator`. GNOME also needs the
AppIndicator extension. If the icon still does not show up, turn off **Hide to tray** so
the close button quits WGDeck instead of hiding it.
</details>

<details>
<summary><b>The window is blank or crashes on start</b></summary>

Run `wgdeck` from a terminal and check the output, then the log in
`~/.local/state/wgdeck/wgdeck.log`. Please include both when opening an issue.
</details>

## Uninstall

```bash
sudo pacman -Rns wgdeck      # or: sudo make uninstall
```

The kill switch is turned off automatically. Your profiles stay in `/etc/wireguard`.

## Contributing

Bug reports and pull requests are welcome. New translations are especially appreciated:
all interface strings are in the `EN` dictionaries at the top of `src/wgdeck` and
`src/wgdeck-helper`.

## License

[MIT](LICENSE) © 2026 [KR. LABORATORIES](https://kr-labs.com.ua) · info@kr-labs.com.ua

<sub>"WireGuard" and the "WireGuard" logo are registered trademarks of Jason A. Donenfeld.
WGDeck is an independent project and is not affiliated with or endorsed by the WireGuard
project.</sub>
