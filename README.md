<div align="center">
  <img src="src/gui/icons/icon.png" alt="vibe-reader logo" width="128" />
  <h1>vibe-reader</h1>
  <p>A desktop book reader for Linux, with an atmosphere for every book.</p>

  <p>
    <img src="https://img.shields.io/badge/rust-1.90%2B-orange.svg" alt="Rust 1.90+" />
    <img src="https://img.shields.io/badge/platform-Linux-lightgrey.svg" alt="Platform: Linux" />
    <a href="https://github.com/exec-cmd/vibe-reader/releases"><img src="https://img.shields.io/github/v/release/exec-cmd/vibe-reader" alt="Release" /></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT" /></a>
  </p>

  <p>
    <strong>English</strong> · <a href="README.RU.md">Русский</a>
    &nbsp;|&nbsp;
    <a href="#install">Install</a> · <a href="#usage">Usage</a> · <a href="#documentation">Docs</a> · <a href="https://github.com/exec-cmd/vibe-reader/releases">Releases</a>
  </p>
</div>

## About

`vibe-reader` renders EPUB, FB2, Markdown, TXT, HTML, and PDF with careful typography and per-book atmospheres: custom palettes, font pairs, ambient rain or snow, soundscapes, and chapter illustrations.

- **One clean window** — bookshelf library and distraction-free reader with 6 bundled Cyrillic fonts, keyboard palette (`Ctrl+Shift+P`), and optional Vim keys.
- **Prose, technical & PDF** — paged spreads for fiction, scroll mode with syntax-highlighted code and KaTeX/MathML for technical books, plus PDF outlines, dark pages, and annotations.
- **Atmospheres & sound** — 7 built-in presets (`study`, `terminal`, `noir`, `soft`, `rain`, `storm`, `mountain`) with toggleable ambient sound (`S`).
- **Agent-ready CLI** — no built-in AI; bundled Skills let Claude Code, Codex, or opencode discuss your current chapter without spoilers, keep notes, and style chapters live.

## Screenshots

<p align="center">
  <img src="docs/img/reading-rain.png" alt="vibe-reader: Crime and Punishment with rain" width="820" />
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
  <img src="docs/img/library.png" alt="Library shelves with book spines" width="820" />
</p>

## Install

### Linux

```sh
curl -fsSL https://raw.githubusercontent.com/exec-cmd/vibe-reader/main/install.sh | sh
```

The interactive installer checks your Linux x86_64 environment and lets you install prebuilt binaries (`vibe-reader` + `vibe-reader-gui`), AppImage, or build from source.

### Other methods

**GitHub Releases:** download `.tar.gz` or `.AppImage` (with `SHA256SUMS`) from [Releases](https://github.com/exec-cmd/vibe-reader/releases).

**Build from source** (requires Rust 1.90+ and WebKitGTK 4.1):

```sh
git clone https://github.com/exec-cmd/vibe-reader.git
cd vibe-reader
cargo install --path src/cli
cargo install --path src/gui
```

## Usage

```sh
vibe-reader add ~/Books/crime-and-punishment.epub --shelf Classics
vibe-reader open                              # open the reader window
vibe-reader open notes.md --lite              # read a single file without the library
vibe-reader atmosphere set --book 3 --preset rain
vibe-reader art add 3 ./map.png --locator ch:2:4800 --as page
vibe-reader skills install                    # install bundled Skills for AI agents
```

You can also launch the GUI directly with `vibe-reader-gui` and drop books onto the window.

### Bundled AI skills

| Skill | Purpose |
| --- | --- |
| `reader-cli` | Safe CLI usage: locators, authorship, undo. |
| `reader-analyze` | Characters, themes, glossary, reading pace. |
| `reader-discuss` | Spoiler-free discussion at your current reading position. |
| `reader-atmosphere` | Presets, chapter styling, and illustrations. |
| `books-helper` | Story recaps, critical context, comprehension checks. |

## Documentation

- **[Getting started](docs/user/getting-started.md)** — first launch, library, and basic navigation
- **[Reading & PDF](docs/user/reading.md)** — typography, highlights, [PDF mode](docs/user/pdf.md), [keyboard](docs/user/keyboard.md), and [translator](docs/user/translator.md)
- **[Atmosphere & sound](docs/user/atmosphere.md)** — presets, custom themes, and [ambient sound](docs/user/sound.md)
- **[AI agents & CLI](docs/user/agents.md)** — Skills, safety rules, and [CLI reference](docs/user/cli.md)
