<div align="center">
  <img src="src/gui/icons/icon.png" alt="Логотип vibe-reader" width="128" />
  <h1>vibe-reader</h1>
  <p>Десктопная читалка для Linux, у каждой книги которой своя атмосфера.</p>

  <p>
    <img src="https://img.shields.io/badge/rust-1.90%2B-orange.svg" alt="Rust 1.90+" />
    <img src="https://img.shields.io/badge/platform-Linux-lightgrey.svg" alt="Platform: Linux" />
    <a href="https://github.com/exec-cmd/vibe-reader/releases"><img src="https://img.shields.io/github/v/release/exec-cmd/vibe-reader" alt="Release" /></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT" /></a>
  </p>

  <p>
    <a href="README.md">English</a> · <strong>Русский</strong>
    &nbsp;|&nbsp;
    <a href="#установка">Установка</a> · <a href="#использование">Использование</a> · <a href="#документация">Документация</a> · <a href="https://github.com/exec-cmd/vibe-reader/releases">Релизы</a>
  </p>
</div>

## О программе

`vibe-reader` открывает EPUB, FB2, Markdown, TXT, HTML и PDF с аккуратной типографикой и индивидуальной атмосферой для каждой книги: палитры, шрифты, дождь или снег, фоновый звук и иллюстрации к главам.

- **Одно чистое окно** — книжные полки и минималистичное чтение с 6 встроенными кириллическими шрифтами, палитрой команд (`Ctrl+Shift+P`) и опциональными Vim-клавишами.
- **Проза, техлит и PDF** — развороты для художественных книг, прокрутка с подсветкой кода и KaTeX/MathML для техлита, а также PDF с оглавлением, тёмными страницами и заметками.
- **Атмосфера и звук** — 7 встроенных пресетов (`study`, `terminal`, `noir`, `soft`, `rain`, `storm`, `mountain`) с фоновым звуком (клавиша `S`).
- **CLI для AI-агентов** — без встроенного ИИ; поставляемые Skills позволяют Claude Code, Codex или opencode обсуждать главу без спойлеров, вести заметки и оформлять сцены в реальном времени.

## Скриншоты

<p align="center">
  <img src="docs/img/reading-rain.png" alt="vibe-reader: «Преступление и наказание» с дождём" width="820" />
</p>

<table>
  <tr>
    <td width="50%"><img src="docs/img/reading-noir.png" alt="Пресет noir" /></td>
    <td width="50%"><img src="docs/img/reading-storm.png" alt="Пресет storm" /></td>
  </tr>
  <tr>
    <td align="center"><sub><b>noir</b>: «Граф Монте-Кристо»</sub></td>
    <td align="center"><sub><b>storm</b>: «Франкенштейн»</sub></td>
  </tr>
</table>

<p align="center">
  <img src="docs/img/library.png" alt="Библиотека: полки с корешками книг" width="820" />
</p>

## Установка

### Linux

```sh
curl -fsSL https://raw.githubusercontent.com/exec-cmd/vibe-reader/main/install.sh | sh
```

Интерактивный установщик проверяет окружение Linux x86_64 и предлагает установить готовые бинарники (`vibe-reader` + `vibe-reader-gui`), AppImage или собрать из исходников.

### Другие способы

**GitHub Releases:** скачайте `.tar.gz` или `.AppImage` (вместе с `SHA256SUMS`) со страницы [релизов](https://github.com/exec-cmd/vibe-reader/releases).

**Сборка из исходников** (нужны Rust 1.90+ и WebKitGTK 4.1):

```sh
git clone https://github.com/exec-cmd/vibe-reader.git
cd vibe-reader
cargo install --path src/cli
cargo install --path src/gui
```

## Использование

```sh
vibe-reader add ~/Books/crime-and-punishment.epub --shelf Классика
vibe-reader open                              # открыть окно читалки
vibe-reader open notes.md --lite              # открыть один файл без библиотеки
vibe-reader atmosphere set --book 3 --preset rain
vibe-reader art add 3 ./map.png --locator ch:2:4800 --as page
vibe-reader skills install                    # установить Skills для AI-агентов
```

Окно также можно запустить напрямую командой `vibe-reader-gui` и перетащить книги в него.

### Встроенные AI-скиллы

| Skill | Назначение |
| --- | --- |
| `reader-cli` | Безопасная работа с CLI: локаторы, авторство, отмена. |
| `reader-analyze` | Персонажи, темы, глоссарий, темп чтения. |
| `reader-discuss` | Обсуждение текущей главы без спойлеров. |
| `reader-atmosphere` | Пресеты, оформление глав и иллюстрации. |
| `books-helper` | Пересказ сюжета, контекст, проверка понимания. |

## Документация

- **[Начало работы](docs/user/getting-started.md)** — первый запуск, библиотека и навигация
- **[Чтение и PDF](docs/user/reading.md)** — типографика, заметки, [PDF-режим](docs/user/pdf.md), [клавиши](docs/user/keyboard.md) и [переводчик](docs/user/translator.md)
- **[Атмосфера и звук](docs/user/atmosphere.md)** — пресеты, кастомные темы и [фоновый звук](docs/user/sound.md)
- **[AI-агенты и CLI](docs/user/agents.md)** — Skills, правила безопасности и [справочник CLI](docs/user/cli.md)
