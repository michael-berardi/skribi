# Changelog

## 0.4.11

- Rebuilt on Clack 0.12.0 and Bezel 0.7.14. The app works as before.

## 0.4.10

- Rebuilt on Clack 0.10.12 and Bezel 0.7.13. The app works as before.

## 0.4.9

- Rebuilt on Clack 0.10.12 and Bezel 0.7.12. The app works as before.

## 0.4.8

- Rebuilt on Clack 0.10.11 and Bezel 0.7.12. The app works as before.

## 0.4.7

- Rebuilt on Clack 0.10.11 and Bezel 0.7.9. The app works as before.
- Opens on macOS 13 and newer again. The 0.4.6 program was marked for macOS 27 only.

## 0.4.6

- Rebuilt on Clack 0.10.9 and Bezel 0.7.7. The app works as before.

## 0.4.5

- Rebuilt on Clack 0.10.7 and Bezel 0.7.4. The app works as before.

## 0.4.4

- Rebuilt on Clack 0.10.2 and Bezel 0.7.3. The app works as before.

## 0.4.3

- Rebuilt on Clack 0.10.0 and Bezel 0.7.1. The app works as before.

## 0.4.2

- Rebuilt on Clack 0.9.0 and Bezel 0.7.0. The app works as before.

## 0.4.1

- Rebuilt on Clack 0.8.0 and Bezel 0.6.2. The app works as before.

## 0.4.0

- Tells you when there is a new version: a line in the window links to the release. It asks GitHub at most once a day; turn it off in the app menu. Rebuilt on Bezel 0.5.0.

## 0.3.7

- Rebuilt on Clack 0.6.2 and Bezel 0.4.9. Decimal numbers are rounded after each step again, as before Clack 0.6.

## 0.3.6

- Rebuilt on Clack 0.6.0 and Bezel 0.4.8. The window opens at once.

## 0.3.5

- Rebuilt on Clack 0.5.3 and Bezel 0.4.6. The app works as before.

## 0.3.4

- The app and its disk image are notarized by Apple, so macOS opens them without a trip to System Settings.
- Rebuilt on Clack 0.5.2. The program no longer contains the folder of the
  machine it was built on.

## 0.2.0

- Skribi tells you when a newer release is out: a banner with the release notes, **Install Update**, **Remind Me Later**, **Skip This Version**, and an opt-in checkbox for automatic installs.
- New Settings window (More → Settings…, or Cmd/Ctrl+,). Under Updates: automatic checks (on), automatic installs (off), Check Now, and the version.
- The check is one anonymous request a day to GitHub's public release record. It stays off in CI, under coding agents, and with `SKRIBI_NO_UPDATE_CHECK=1`.
- Updates are checked against `SHA256SUMS` before anything is replaced. On macOS the new app must also carry the same Developer ID Team ID and pass Gatekeeper. Skribi reopens only after the open note is saved, and keeps one `.previous` copy until the new version starts.
- The Mouseia catalog no longer loads when a library opens. Choose **Browse Mouseia catalog** to fetch it; adding a work still requires a click.
- Files Skribi writes (Retex history and notes, imports, exported packages, Mouseia text, and app settings) use owner-only permissions on Unix; the app-data folder is tightened on startup and save.
- PRIVACY.md now lists what reaches the network (the update check and the opt-in catalog), what is stored locally, and how to delete it.

## 0.1.6

- Leaving the editor saves your changes, so Read always shows what you wrote.
- A save that fails now says why in the editor bar and keeps the note open, instead of switching to another note.
- Opening or importing another folder saves the open note first. Reload from disk is labelled "Discard edits and reload" when there are unsaved edits.
- One unreadable subfolder no longer stops a library from opening; skipped files are named.
- A note whose text starts with its own title shows the title once.
- Search fields have a visible outline. Empty libraries, empty vaults and searches with no matches say so.
- Messages in the top bar show their text instead of "Saved" or "Issue".
- Shortcuts: Cmd+O open a folder, Cmd+F search, Cmd+N new note, Cmd+E switch between Read and Edit.
- Long titles in the reader bar are shortened instead of wrapping.

## 0.1.5

- Security: updated the archive, Markdown and TLS libraries. No behaviour change.

## 0.1.4

- Fix a crash when importing Notion files with long non-ASCII names.
- Clarify import exclusions, storage behavior, and installation instructions.
- macOS universal, Windows x86_64, and Linux x86_64 (glibc 2.35+) downloads are available.

To upgrade, replace the installed application with the new download.
