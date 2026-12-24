# Contributing

Issues and focused pull requests are welcome. Open an issue first for a change in what Skribi does.

## Checks

```sh
bash bezel/tests/bezel_smoke.sh   # builds the app, renders the sample, edits and saves a note in a throwaway vault
```

See [README.md](README.md#build-from-source) for the tools. For a change you can see, add screenshots of the reader and the
editor, light and dark. Checks run locally; this repository has no GitHub Actions.

## Ground rules

- Notes stay ordinary Markdown files, saved exactly as typed, front matter included.
- No account, no telemetry, and no network access beyond Bezel's update notice. The page has none.
- File access stays inside `vault/`. A save never overwrites a file that changed on disk after it was opened.
- Do not commit credentials, personal paths or build output.

By contributing, you agree that your contribution is licensed under this repository's MIT License.
