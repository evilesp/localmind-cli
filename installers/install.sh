#!/bin/sh
# LocalMind CLI — instalator dla macOS i Linuksa.
#   curl -fsSL https://github.com/evilesp/localmind-cli/releases/latest/download/install.sh | sh
# Zmienne: LOCALMIND_VERSION=1.1.0 · LOCALMIND_INSTALL_DIR=/usr/local/bin · odinstalowanie: sh install.sh --uninstall
set -eu

REPO="evilesp/localmind-cli"
BASE="${LOCALMIND_RELEASES:-https://github.com/$REPO/releases}"

if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then A=$(printf '\033[38;5;80m'); B=$(printf '\033[1m'); D=$(printf '\033[2m'); R=$(printf '\033[31m'); G=$(printf '\033[32m'); Z=$(printf '\033[0m'); else A=; B=; D=; R=; G=; Z=; fi
case "${LC_ALL:-${LANG:-}}" in pl*) PL=1 ;; *) PL=0 ;; esac
say() { if [ "$PL" = 1 ]; then printf '%s\n' "$1"; else printf '%s\n' "$2"; fi; }
step() { printf '  %s•%s ' "$A" "$Z"; say "$1" "$2"; }
die() { printf '  %s✖%s ' "$R" "$Z" >&2; say "$1" "$2" >&2; exit 1; }

printf '\n  %s✻%s %sLocalMind CLI%s  %s\n\n' "$A" "$Z" "$B" "$Z" "$D$(say 'prywatne AI w terminalu' 'private AI in your terminal')$Z"

case "$(uname -s)" in Darwin) OS=macos ;; Linux) OS=linux ;; *) die "Ten instalator działa na macOS i Linuksie. Na Windows: irm $BASE/latest/download/install.ps1 | iex" "This installer is for macOS and Linux. On Windows: irm $BASE/latest/download/install.ps1 | iex" ;; esac
case "$(uname -m)" in arm64|aarch64) ARCH=arm64 ;; x86_64|amd64) ARCH=x64 ;; *) die "Nieobsługiwany procesor: $(uname -m)" "Unsupported processor: $(uname -m)" ;; esac
# Rosetta: na Apple Silicon bierzemy wersję arm64
[ "$OS" = macos ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" = 1 ] && ARCH=arm64

if [ -n "${LOCALMIND_INSTALL_DIR:-}" ]; then DIR="$LOCALMIND_INSTALL_DIR"
elif [ -w /usr/local/bin ] 2>/dev/null; then DIR=/usr/local/bin
else DIR="$HOME/.local/bin"; fi

# foldery, w których robimy dowiązanie, żeby polecenie działało od razu (Homebrew jest już w PATH)
LINKDIRS="/opt/homebrew/bin /usr/local/bin"
ours() { [ -L "$1" ] && case "$(readlink "$1")" in "$DIR/localmind"|"$HOME/.local/bin/localmind") true ;; *) false ;; esac; }

if [ "${1:-}" = "--uninstall" ]; then
  for B in $LINKDIRS; do if ours "$B/localmind"; then rm -f "$B/localmind"; fi; done
  rm -f "$DIR/localmind" "$HOME/.local/bin/localmind"
  step "Usunięto program. Modele i ustawienia zostały w ~/.localmind (usuń ręcznie, jeśli chcesz)." "Removed. Models and settings are still in ~/.localmind (delete it if you want)."
  exit 0
fi

command -v curl >/dev/null 2>&1 || die "Potrzebny jest program curl." "curl is required."
command -v gunzip >/dev/null 2>&1 || die "Potrzebny jest program gunzip." "gunzip is required."

if [ -n "${LOCALMIND_VERSION:-}" ]; then URL="$BASE/download/v$LOCALMIND_VERSION"; else URL="$BASE/latest/download"; fi
FILE="localmind-$OS-$ARCH.gz"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM

step "Pobieram LocalMind CLI ($OS, $ARCH)…" "Downloading LocalMind CLI ($OS, $ARCH)…"
curl -fL --retry 3 --progress-bar "$URL/$FILE" -o "$TMP/$FILE" || die "Nie udało się pobrać $URL/$FILE" "Download failed: $URL/$FILE"
curl -fsSL --retry 3 "$URL/SHA256SUMS" -o "$TMP/SHA256SUMS" || die "Nie udało się pobrać sum kontrolnych." "Could not download the checksums."

