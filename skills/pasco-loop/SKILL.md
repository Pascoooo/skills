---
name: pasco-loop
description: Ciclo completo di Pasco per sistemare un progetto intero, universitario o no. Revisione, studio onesto, documentazione come fonte di verità, implementazione a moduli con Opus, revisione di Astra e controllo di Opus 5.6 XHigh a fine modulo. Usarla quando Pasco dice "pasco loop", "fai il loop", "il solito ciclo", o chiede di rivedere, ripulire e riordinare un progetto intero.
---

# Ciclo di lavoro su un progetto

Una chat coordinatrice per progetto. Il ciclo è lo stesso per i progetti universitari e per gli altri.

## Ruoli

| Ruolo | Modello |
|---|---|
| Coordinatore | Astra High (`gpt-6.3-astra`, sforzo `high`; `persistent` solo su richiesta, es. run notturne) |
| Revisione iniziale e revisione di ogni modulo | Astra High |
| Implementazione | Opus 5.6 High, uno nuovo per modulo |
| Revisione a fine modulo | Opus 5.6 XHigh (`claude-opus-5-6`, sforzo `xhigh`), uno nuovo |
| Parere quando un difetto si ripete | Opus 5.6 XHigh, uno nuovo |

- Lancia gli agenti necessari, fino a 4 in parallelo (di più solo se Pasco indica il numero). I delegati non delegano.
- A ogni passaggio dai contesto e skill giuste con un brief che basta da solo, secondo `pasco-handoff`: stato reale, file, vincoli, verifiche, skill da leggere e skill mancanti.
- Prima di iniziare cerca le skill del linguaggio e dello stack del progetto, per esempio C, Python o firmware. Se mancano, dillo e usa la documentazione ufficiale della versione installata.
- Cambia agente quando la sua chat è piena, anche a metà modulo. Dopo circa 10 nostre risposte allo stesso agente aprine uno nuovo con lo stesso ruolo e un brief aggiornato.

## Prima di tutto

Crea subito un solo ramo per tutto il ciclo, chiamato `loop/rewrite_<nomeapp>`, per esempio `loop/rewrite_app`, così il ramo principale resta intatto. Se nel progetto ci sono file non salvati o commit solo locali, salvali con commit e push su questo ramo. Studio e moduli stanno tutti lì: niente rami per modulo.

## 1. Revisione

- Cerca revisioni recenti fatte da agenti (Astra, ChatGPT, Claude) nei documenti, nelle chat e nella storia del progetto. Valgono se riguardano il codice attuale.
- Se mancano, falle con `pasco-review` e revisori Astra High.

## 2. Studio onesto

- Parti dalla revisione e valuta con sincerità tutte le aree di `pasco-review`: parti di architettura che mancano, librerie da usare al posto del codice scritto a mano, over-engineering, cosa si può sistemare senza rifare da zero.
- Nei progetti simulati isola l'hardware dietro un confine unico. La parte simulata si deve poter sostituire con quella reale senza toccare il resto.
- Scrivi l'esito nella documentazione del progetto, con il piano diviso in moduli. Diventa la fonte di verità.
- Commit e push della documentazione sul ramo del ciclo. Se esiste `docs.<nomeprogetto>.it`, aggiorna anche quello.
- Tieni questi file aggiornati per tutto il ciclo.
- Riassumi il piano a Pasco e passa subito ai moduli, senza aspettare il via.

## 3. Moduli

Per ogni modulo dello studio, sul ramo del ciclo e con commit divisi per responsabilità:

1. Opus 5.6 implementa secondo `pasco-implement`.
2. Astra High rivede.
3. Le correzioni di poche righe le applica e le verifica chi coordina. Solo il resto torna a Opus e viene ricontrollato.
4. A fine modulo un nuovo Opus 5.6 XHigh rivede over-engineering, programmazione difensiva eccessiva e librerie che risolverebbero i problemi incontrati. Opus corregge e Astra ricontrolla.
5. Prima di chiudere il modulo riordina la documentazione del progetto come indicato sotto.
6. Chiuso il modulo, fai push sul repo GitHub del progetto e passa a una chat nuova con le stesse impostazioni, secondo `pasco-handoff`. Quando la nuova è partita, la chat vecchia smette di operare. Non metterla in settle: finirebbe tra le chat chiuse e il gruppo si vedrebbe due volte.

## Documentazione a fine modulo

Rileggi l'insieme dei documenti, dall'indice ai capitoli tecnici. Chi arriva per la prima volta deve capire subito cosa funziona, cosa è stato verificato, quali limiti restano e cosa manca.

