# Privacy

Skribi collects nothing. It has no account, no telemetry, no analytics, no crash reporting, no ads and no sync. Its only
network request is the [check for a new version](#new-versions).

## What it can touch

- **Files:** only the folder named `vault` in the directory Skribi was started from. It lists and reads the Markdown files
  there and writes the ones you save.
- **Clipboard:** only when you copy a checksum, or use copy and paste yourself.

## What is stored

- **Your notes,** as plain Markdown files, exactly as you typed them. A new note is readable only by your own user account.
  Skribi keeps no history and no other copy.
- **The web view's own folder,** which macOS makes for every app with one. Skribi puts nothing in it:
  `~/Library/WebKit/com.paretocybernetics.skribi` and `~/Library/Caches/com.paretocybernetics.skribi`.

To delete everything but your notes, quit Skribi, drag it to the Trash and delete those two folders, and the two
named under [New versions](#new-versions).

## New versions

At most once a day, a moment after its window opens, Skribi asks GitHub for its latest release:

```text
https://api.github.com/repos/michael-berardi/skribi/releases/latest
```

It is one anonymous request with the User-Agent `bezel-update-check` and no version, identifier or machine data; as with
any web request, GitHub sees your IP address. The window's page has no network access. Turn it off with **Check for
Updates Automatically** in the Skribi menu, or with `SKRIBI_NO_UPDATE_CHECK=1`.

Two small files, readable only by your account: `~/Library/Caches/skribi/update.json` (when it last asked, what it
found, what you skipped) and, while the check is off, `~/Library/Application Support/skribi/updates-off`.

## Version 0.2.0

That was a different app, with an update check, a catalog that used the network and an edit history on disk. Its privacy
page is [here](https://github.com/michael-berardi/skribi/blob/v0.2.0/PRIVACY.md).
