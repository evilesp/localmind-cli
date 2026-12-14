## What’s new

- The LocalBot assistant now works in the terminal too (/bot or `localmind bot`).
- Keep typing while the model works: messages wait in a queue, Enter on an empty line sends right away.
- /deep light|hard: analysis and research before the work, then step by step with a check.
- /forever <goal> (plugin): endless work in small steps until /stop or Esc.
- /summary (plugin): a recap of the whole conversation in a framed panel.
- The AI opens pages in Chrome itself, clicks through them and reads the errors.

## Co nowego

- LocalBot działa teraz także w terminalu (/bot albo `localmind bot`).
- Piszesz dalej, gdy model pracuje — wiadomości czekają w kolejce, Enter na pustym polu wysyła od razu.
- /deep light|hard: analiza i wyszukiwanie przed pracą, potem po kroku i ze sprawdzeniem.
- /forever <cel> (wtyczka): praca bez końca małymi krokami do /stop albo Esc.
- /summary (wtyczka): streszczenie całej rozmowy w panelu z ramką.
- AI samo otwiera strony w Chrome, klika po nich i czyta błędy.

## Install / Instalacja

**macOS / Linux**
```bash
curl -fsSL https://github.com/evilesp/localmind-cli/releases/latest/download/install.sh | sh
```

**Windows** (PowerShell)
```powershell
irm https://github.com/evilesp/localmind-cli/releases/latest/download/install.ps1 | iex
```

The `.pkg`, `.deb` and `.exe` installers are not signed with a paid certificate, so macOS and Windows may warn before opening them. The one-line install does not.
Instalatory `.pkg`, `.deb` i `.exe` nie są podpisane płatnym certyfikatem, więc system może zapytać o zgodę — instalacja jedną komendą tego nie robi.