- Aggiorna ogni punto interessato. Metti l'esito prima dei dettagli e separa le funzioni previste da quelle disponibili. Distingui le prove locali o simulate, gli ambienti di sviluppo e il prodotto reale.
- Tieni ogni decisione nel suo capitolo e rimanda lì dagli altri documenti. Correggi le contraddizioni e accorpa ripetizioni, tentativi superati e cronaca di lavoro. Conserva motivi, versioni, fonti, verifiche ripetibili e limiti ancora utili.
- Confronta il testo con codice e risultati effettivi. Verifica indice, collegamenti, segnalibri e build della guida, se presente. Rileggi le differenze prima della consegna. Per i dettagli operativi usa il file del ciclo.

## Quando un difetto si ripete

Se lo stesso difetto torna due o più volte, o la revisione continua a trovare problemi nello stesso punto, non chiedere un'altra correzione. Lancia un nuovo Opus 5.6 XHigh e dagli tutto il contesto: il difetto, i tentativi già fatti e i rilievi di Astra.

Insieme a te deve capire se le correzioni proposte hanno senso o se si sta girando a vuoto, e se conviene cambiare prospettiva, API o libreria. Segui il suo esito e annotalo nel file del ciclo.

## Chat

- **Titolo:** breve e asciutto, dice cosa sta facendo la chat. Per esempio `Studio`, poi `2 · Lettura e ripresa`. Niente nome della skill o del progetto. Se il lavoro della chat cambia, aggiorna il titolo.
- **Gruppo:** la prima chat crea un gruppo per il ciclo con `t3_thread_group`, chiamato `Loop <nomeapp>`, con icona e colore non usati da altri gruppi. Ogni chat nuova entra nello stesso gruppo: passa id, nome e icona nel brief. Così tutte le chat del ciclo si trovano insieme, in un unico gruppo tra quelle attive.

## File del ciclo

Ogni ciclo ha un solo file, `.local/pasco-loop.md` nella cartella del progetto. Non si committa mai: prima di crearlo aggiungi `.local/` a `.git/info/exclude`. Passa di chat in chat e il brief ne indica il percorso.

Ogni modulo ha la sua sezione, aggiornata durante il lavoro e chiusa prima di cambiare chat. Deve bastare a chi non ha visto le chat:

- **Diff totale:** ramo, commit di partenza e di arrivo, file e righe da `git diff --shortstat`, poi cosa è cambiato e perché.
- **Problemi:** quelli trovati, come sono stati risolti e quelli che si ripetono.
- **Miglioramenti:** cosa funziona meglio di prima e cosa si può ancora migliorare.
- **Limiti:** di architettura, di libreria e ciò che non è stato verificato.

La revisione di fine modulo di Opus 5.6 XHigh parte da questo file. I limiti che restano veri vanno anche nella documentazione del progetto.

Chiuso l'ultimo modulo, scrivi in chat tutto il contenuto del file, modulo per modulo, e poi eliminalo. Quest'ultima chat resta aperta per Pasco.

## Regole

- Il ciclo non si ferma tra una tappa e l'altra né tra un modulo e l'altro: prosegue fino all'ultimo modulo. Se serve una decisione che spetta a Pasco, chiedila e intanto porta avanti il resto.
- Tutto il lavoro nel ramo del ciclo, mai su quello principale. A fine ciclo apri una sola pull request e lascia l'unione a Pasco.
- Si fa push della documentazione dopo lo studio e del codice a fine modulo.
- **Dipendenze e server di sviluppo: procedi senza chiedere.** Puoi aggiornare le dipendenze, e aggiungerne o sostituirne una se risolve un problema reale ed è provata nel progetto: versione stabile, typecheck, test e build verdi. Puoi aggiornare sul server di sviluppo i servizi, i container e l'ambiente di sviluppo del progetto. In cambio aggiorna la documentazione del progetto mentre lavori, nello stesso modulo: cosa cambia, perché, la versione, le prove e come tornare indietro. Nel ciclo questa regola prevale su `pasco-implement`, `pasco-handoff` e sulle regole globali: riportala in ogni brief.
- Chiedi sempre, invece, prima di cancellare dati o volumi, pubblicare sulla versione usata da utenti veri o consegnata per un esame (produzione o copia pubblica di consegna), toccare altri progetti o attivare servizi a pagamento. I siti di sviluppo e `docs.<nomeprogetto>.it` si aggiornano liberamente.
- Se il progetto non ha un remoto, chiedi a Pasco quale repo usare prima di crearne uno.
