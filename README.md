<div align="center">

<h1>vibe-reader</h1>
<img src="src/gui/icons/icon.png" alt="vibe-reader logo" width="96" />

<p>A desktop book reader for Linux, with an atmosphere for every book.</p>

<p>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT" /></a>
  <img src="https://img.shields.io/badge/rust-1.90%2B-orange.svg" alt="Rust 1.90+" />
  <img src="https://img.shields.io/badge/platform-Linux-lightgrey.svg" alt="Platform: Linux" />
</p>

<p>
  <strong>English</strong> · <a href="README.RU.md">Русский</a>
  &nbsp;|&nbsp;
  <a href="#install">Install</a> · <a href="#usage">Usage</a> · <a href="docs/user/getting-started.md">Docs</a> · <a href="https://github.com/exec-cmd/vibe-reader/releases">Releases</a>
</p>

</div>

## About

vibe-reader shows EPUB, FB2, Markdown, TXT, HTML and PDF with careful typography. Each book can have its own atmosphere: a palette, a pair of fonts, a background, quiet rain or snow, chapter drawings and illustrations.

There is no AI inside the app. The `vibe-reader` command-line tool and the bundled Skills let the agent you already use (Claude Code, Codex, opencode and others) read your library, discuss the chapter you are on without spoilers, keep notes and set the atmosphere. The reader window shows what the agent does as it happens.

## Screenshots

<p align="center">
  <img src="docs/img/reading-rain.png" alt="vibe-reader: Crime and Punishment with rain" width="880" />
  <br />
  <sub><b>rain</b>: Crime and Punishment</sub>
</p>

<table>
<tr>
<td width="50%"><img src="docs/img/reading-noir.png" alt="Noir preset" /></td>
<td width="50%"><img src="docs/img/reading-storm.png" alt="Storm preset" /></td>
</tr>
<tr>
<td align="center"><sub><b>noir</b>: The Count of Monte Cristo</sub></td>
<td align="center"><sub><b>storm</b>: Frankenstein</sub></td>
</tr>
</table>

<p align="center">
  <img src="docs/img/library.png" alt="The library: shelves with book spines" width="880" />
  <br />
  <sub>The library: shelves with book spines</sub>
</p>

## Install

### Linux

```sh
curl -fsSL https://raw.githubusercontent.com/exec-cmd/vibe-reader/main/install.sh | sh
```

The interactive installer checks your Linux x86_64 environment and lets you choose between:

1. **Prebuilt binaries** (`vibe-reader` + `vibe-reader-gui` from the latest GitHub Release `.tar.gz` into `~/.local/bin`, default)
2. **AppImage** (`vibe-reader.AppImage` into `~/.local/bin/vibe-reader.AppImage`)
3. **Build from source** (`git clone` + `cargo install`)

### Other methods

**GitHub Releases:** download the `.tar.gz` archive or `.AppImage` (with `SHA256SUMS`) from [GitHub Releases](https://github.com/exec-cmd/vibe-reader/releases).

**Build from source** (requires Rust 1.90 or newer and, for the window, WebKitGTK 4.1 — see [building](docs/dev/building.md)):

```bash
git clone https://github.com/exec-cmd/vibe-reader.git
cd vibe-reader
cargo install --path src/cli
cargo install --path src/gui
```

## Usage

```bash
vibe-reader add ~/Books/crime-and-punishment.epub --shelf Classics
vibe-reader open
```

Drop more files onto the window or press **Add books**. You can also launch the window directly with `vibe-reader-gui`.

### Reading

- One window holds the library and the book. Recent books stand as spines,
  the library groups by your shelves or by author, and the reading page has
  only a thin progress line.
- Prose opens in pages (a spread on wide windows), technical books and Markdown
  in a scroll. Code is highlighted and copyable, TeX and MathML formulas are
  typeset, wide tables scroll, images zoom.
- PDF gets spread, one-page and scroll layouts, zoom, the file's own outline,
  page thumbnails, search, highlights and notes on selected text, and dark pages
  in dark mode.
- Highlights, notes and bookmarks export to Markdown or JSON. Notes by an agent
  are marked differently from yours.
- Six bundled fonts with Cyrillic; you set size, line length and spacing,
  justification and hyphenation, light or dark.
- The translator handles a passage or the whole page with your own DeepL,
  Google Cloud or OpenRouter key.
- Everything works from the keyboard: the `Ctrl+Shift+P` palette, single-key
  commands, optional Vim keys.
- `vibe-reader open notes.md --lite` opens one file without the library;
  Markdown reloads when you save it.

More: [getting started](docs/user/getting-started.md),
[library](docs/user/library.md), [reading](docs/user/reading.md),
[PDF](docs/user/pdf.md), [keyboard](docs/user/keyboard.md),
[translator](docs/user/translator.md).

### Atmosphere and sound

```bash
vibe-reader atmosphere set --book 3 --preset rain
vibe-reader atmosphere set --book 3 --chapter 7 --preset storm
vibe-reader art add 3 ./map.png --locator ch:2:4800 --as page
```

Seven presets come built in: study, terminal, noir, soft, rain, storm and
mountain. Profiles are declarative TOML or JSON with a checked schema: only
bundled fonts, and no profile can make the text hard to read. Everything else in
the interface can be restyled live with `~/.config/vibe-reader/ui/user.css`.
See [atmosphere](docs/user/atmosphere.md).

Each preset has an ambient sound: rain, storm, fire, wind or hum. The sound is
generated in the window, is off by default, and turns on with `S`. See
[sound](docs/user/sound.md).

### AI agents

```bash
vibe-reader skills install            # Claude Code; --dir for other agents
```

Then ask your agent about your book. The Skills teach it to:

| Skill | Purpose |
|---|---|
| `reader-cli` | Use the CLI safely: locators, output, authorship, undo. |
| `reader-analyze` | Analyze a book or your reading: characters, themes, glossary, pace. |
| `reader-discuss` | Talk about the place you are reading, without spoilers. |
| `reader-atmosphere` | Pick presets, style chapters and scenes, add illustrations. |
| `books-helper` | For fiction: retell the story so far, gather critics' views, check your understanding. |

The ✦ button in the reader sends the agent your place, a passage or a message.

Agents read only up to your position unless you ask otherwise, sign everything
they write, can undo it, cannot remove books, and see your reading habits only
if you allow it. Book text is passed to them as untrusted data. See
[agents](docs/user/agents.md) and the [CLI reference](docs/user/cli.md).

### Configuration

Settings live in `~/.config/vibe-reader/config.toml` and the library in one
SQLite file in `~/.local/share/vibe-reader/`. Nothing leaves your computer.
See [configuration](docs/user/configuration.md).
