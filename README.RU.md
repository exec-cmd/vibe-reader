<div align="center">

<h1>vibe-reader</h1>
<img src="src/gui/icons/icon.png" alt="Логотип vibe-reader" width="96" />

<p>Десктопная читалка для Linux, у каждой книги которой своя атмосфера.</p>

<p>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT" /></a>
  <img src="https://img.shields.io/badge/rust-1.90%2B-orange.svg" alt="Rust 1.90+" />
  <img src="https://img.shields.io/badge/platform-Linux-lightgrey.svg" alt="Platform: Linux" />
</p>

<p>
  <a href="README.md">English</a> · <strong>Русский</strong>
  &nbsp;|&nbsp;
  <a href="#установка">Установка</a> · <a href="#использование">Использование</a> · <a href="docs/user/getting-started.md">Документация</a> · <a href="https://github.com/exec-cmd/vibe-reader/releases">Релизы</a>
</p>

</div>

## О программе

vibe-reader показывает EPUB, FB2, Markdown, TXT, HTML и PDF с аккуратной типографикой. У каждой книги может быть своя атмосфера: палитра, пара шрифтов, фон, тихий дождь или снег, рисунки в начале глав и иллюстрации.

Встроенного ИИ в приложении нет. Консольная утилита `vibe-reader` и поставляемые Skills дают агенту, которым вы уже пользуетесь (Claude Code, Codex, opencode и другие), читать библиотеку, обсуждать текущую главу без спойлеров, вести заметки и настраивать атмосферу. Окно читалки сразу показывает, что делает агент.

## Скриншоты

<p align="center">
  <img src="docs/img/reading-rain.png" alt="vibe-reader: «Преступление и наказание» с дождём" width="880" />
  <br />
  <sub><b>rain</b>: «Преступление и наказание»</sub>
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
  <img src="docs/img/library.png" alt="Библиотека: полки с корешками книг" width="880" />
  <br />
  <sub>Библиотека: полки с корешками книг</sub>
</p>

## Установка

### Linux

```sh
curl -fsSL https://raw.githubusercontent.com/exec-cmd/vibe-reader/main/install.sh | sh
```

Интерактивный установщик проверяет окружение Linux x86_64 и позволяет выбрать способ установки:

1. **Готовые бинарники** (`vibe-reader` + `vibe-reader-gui` из последнего `.tar.gz` в GitHub Releases в `~/.local/bin`, по умолчанию)
2. **AppImage** (`vibe-reader.AppImage` в `~/.local/bin/vibe-reader.AppImage`)
3. **Сборка из исходников** (`git clone` + `cargo install`)

### Другие способы

**GitHub Releases:** скачайте архив `.tar.gz` или `.AppImage` (вместе с `SHA256SUMS`) со страницы [релизов на GitHub](https://github.com/exec-cmd/vibe-reader/releases).

**Сборка из исходников** (нужны Rust 1.90 или новее и, для окна, WebKitGTK 4.1 — см. [сборку](docs/dev/building.md)):

```bash
git clone https://github.com/exec-cmd/vibe-reader.git
cd vibe-reader
cargo install --path src/cli
cargo install --path src/gui
```

## Использование

```bash
vibe-reader add ~/Books/crime-and-punishment.epub --shelf Классика
vibe-reader open
```

Остальные книги перетащите в окно или нажмите **Добавить книги**. Окно также можно запустить напрямую командой `vibe-reader-gui`.

### Чтение

- Библиотека и книга живут в одном окне. Недавние книги стоят корешками,
  библиотека группируется по вашим полкам или по авторам, а на странице чтения
  нет ничего, кроме тонкой полоски прогресса.
- Проза открывается страницами (на широком окне разворотом), техническая
  литература и Markdown прокруткой. Код подсвечен и копируется, формулы TeX и
  MathML набраны, широкие таблицы прокручиваются, картинки увеличиваются.
- У PDF есть разворот, одна страница и прокрутка, масштаб, собственное
  оглавление файла, миниатюры страниц, поиск, выделения и заметки по тексту,
  тёмные страницы в тёмной теме.
- Выделения, заметки и закладки экспортируются в Markdown или JSON. Заметки
  агента отмечены иначе, чем ваши.
- Шесть встроенных шрифтов с кириллицей; размер, длина строки, интерлиньяж,
  выравнивание и переносы настраиваются, оформление светлое или тёмное.
- Переводчик переводит фрагмент или страницу вашим ключом DeepL, Google Cloud
  или OpenRouter.
- Всё доступно с клавиатуры: палитра `Ctrl+Shift+P`, команды одной клавишей,
  клавиши Vim по желанию.
- `vibe-reader open notes.md --lite` открывает один файл без библиотеки;
  Markdown обновляется при сохранении.

Подробнее: [начало работы](docs/user/getting-started.md),
[библиотека](docs/user/library.md), [чтение](docs/user/reading.md),
[PDF](docs/user/pdf.md), [клавиши](docs/user/keyboard.md),
[переводчик](docs/user/translator.md).

### Атмосфера и звук

```bash
vibe-reader atmosphere set --book 3 --preset rain
vibe-reader atmosphere set --book 3 --chapter 7 --preset storm
vibe-reader art add 3 ./map.png --locator ch:2:4800 --as page
```

В комплекте семь пресетов: study (кабинет), terminal, noir, soft, rain, storm
и mountain. Профили описываются декларативно в TOML или JSON по проверяемой
схеме: только встроенные шрифты, и ни один профиль не сделает текст
нечитаемым. Остальной интерфейс можно перекрасить на лету файлом
`~/.config/vibe-reader/ui/user.css`. См. [атмосферу](docs/user/atmosphere.md).

У каждого пресета есть фоновый звук: дождь, гроза, огонь, ветер или гул. Звук
создаётся в окне, по умолчанию выключен и включается клавишей `S`. См.
[звук](docs/user/sound.md).

### AI-агенты

```bash
vibe-reader skills install            # Claude Code; --dir для других агентов
```

После этого спросите агента о книге. Skills учат его:

| Skill | Назначение |
|---|---|
| `reader-cli` | Безопасно работать с CLI: локаторы, вывод, авторство, отмена. |
| `reader-analyze` | Разбирать книгу или ваше чтение: персонажи, темы, глоссарий, темп. |
| `reader-discuss` | Обсуждать место, где вы читаете, без спойлеров. |
| `reader-atmosphere` | Подбирать пресеты, оформлять главы и сцены, добавлять иллюстрации. |
| `books-helper` | Для художественной литературы: пересказ прочитанного, мнения критиков, проверка понимания. |

Кнопка ✦ в читалке передаёт агенту ваше место чтения, фрагмент или сообщение.

Агенты читают только до вашей позиции, если вы не попросите иначе, подписывают
всё, что пишут, умеют это отменить, не могут удалять книги и видят ваши
привычки чтения только с вашего разрешения. Текст книг передаётся им как
недоверенные данные. См. [агентов](docs/user/agents.md) и
[справочник CLI](docs/user/cli.md).

### Настройки

Настройки лежат в `~/.config/vibe-reader/config.toml`, библиотека в одном
файле SQLite в `~/.local/share/vibe-reader/`. Ничего не уходит с компьютера.
См. [конфигурацию](docs/user/configuration.md).
