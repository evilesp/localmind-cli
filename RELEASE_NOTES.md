## What’s new

- Full-screen interface with the input pinned to the bottom of the terminal.
- `localmind run <model>` is now a simple Ollama-like prompt; add tools and context size after the model: `localmind run qwen3:4b websearch,memory 32k`.
- Models downloaded in the LocalMind desktop app (1.9.1+) show up in the CLI, MLX ones included.
- `/pull` suggests every model: the built-in catalog plus all GGUF repositories on Hugging Face.
- The installer makes `localmind` work from any folder.
- The LARP panel is gone.

## Co nowego

- Pełny ekran terminala, pole wpisywania na dole.
- `localmind run <model>` to teraz proste okno jak w Ollamie; narzędzia i kontekst dopisujesz po modelu: `localmind run qwen3:4b websearch,pamięć 32k`.
- Widać modele pobrane w aplikacji LocalMind (1.9.1+), także MLX.
- `/pull` podpowiada wszystkie modele: katalog i repozytoria GGUF z Hugging Face.
- Po instalacji `localmind` działa z każdego folderu.
- Usunięty panel LARP.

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
