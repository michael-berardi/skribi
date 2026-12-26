# Skribi

Skribi is a calm Mac app for reading and writing Markdown. Your notes stay plain files in a folder you choose.

[Website](https://paretocybernetics.com/projects/skribi/) · [Download](https://github.com/michael-berardi/skribi/releases/latest) · [Guide](docs/guide.md) · [Changelog](CHANGELOG.md)

<p align="center">
  <img src="docs/images/screenshot.png" alt="Skribi showing the Meditations of Marcus Aurelius, with a list of notes and chapters on the left" width="900">
</p>

Open a long text, read it like a book, and write in the same window. There is no account and nothing from the internet in the window, so nothing pulls you out of the page. The download is under 1 MB.

## Install

You need macOS 13 or newer on Apple silicon. Download the disk image from the [latest release](https://github.com/michael-berardi/skribi/releases/latest), open it and drag Skribi to Applications. The app is signed and checked by Apple.

## First use

Open Skribi to read its sample, passages from the *Meditations* of Marcus Aurelius.

To use your own notes, put them in a folder named `vault` and start Skribi from the folder that holds it:

```sh
mkdir -p ~/Documents/Skribi/vault
cd ~/Documents/Skribi
/Applications/Skribi.app/Contents/MacOS/Skribi
```

Skribi can only read and change files in that `vault` folder.

## What it does

- **Made for long texts.** A whole book is one continuous page with a list of chapters.
- **Easy on the eyes.** Choose from six typefaces, change the text size, and read on warm paper or true black.
- **Finds notes.** Press ⌘K and type part of a file name.
- **Saves carefully.** If another program changed the file while you were writing, Skribi keeps your draft open and does not overwrite the file.
- **Works with other editors.** Notes are saved exactly as you typed them.

Skribi reads Markdown files. It does not open EPUB or PDF.

## Privacy

- No account and no telemetry. The only network request is a check for a new version, at most once a day, which you can turn off.
- Skribi can only read and change files in your `vault` folder.
- When there is a new version, a line in the window links to it. [Updates](docs/updates.md)
- [PRIVACY.md](PRIVACY.md) has the details.

## Build from source

You need [Clack](https://github.com/michael-berardi/clack) 0.10.0, [Bezel](https://github.com/michael-berardi/bezel) 0.7.1 and Apple's Command Line Tools. Install Bezel with `make install`, so that its build files are in place.

```sh
git clone https://github.com/michael-berardi/skribi.git
cd skribi
bezel build --release -o Skribi bezel
./Skribi
```

The [guide](docs/guide.md) covers testing and the older 0.2 version. See also [Contributing](CONTRIBUTING.md) and [Security](SECURITY.md).

## License

[MIT](LICENSE). The fonts have their own open licenses, stored beside them. Skribi is part of [Pareto Cybernetics](https://paretocybernetics.com/projects/skribi/).
