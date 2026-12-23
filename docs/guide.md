# Skribi guide

The details behind the [README](../README.md). New versions are covered in [Updates](updates.md).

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

See [CONTRIBUTING.md](../CONTRIBUTING.md).
