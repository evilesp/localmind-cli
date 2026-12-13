<h1 align="center">✻ LocalMind CLI</h1>
<p align="center">Private AI in your terminal — macOS, Linux, Windows.<br>Prywatne AI w terminalu.</p>
<p align="center"><a href="#english">English</a> · <a href="#polski">Polski</a></p>

<p align="center"><img src="assets/demo-run-en.gif" alt="localmind run gemma3:4b — download and chat" width="760"></p>

## Install · Instalacja

**macOS / Linux**
```bash
curl -fsSL https://github.com/evilesp/localmind-cli/releases/latest/download/install.sh | sh
```

**Windows** (PowerShell)
```powershell
irm https://github.com/evilesp/localmind-cli/releases/latest/download/install.ps1 | iex
```

After that `localmind` works from any folder. · Potem `localmind` działa z każdego folderu.
Installers (`.pkg`, `.deb`, `Setup-x64.exe`): [releases](https://github.com/evilesp/localmind-cli/releases/latest).

---

## English

### Two ways in

**`localmind`** — full screen, in the style of a coding assistant. Everything is under `/`.

**`localmind run <model>`** — a plain `>>>` prompt, like Ollama. After the model you can add tools and the context size:

```bash
localmind run qwen3:4b
localmind run qwen3:4b websearch,memory,calculator 32k
```

Tools: `websearch`, `memory`, `calculator`, `time`, `random`, `files`, `edit`, `shell`, `all` (comma separated; `{…}` braces work too). Context: `8k`, `32k`… — 16k if you leave it out.

<p align="center"><img src="assets/demo-slash-en.gif" alt="“/” commands, memory and the calculator" width="760"></p>

### Models

- `/pull` suggests the built-in catalog and searches all GGUF models on Hugging Face as you type; `repo:` lists the available sizes.
- Models downloaded in the **LocalMind desktop app** (1.9.1+) show up too — including MLX ones, which the app's engine runs without opening a window.
- `localmind pull <name | org/repo:Q4_K_M | URL.gguf>`, `list`, `show`, `rm`, `ps`.

### Also

| | |
| --- | --- |
| `localmind code [folder]` | coding agent: reads and edits files, runs commands — after you approve |
| `localmind serve [port]` | Ollama and OpenAI compatible API (default `11434`) |
| `localmind -p "question"` | one answer and exit; works in pipes: `cat file \| localmind -p "summarize"` |
| `/btw <question>` | a side question that neither stops the work nor enters the conversation |
| `/rc` | keep chatting from your phone (QR code) |
| `/plugin install all` | Telegram, Discord, Slack, Matrix, iMessage, Music, Podcasts, Notes, Pomodoro, Home Assistant, Calendar, System monitor, Translator |

`/help` lists every command. Switch language with `/language en`.

### Requirements

- macOS 12+, Linux or Windows 10+ (ready-made engine on Linux ARM needs glibc 2.38; image generation on Linux needs Ubuntu 24.04+)
- 8 GB of memory is enough for models up to about 4B; the engine ([llama.cpp](https://github.com/ggml-org/llama.cpp)) downloads itself on first use
- bot plugins and Home Assistant need Python 3

Everything (models, chats, memory, keys) stays in `~/.localmind` on your computer.
Uninstall: `sh install.sh --uninstall`, or your system's uninstaller.

---

### New in 1.1.2

- After the first message a slim bar with the chat title replaces the welcome.
- Ctrl+O or /expand unfolds shortened output and opens pictures.
- The AI draws and shows pictures with the LocalMind app model (1.9.2+).
- /btw asks a side question without stopping the work or filling up the conversation.
- Formulas are shown as readable text instead of raw LaTeX.
- QR codes show whole, even in a small window; new /qr command, and the AI can show them too.
- Suggestions appear only when they follow the conversation.


## Polski

<p align="center"><img src="assets/demo-run.gif" alt="localmind run gemma3:4b — pobranie modelu i rozmowa" width="760"></p>

### Dwa wejścia

**`localmind`** — pełny ekran w stylu asystenta do kodu. Wszystko jest pod `/`.

**`localmind run <model>`** — proste okno `>>>`, jak w Ollamie. Po nazwie modelu możesz dopisać narzędzia i rozmiar kontekstu:

```bash
localmind run qwen3:4b
localmind run qwen3:4b websearch,pamięć,kalkulator 32k
```

Narzędzia: `websearch`, `pamięć`, `kalkulator`, `czas`, `losowanie`, `pliki`, `zapis`, `terminal`, `wszystkie` (po przecinku; klamry `{…}` też działają). Kontekst: `8k`, `32k`… — bez niego 16k.

<p align="center"><img src="assets/demo-slash.gif" alt="Polecenia „/”, pamięć i kalkulator" width="760"></p>

### Modele

- `/pull` podpowiada katalog i w trakcie pisania przeszukuje wszystkie modele GGUF na Hugging Face; po `repo:` pokazuje dostępne rozmiary.
- Widać też modele pobrane w **aplikacji LocalMind** (1.9.1+) — również MLX, które liczy silnik aplikacji bez otwierania okna.
- `localmind pull <nazwa | org/repo:Q4_K_M | adres.gguf>`, `list`, `show`, `rm`, `ps`.

### Poza tym

| | |
| --- | --- |
| `localmind code [folder]` | agent do kodu: czyta i edytuje pliki, uruchamia polecenia — za Twoją zgodą |
| `localmind serve [port]` | API zgodne z Ollamą i OpenAI (domyślnie `11434`) |
| `localmind -p "pytanie"` | jedna odpowiedź i koniec; działa z potokiem: `cat plik \| localmind -p "streść"` |
| `/btw <pytanie>` | pytanie na boku — nie przerywa pracy i nie trafia do rozmowy |
| `/rc` | rozmowa dalej z telefonu (kod QR) |
| `/plugin install all` | Telegram, Discord, Slack, Matrix, iMessage, Muzyka, Podcasty, Notatnik, Pomodoro, Home Assistant, Kalendarz, Monitor systemu, Tłumacz |

`/help` pokazuje wszystkie polecenia.

### Nowości w 1.1.2

- Po pierwszej wiadomości zamiast powitania jest cienki pasek z tytułem rozmowy.
- Ctrl+O lub /expand rozwija skrócone fragmenty i otwiera obrazy.
- AI rysuje i pokazuje obrazy modelem z aplikacji LocalMind (1.9.2+).
- /btw — pytanie na boku, które nie przerywa pracy i nie trafia do rozmowy.
- Wzory są czytelnym tekstem zamiast surowego LaTeX-a.
- Kod QR widać w całości także w małym oknie; nowe /qr, AI też potrafi go pokazać.
- Podpowiedzi pojawiają się tylko, gdy pasują do rozmowy.

