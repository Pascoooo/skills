#!/bin/sh
# Collega le skill di questo repo a Claude Code e Codex, e le regole globali a Codex (Linux e macOS).
# Uso: ./setup.sh               collega skill e AGENTS.md
#      ./setup.sh --third-party installa anche le skill di terzi elencate in third-party.txt
#      ./setup.sh --codex-plugins installa i plugin Codex
set -eu

repo=$(cd "$(dirname "$0")" && pwd)
stamp=$(date +%Y%m%d-%H%M%S)
# Skill che Claude Code riceve già come plugin: non si collegano in ~/.claude/skills.
claude_plugins="frontend-design"

link() {
  path=$1
  target=$2
  if [ -L "$path" ]; then
    [ "$(readlink "$path")" = "$target" ] && return 0
    rm -- "$path"
  elif [ -e "$path" ]; then
    echo "attenzione: $path esiste e non è un collegamento, lo lascio com'è" >&2
    return 0
  fi
  ln -s "$target" "$path"
}

# 1. Skill personali e skill di terzi senza fonte registrata
count=0
for root in "$HOME/.agents/skills" "$HOME/.claude/skills" "$HOME/.codex/skills"; do
  mkdir -p "$root"
  for dir in "$repo"/skills/*/ "$repo"/vendor/*/; do
    [ -d "$dir" ] || continue
    dir=${dir%/}
    name=$(basename "$dir")
    if [ "$root" = "$HOME/.claude/skills" ]; then
      case " $claude_plugins " in
        *" $name "*)
          # Rimuove solo il collegamento creato in passato da questo setup.
          if [ -L "$root/$name" ] && [ "$(readlink "$root/$name")" = "$dir" ]; then rm -- "$root/$name"; fi
          continue ;;
      esac
    fi
    link "$root/$name" "$dir"
    count=$((count + 1))
  done
done
echo "Skill collegate: $count collegamenti."

# 2. Regole globali per Codex: symlink al file del repo
mkdir -p "$HOME/.codex"
codex_rules="$HOME/.codex/AGENTS.md"
if [ -e "$codex_rules" ] && [ ! -L "$codex_rules" ]; then
  mv -- "$codex_rules" "$codex_rules.bak-$stamp"
fi
link "$codex_rules" "$repo/AGENTS.md"
echo "Regole globali collegate: $codex_rules."

# 3. Hook git: dopo pull o checkout il setup riparte da solo
git -C "$repo" config core.hooksPath .githooks

# 4. Facoltativo: skill di terzi con fonte registrata
if [ "${1:-}" = "--third-party" ]; then
  grep -v '^#' "$repo/third-party.txt" | while read -r source skill; do
    [ -n "$source" ] || continue
    npx -y skills add "$source" -g -s "$skill" -y < /dev/null
  done
fi

if [ "${1:-}" = "--codex-plugins" ]; then
  for plugin in product-design codex-security; do
    codex plugin add "$plugin@openai-curated-remote"
  done
fi