step "Sprawdzam sumę kontrolną…" "Verifying the checksum…"
WANT=$(awk -v f="$FILE" '$2 == f {print $1}' "$TMP/SHA256SUMS")
if command -v sha256sum >/dev/null 2>&1; then GOT=$(sha256sum "$TMP/$FILE" | awk '{print $1}'); else GOT=$(shasum -a 256 "$TMP/$FILE" | awk '{print $1}'); fi
[ -n "$WANT" ] && [ "$WANT" = "$GOT" ] || die "Suma kontrolna się nie zgadza — przerywam." "Checksum mismatch — aborting."

gunzip -c "$TMP/$FILE" > "$TMP/localmind"
chmod 755 "$TMP/localmind"
mkdir -p "$DIR"
mv -f "$TMP/localmind" "$DIR/localmind"
VERSION=$("$DIR/localmind" --version 2>/dev/null) || die "Program nie uruchamia się na tym systemie (potrzebny macOS 12+ albo Linux z glibc 2.28+)." "The program does not run on this system (needs macOS 12+ or Linux with glibc 2.28+)."
step "Zainstalowano $VERSION w $DIR" "Installed $VERSION in $DIR"

# Czy polecenie będzie widoczne w NOWYM oknie terminala? Bieżącemu PATH nie ufamy — np. terminal w aplikacji LocalMind
# sam dopisuje ~/.local/bin, więc instalator sądził, że wszystko jest, a zwykły Terminal nie znajdował programu.
case "$DIR" in
  /usr/local/bin) NEED_PATH=0 ;;
  "$HOME/.local/bin") NEED_PATH=1 ;;
  *) case ":$PATH:" in *":$DIR:"*) NEED_PATH=0 ;; *) NEED_PATH=1 ;; esac ;;
esac
LINKED=
if [ "$OS" = macos ] && [ -z "${LOCALMIND_INSTALL_DIR:-}" ] && [ "$DIR" != /usr/local/bin ]; then
  for B in $LINKDIRS; do
    if [ -d "$B" ] && [ -w "$B" ] && { [ ! -e "$B/localmind" ] || ours "$B/localmind"; }; then
      ln -sfn "$DIR/localmind" "$B/localmind" && LINKED="$B" && break
    fi
  done
fi
if [ "$NEED_PATH" = 1 ]; then
  case "${SHELL:-}" in */zsh) RC="${ZDOTDIR:-$HOME}/.zshrc" ;; */bash) if [ "$OS" = macos ]; then RC="$HOME/.bash_profile"; else RC="$HOME/.bashrc"; fi ;; */fish) RC="$HOME/.config/fish/config.fish" ;; *) RC="$HOME/.profile" ;; esac
  case "$DIR" in "$HOME/.local/bin") MARK='.local/bin' ;; *) MARK="$DIR" ;; esac
  mkdir -p "$(dirname "$RC")"
  if ! grep -v '^[[:space:]]*#' "$RC" 2>/dev/null | grep -qF "$MARK"; then
    case "$RC" in *config.fish) printf '\n# LocalMind CLI\nfish_add_path "%s"\n' "$DIR" >> "$RC" ;; *) printf '\n# LocalMind CLI\nexport PATH="%s:$PATH"\n' "$DIR" >> "$RC" ;; esac
    step "Dodałem $DIR do PATH w $RC." "Added $DIR to PATH in $RC."
  fi
  if [ -n "$LINKED" ]; then step "Polecenie localmind działa już z każdego folderu." "The localmind command now works from any folder."
  else step "Otwórz nowe okno terminala — wtedy localmind działa z każdego folderu." "Open a new terminal window — then localmind works from any folder."; fi
fi

printf '\n  %s✔%s ' "$G" "$Z"; say "Gotowe. Zacznij od:" "Done. Start with:"
printf '\n      %slocalmind%s\n' "$A" "$Z"
printf '      %slocalmind run qwen3:4b%s\n\n' "$D" "$Z"
