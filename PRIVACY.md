# Privacy

Skribi collects nothing. It has no account, no telemetry, no analytics, no crash reporting, no ads and no sync, and it
makes no network requests at all.

## What it can touch

- **Files:** only the folder named `vault` in the directory Skribi was started from. It lists and reads the Markdown files
  there and writes the ones you save.
- **Clipboard:** only when you copy a checksum, or use copy and paste yourself.

## What is stored

- **Your notes,** as plain Markdown files, exactly as you typed them. A new note is readable only by your own user account.
  Skribi keeps no history and no other copy.
- **The web view's own folder,** which macOS makes for every app with one. Skribi puts nothing in it:
  `~/Library/WebKit/com.paretocybernetics.skribi` and `~/Library/Caches/com.paretocybernetics.skribi`.

To delete everything but your notes, quit Skribi, drag it to the Trash and delete those two folders.

## New versions

The app does not look for them. They are on the [Releases](https://github.com/michael-berardi/skribi/releases) page.

## Version 0.2.0

That was a different app, with an update check, a catalog that used the network and an edit history on disk. Its privacy
page is [here](https://github.com/michael-berardi/skribi/blob/v0.2.0/PRIVACY.md).
