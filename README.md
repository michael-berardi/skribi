# Skribi

Read Markdown like a book. Edit it in the same window. Keep every file yours. Under 400 KB on Mac.

**No account, no telemetry, no bundled browser.**

[Website](https://paretocybernetics.com/projects/skribi/) · [Guide](docs/guide.md) · [Releases](https://github.com/michael-berardi/skribi/releases) · [Changelog](CHANGELOG.md)

<p align="center">
  <img src="docs/images/screenshot.png" alt="Skribi showing the Meditations of Marcus Aurelius, with a list of notes and chapters on the left" width="900">
</p>

## Why Skribi

- **A book, not a dashboard.** A long file is one continuous page with a chapter list built from its headings.
- **Small on disk.** It draws its window with the web view already in macOS, so there is no browser to download.
- **Your files stay yours.** Notes are plain Markdown, saved exactly as typed, front matter included. Any other editor opens them.
- **No silent overwrites.** If another program changed the file, Skribi refuses the save and keeps your draft open.
- **A narrow reach.** It reads and writes files only inside the `vault` subfolder of the directory where you launch it.

## Install

You need macOS 13 or newer on Apple silicon. Download the disk image from the [latest release](https://github.com/michael-berardi/skribi/releases/latest), open it and drag Skribi to Applications. The app is signed and notarized by Apple.

## First use

Open Skribi to read its sample, passages from the *Meditations* of Marcus Aurelius.

To use your own notes, put them in a folder named `vault` and start Skribi from the folder that holds it:

```sh
mkdir -p ~/Documents/Skribi/vault
cd ~/Documents/Skribi
/Applications/Skribi.app/Contents/MacOS/Skribi
```

The Markdown files in your vault appear in the sidebar.

## What you can do

- Read on warm paper or true black, with six typefaces and adjustable text size.
- Press ⌘K and type part of a file name to find a note.
- Edit the Markdown source while the reading view follows what you type.
- Copy the SHA-256 of a saved file to check it later.

## Compatibility and limitations

Skribi is built for Apple silicon Macs and reads Markdown only, not EPUB or PDF. Raw HTML inside a note is shown as text, never run. The current app has no Windows or Linux build; the [guide](docs/guide.md) lists what changed from the 0.2 line.

## Privacy

- No account and no telemetry. The only network request is a daily-at-most version check, which you can turn off.
- Skribi can read and change files only in your vault folder.
- A new version appears as a link in the window. [Updates](docs/updates.md)
- [PRIVACY.md](PRIVACY.md) has the details.

## Build from source

You need [Clack](https://github.com/michael-berardi/clack) 0.10.11, [Bezel](https://github.com/michael-berardi/bezel) 0.7.12 and Apple's Command Line Tools. Install Bezel with `make install` first.

```sh
git clone https://github.com/michael-berardi/skribi.git
cd skribi
bezel build --release -o Skribi bezel
./Skribi
```

See [Contributing](CONTRIBUTING.md) and [Security](SECURITY.md).

## License

[MIT](LICENSE). The fonts have their own open licenses, stored beside them. Skribi is part of [Pareto Cybernetics](https://paretocybernetics.com/projects/skribi/).
