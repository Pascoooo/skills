---
name: pasco-review
description: Revisione completa di Pasco su un repository o una sua parte, in sola lettura, con voti per area, problemi ordinati per gravità e stima dei tempi; poi, su richiesta, correzione e ri-verifica. Usarla quando Pasco chiede una review, un audit, una revisione completa, "il solito prompt di revisione", di dare un voto, di dire cosa è fatto male o over-engineered, o se il lavoro è scalabile, manutenibile, modulare e sicuro.
---

# Revisione completa

## Regole della fase di revisione

- Sola lettura: nessuna modifica ai file, nessun commit, nessun documento nuovo. Il risultato va in chat, oppure in un unico documento se Pasco lo chiede.
- Prima di giudicare, leggi l'`AGENTS.md` del progetto, i docs canonici (indice e registro delle decisioni, se ci sono) e le skill dello stack: `vercel-react-best-practices`, `vercel-composition-patterns`, `react-doctor`, `ui-sdk`, `orpc`, `zenstack-*`, `better-auth-*`, secondo cosa usa il repo.
- Perimetro: tutto il repo, salvo che Pasco nomini un'area o un branch. Indica sempre branch e commit esaminati.

## Progetti Expo

- Parti da `expo-overview` e usa le skill ufficiali pertinenti anche per ciascun revisore. Confronta le dipendenze e le API effettivamente usate con la documentazione dell’SDK installato e gli esempi di `expo-examples`. Per le migrazioni consulta anche `expo-upgrade` e le note della versione di destinazione.
- Per i controlli nativi consulta `expo-ui` e `expo-native-ui`. Se `@expo/ui` è presente, esegui `node <cartella della skill expo-ui>/scripts/list-components.js <cartella dell’app>` e verifica le alternative per piattaforma. Altrimenti consulta il catalogo della versione in uso senza installare nulla.
- Cerca dipendenze inutilizzate, duplicate o incompatibili, API deprecate e codice manuale semplificabile con soluzioni ufficiali. Controlla anche plugin, configurazione nativa e usi indiretti prima di suggerire rimozioni. Valuta ogni alternativa rispetto a funzionalità, design e accessibilità. Motiva le eccezioni e segnala solo problemi con prove e impatto concreto.

## Aree e voti

Dai un voto da 1 a 10 a ogni area pertinente e un voto totale, con una riga di motivazione ciascuno.

1. **Architettura e modularità.** Responsabilità singola, file troppo grandi, moduli che conoscono gli altri, una sola fonte di verità per dati, regole e contratti.
2. **Sicurezza.** Autorizzazione per ogni operazione, validazione ai confini, segreti, sessioni, dati esposti alla UI che il ruolo non dovrebbe vedere. Per una revisione di sicurezza esplicita usa `security-best-practices` sui linguaggi supportati e le indicazioni di `codex-security:assess-patch-risk` per valutare le modifiche. Mantieni la sola lettura, senza pubblicare risultati o creare file. Se una skill manca, verifica gli stessi punti nel codice e indica i limiti.
3. **Dati, prestazioni e scalabilità.** Query N+1, indici, pagine lente, caricamenti a cascata, cache, lavoro ripetuto in render.
4. **Frontend e UI.** Fedeltà al riferimento visivo del progetto, solo primitive del design system (UI SDK dove previsto), accessibilità, stati vuoti, errore e caricamento.
5. **Over-engineering e codice superfluo.** Astrazioni senza un problema concreto, codice scritto a mano dove esiste la libreria ufficiale, import dinamici o `React.lazy` scritti a mano, compatibilità o versioni multiple non necessarie, file e funzioni morti.
6. **Test.** Pochi e di valore su comportamento, permessi ed errori. Segnala quelli inutili e quelli che usano lo strumento sbagliato secondo la sezione «Test» di `pasco-implement`.
7. **Infra, build e deploy.** CI, container, variabili d'ambiente, differenze DEV/TEST.
8. **Documentazione.** Docs allineati allo stato reale, senza dossier o copie storiche.

## Subagenti

Per un repo intero usa al massimo 4 revisori in parallelo, uno per gruppo di aree, in sola lettura, senza deleghe ulteriori. Ogni revisore porta prove con `file:riga`. Prima di riportare, verifica tu ogni problema grave: scarta quello che non regge. Per una parte piccola lavora da solo.

## Formato del rapporto

Il rapporto in chat deve restare **leggibile in pochi minuti** (indicativamente **entro 1.200–1.500 parole**; se Pasco aggiunge altre aree come prodotto, AI o prezzi, resta comunque compatto ed evita dossier da migliaia di parole).

1. **Verdetto** in due righe: si può andare avanti così o no, e perché.
2. **Voti** per area e totale, in una tabella con motivazione in una riga.
3. **Problemi** ordinati per gravità, unendo i doppioni:
   - **Bloccanti**: dettaglio completo (`file:riga`, cosa succede in concreto, correzione proposta, stima in ore), ma in 3–5 righe ciascuno.
   - **Importanti**: una tabella compatta (una riga per problema con `file:riga`, impatto, correzione e ore).
   - **Minori**: raggruppati in un elenco breve di 3–5 righe o solo conteggio per area; il dettaglio esce solo se Pasco lo chiede.
4. **Da togliere o semplificare**: elenco asciutto di over-engineering e codice superfluo.
5. **Cosa va bene**, in 3–5 righe.
6. **Stima totale** per sistemare i bloccanti e gli importanti.

Niente cronaca del lavoro svolto, niente tabelle ridondanti e nessuna ripetizione dello stesso problema in più sezioni. Se ci sono molti dettagli secondari, proponi in una riga finale cosa approfondire su richiesta. Linguaggio semplice, come da `AGENTS.md` globale.

## Dopo il rapporto

Quando Pasco dice «vai», «fai tutto» o «sistema»:

1. Correggi in ordine di gravità seguendo la skill `pasco-implement`.
2. Ri-verifica con revisori nuovi (al massimo 4), che ricevono l'elenco dei problemi originali e controllano due cose: se ciascuno è davvero risolto e se le correzioni hanno introdotto regressioni.
3. Riporta una tabella: problema, stato (risolto, parziale, aperto), prova.
