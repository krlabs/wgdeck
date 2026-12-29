# Changelog

All notable changes to WGDeck are listed here. The format follows
[Keep a Changelog](https://keepachangelog.com/), and versions follow
[Semantic Versioning](https://semver.org/).

## [0.5.0] - 2026-12-29

First public release.

### Added
- One-click connect and disconnect on top of `wg-quick`, one full tunnel at a time.
- Live status: server, public IP, speed, traffic and handshake health.
- Drag-and-drop import of `.conf` files, folders and `.zip` archives, with automatic
  name shortening and duplicate detection.
- Deleting profiles with the ✕ button or the Delete key, with undo.
- Log panel and log file.
- Kill switch based on nftables, active at boot, with optional local network access.
- System tray, start with the system, and reconnect to the last server.
- Optional system password on launch through polkit.
- Option to use or ignore DNS servers from VPN configs.
- English and Ukrainian interface.
- Application icon, Makefile and Arch Linux packaging.

### Security
- The window marks itself non-dumpable, so other processes of the same user cannot
  write to its pipe to the root helper and bypass the polkit password.
- Only full tunnels and tunnels started by WGDeck are taken down when connecting;
  split tunnels such as work networks or a local `wg0` server are left running.

[0.5.0]: https://github.com/kr-laboratories/wgdeck/releases/tag/v0.5.0
