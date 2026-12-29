# skills

Skill personali e regole globali per gli agenti (Claude Code e Codex). Repo pubblico: non inserire mai segreti, token o dati personali.

| Cartella o file | Contenuto |
|---|---|
| `AGENTS.md` | Regole globali per Codex: stile delle risposte e regole di lavoro |
| `skills/` | Skill personali `pasco-*` |
| `vendor/` | Skill di terzi senza fonte registrata, copiate qui |
| `third-party.txt` | Skill di terzi da reinstallare dalla fonte |

## Installare su una macchina

```sh
git clone https://github.com/Pascoooo/skills.git ~/Projects/skills
cd ~/Projects/skills
./setup.sh --third-party      # Linux e macOS
.\setup.ps1 -ThirdParty       # Windows
```

Il setup collega le skill in `~/.agents/skills`, `~/.claude/skills` e `~/.codex/skills`, e collega `~/.codex/AGENTS.md` al file del repo. In `~/.claude/skills` salta `frontend-design`, che Claude Code riceve già come plugin. Non crea un `~/.claude/CLAUDE.md`: Claude Code non carica le regole globali. I file esistenti diversi vengono salvati con suffisso `.bak-<data>`. Dopo ogni `git pull` gli hook in `.githooks` rilanciano il setup.

Il setup con `--third-party` o `-ThirdParty` include `playwright-interactive` e `security-best-practices` da `openai/skills`. Per installare anche Product Design e Codex Security, accedi alla CLI di Codex con un account che abbia accesso al catalogo `openai-curated-remote` ed esegui separatamente il comando per il tuo sistema.

```sh
./setup.sh --codex-plugins   # Linux e macOS
.\setup.ps1 -CodexPlugins    # Windows
```

Gli hook aggiornano solo i collegamenti. Le skill personali funzionano anche senza queste integrazioni.

## Modificare

Modifica i file nel repo, poi `git commit` e `git push`. Sull'altra macchina basta `git pull`.
