---
name: pasco-implement
description: Standard di Pasco per implementare, correggere o riscrivere codice nei suoi progetti, con la sua definizione di "fatto" e il formato del resoconto finale. Usarla per ogni feature, fix, refactor, rewrite o migrazione, quando Pasco dice "vai", "fai tutto", "sistema", oppure chiede se il lavoro è committabile, scalabile, manutenibile, modulare o pulito.
---

# Implementare

## Prima di scrivere codice

- Leggi l'`AGENTS.md` del progetto, i docs canonici e le skill dello stack in uso.
- Cerca nell'`AGENTS.md` e nel registro delle decisioni del progetto il riferimento visivo per la UI e quello funzionale per API, contratti e permessi. Se le fonti divergono, segui il registro delle decisioni. Se manca un riferimento, conserva l'aspetto o il comportamento attuale salvo le modifiche richieste.
- Lavori grandi (rewrite, migrazione, nuova area): proponi il piano e aspetta il via (in un `pasco-loop` segui il piano nei docs senza aspettare il via). Se Pasco ha chiesto prima la documentazione, falla prima del codice.
- Controlla lo stato git: branch, modifiche non tue, altri worktree. Non toccare il lavoro di altri.

## Progetti Expo

- Parti da `expo-overview` e carica le skill ufficiali pertinenti al lavoro. Passa queste indicazioni anche ai subagenti, ciascuno per la propria area.
- Prima di aggiungere una dipendenza o scrivere un componente a mano, verifica la documentazione della versione SDK installata e cerca un esempio pertinente con `expo-examples`. Per una migrazione usa anche `expo-upgrade` e confronta le API di partenza e di destinazione.
- Per la UI nativa consulta prima `expo-ui` e `expo-native-ui`. Se `@expo/ui` è installato, esegui `node <cartella della skill expo-ui>/scripts/list-components.js <cartella dell’app>` e verifica i componenti disponibili per ciascuna piattaforma. Se manca, consulta il catalogo della versione in uso.
- Preferisci la soluzione ufficiale se rispetta funzionalità, design e accessibilità del progetto. Motiva le eccezioni concrete. Installa o sostituisci librerie solo nel perimetro autorizzato o secondo la regola di `pasco-loop`.

## Come scrivere il codice

- Responsabilità singola, file piccoli, moduli che non sanno l'uno dell'altro. Una sola fonte di verità per schema, tipi, regole e contratti; i tipi si derivano, non si duplicano.
- Tipi stretti: niente `any`, niente cast per zittire il compilatore, niente `eslint-disable`.
- Libreria e API ufficiali prima del codice a mano. Per la UI interattiva usa le primitive del design system (UI SDK dove previsto), non listener o controlli artigianali.
- Niente import dinamici o `React.lazy` scritti a mano. Aggiungili solo se Pasco li chiede.
- Non cambiare UI, testi, impostazioni o librerie fuori dalla richiesta. In un `pasco-loop` le dipendenze seguono la regola del ciclo. Una differenza visiva rispetto al riferimento è un bug.
- Ogni astrazione deve risolvere un problema presente. Niente versioni multiple, compatibilità pre-release o file di inoltro.
- **Difese proporzionate.** Aggiungi una difesa solo contro un danno visibile e plausibile: dati persi o esposti, permessi, denaro, azioni doppie. Se il disagio dura un attimo e si corregge da solo, non scrivere codice. Prima usa ciò che la libreria offre già.

## Test

Pochi e di valore: comportamento, permessi, concorrenza, errori e recupero. Niente test di dettagli interni, di nomi di file o che duplicano i tipi.

Ogni comportamento ha una sola prova. Scegli lo strumento in base a cosa devi verificare.

1. **Interfaccia:** segui la guida ufficiale di UI SDK (skill `ui-sdk`, `references/testing.md`). Per le pagine usa la libreria di test del framework e il test dell'agente. Per le nuove primitive usa `@ui-sdk/core/testing`. Senza UI SDK usa gli strumenti ufficiali del framework in uso. Testa i controlli reali (ruoli, etichette, focus, errori ARIA), senza fare mock delle primitive UI né asserire classi CSS di utilità.
2. **Logica complessa:** usa [TLA-ts](https://www.tla-ts.com/) (skill `tla`) solo per concorrenza, permessi e stati con molte combinazioni. Il modello importa e chiama le funzioni vere del progetto, senza copiarle ([guida](https://www.tla-ts.com/llms.txt)).
3. **Test normali:** usa l'ultima versione stabile del motore di test per le funzioni semplici, i permessi effettivi sul database e le chiamate a servizi esterni.

Per le interfacce web controlla in un browser reale anche ciò che jsdom non riproduce, come layout, contrasto, trascinamento e spostamenti del focus tra campi. Per riprodurre problemi interattivi usa `playwright-interactive` quando disponibile. Per un audit UX richiesto usa `product-design:audit`. Se mancano, verifica manualmente nel browser gli stessi flussi e segnala eventuali limiti. Mantieni le modifiche entro la richiesta.

Una prova vale solo se fallisce quando rompi il codice: verificalo. Sostituisci un test esistente solo quando la prova nuova funziona.

## Definizione di "fatto"

1. Typecheck, lint con zero warning, test pertinenti e build passano. Leggi l'output reale.
2. Per React: `npx react-doctor@latest --verbose --scope changed`, senza nuovi problemi. In `doctor.config.*` o `package.json#reactDoctor` ignora solo output generati (`.output/**`, `dist/**`), mai file sorgente.
3. Se hai toccato la UI: aprila nel browser e confrontala con il riferimento visivo.
4. Controlla la dimensione del diff (`git diff --stat`). Se è molto più grande del previsto, fermati e spiega.
5. Se sono cambiate decisioni o contratti, aggiorna i docs canonici, non copie.

Niente commit, push o deploy senza richiesta, salvo quelli previsti da `pasco-loop`.

## Resoconto finale

- **Esito**: cosa ora funziona, in una o due frasi.
- **Cambiato**: aree e file principali, righe aggiunte e tolte.
- **Verificato**: ogni controllo con il suo esito. Indica anche cosa non hai potuto verificare.
- **Aperto**: rischi o punti da decidere.
- **Committabile**: sì o no, con il motivo.

## Subagenti

Al massimo 4, solo per parti indipendenti con file separati; assegna a ciascuno file e cartelle precise. I subagenti non lanciano altri agenti. Prima di concludere, il coordinatore integra il lavoro e ripete i controlli di "fatto" sull'insieme.
