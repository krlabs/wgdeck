# Security policy

WGDeck runs part of its code as root, so security reports are taken seriously.

## Reporting a vulnerability

Please **do not open a public issue**. Instead, email **info@kr-labs.com.ua** with:

- a description of the issue and its impact;
- steps to reproduce, or a proof of concept;
- the WGDeck version (`pacman -Q wgdeck`) and your distribution.

You can expect a first reply within a few days. Once a fix is released, you will be
credited in the changelog unless you prefer otherwise.

## Scope

Most relevant are issues in `wgdeck-helper` (the part that runs as root), the polkit
policy and rules, the kill switch rule set, and anything that lets an unprivileged
process gain root, read private keys, or bypass the launch password or the kill switch.

## Supported versions

Only the latest release receives security fixes.
