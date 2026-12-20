# Skribi

[![Latest release](https://img.shields.io/github/v/release/michael-berardi/skribi?style=flat-square&label=release)](https://github.com/michael-berardi/skribi/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-green?style=flat-square)](LICENSE)
[![Built with Clack](https://img.shields.io/badge/built%20with-Clack%200.4.0-111111?style=flat-square)](https://github.com/michael-berardi/clack)
[![Built with Bezel](https://img.shields.io/badge/built%20with-Bezel%200.4.0-111111?style=flat-square)](https://github.com/michael-berardi/bezel)
[![Platform](https://img.shields.io/badge/platform-macOS%2013%2B-555?style=flat-square)](#install)

**Calm desktop reader and editor for long works and Markdown notes.**

[Install](#install) · [First use](#first-use) · [Reading and editing](#reading-and-editing) · [Privacy](#privacy) · [Build from source](#build-from-source) · [Why Clack and Bezel](#why-clack-and-bezel)

Skribi is a small desktop reader and editor for a folder of Markdown files.
Read long works in a continuous view with a contents list, and keep your notes
as plain files that any other editor can open.

Skribi is free and open-source software by [Pareto Cybernetics](https://paretocybernetics.com/projects/skribi/).

## Install

**macOS 13 or later, Apple silicon:** download `Skribi-<version>-macos-arm64.dmg`
from the [latest release](https://github.com/michael-berardi/skribi/releases/latest),
open it, and copy Skribi to Applications.

The release also carries `SHA256SUMS`; check the download with
`shasum -a 256 -c SHA256SUMS`. The app is Developer ID signed but not
notarized, so macOS asks you to approve the first launch under
**System Settings › Privacy & Security**.

## First use

Skribi opens the folder named `vault` inside the directory it is started from,
and that is the only folder it can read or write. Start it from a terminal in
the directory that holds your vault:

```sh
mkdir -p ~/Documents/Skribi/vault        # put your Markdown files here
cd ~/Documents/Skribi
/Applications/Skribi.app/Contents/MacOS/Skribi
```

Opened from Finder or the Dock there is no `vault` folder to find, so Skribi
shows its built-in sample, Marcus Aurelius's *Meditations*.

1. Pick a file in the sidebar, or press ⌘K to search the vault.
2. Use **Read / Edit** to switch between the reader and the Markdown source.
3. Press ⌘S to save, or ⌘N for a new note.

For a longer text to try, copy `examples/meditations/content/meditations.md`
from this repository into your vault.

If Skribi earns a spot in your daily reading or writing setup, starring the repo helps other local-first readers find it. Rough edges → [open an issue](https://github.com/michael-berardi/skribi/issues).

## Reading and editing

- **Reader.** One continuous page per file, with a contents list built from
  its headings. Choose from six typefaces and a text size, on warm paper or
  true black.
- **Vault.** The sidebar lists the Markdown files in `vault/`, filters them as
  you type, and can open a subfolder by name.
- **Editor.** Plain Markdown source. The reading view follows what you type.
- **Saving.** Skribi writes the file, reads it back and shows its SHA-256,
  which you can copy. If the file changed on disk after you opened it, the
  save is refused and your draft stays open so nothing is overwritten.
- **Plain files.** A note is saved exactly as typed, front matter included.
  Markdown is rendered as text: raw HTML inside a note is shown, never run.

Skribi reads Markdown; it does not render EPUB or PDF.

Skribi 0.3 is a ground-up rebuild. The 0.2 line's Obsidian and Notion imports,
`.skribi` library packages, Mouseia catalog, Retex history, in-app updater and
Windows and Linux builds are not part of it;
[v0.2.0](https://github.com/michael-berardi/skribi/releases/tag/v0.2.0) remains
available.

## Privacy

No telemetry, analytics, account, upload or sync, and no network requests at
all. Skribi's file access is limited to the `vault` folder it was started
beside. It uses the clipboard only when you copy a checksum. New versions come
from the [Releases](https://github.com/michael-berardi/skribi/releases) page;
the app does not check for them. Details: [PRIVACY.md](PRIVACY.md) ·
[SECURITY.md](SECURITY.md).

## Build from source

Needs [Clack 0.4.0](https://github.com/michael-berardi/clack),
[Bezel 0.4.0](https://github.com/michael-berardi/bezel) and the Xcode Command
Line Tools. Installing Bezel with `make install` puts its SDK in place;
otherwise set `BEZEL_HOME` to a Bezel checkout.

```sh
git clone https://github.com/michael-berardi/skribi.git
cd skribi
bezel build --release -o Skribi bezel
mkdir -p vault && cp examples/meditations/content/meditations.md vault/
./Skribi
```

The whole app is `bezel/bezel.toml` (window and capabilities) and
`bezel/web/index.html` (the interface).

## Development

```sh
bash bezel/tests/bezel_smoke.sh
```

The smoke test builds the app, renders the built-in sample headlessly, takes a
screenshot, then edits and saves a note in a disposable vault and checks the
file, its SHA-256 and the stale-write refusal.

To inspect the app against your real vault without any risk to it, use Bezel's
built-in mirror. It runs a hidden copy that can list and read files but is
denied every side effect, including writes and the clipboard:

```sh
bezel mirror bezel --json --screenshot /tmp/skribi.png
./Skribi --mirror --json --eval 'return document.title'
```

See [CONTRIBUTING.md](CONTRIBUTING.md).

## Why Clack and Bezel

A reader should open instantly and stay out of the way.
[Bezel](https://github.com/michael-berardi/bezel) builds desktop apps on the
system WebView with [Clack](https://github.com/michael-berardi/clack), a small
systems language that compiles straight to a native binary. Measured with
Clack 0.4.0 and Bezel 0.4.0 on an Apple silicon Mac (single runs, so treat
them as indicative):

- **One small executable.** The release build is 316 KiB with the interface
  embedded, and the download is a 326 KiB disk image. There is no bundled
  browser engine.
- **Fast builds.** `bezel build --release` takes about 1.1 s, and the build
  leaves no `target/` directory in the checkout.
- **Capabilities are declared, not assumed.** `bezel.toml` lists what the
  page may ask for (files under `vault/`, the clipboard, dialogs, SHA-256)
  and everything else is refused.
- **A safe twin for testing.** `bezel mirror` and `--mirror` let you, or an
  agent, render and screenshot the real app while it cannot write a file.

## License

[MIT](LICENSE). The font files in `assets/fonts/` keep their own SIL Open Font
License, stored beside each font.

---

**Works well with** [Retex](https://github.com/michael-berardi/retex) (Markdown vault CLI & MCP) · [Concept](https://github.com/michael-berardi/concept) (Markdown team workspace) · [Champollion](https://github.com/michael-berardi/champollion) (source-first translation) · [All projects →](https://github.com/michael-berardi)

Part of [Pareto Cybernetics](https://paretocybernetics.com/projects/skribi/): free, private, open-source software.
