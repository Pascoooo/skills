---
name: pasco-homelab-infra
description: Guida personale per i progetti sviluppati tra PC Windows e server Linux di sviluppo. Usarla all'avvio di un nuovo progetto su queste macchine, per collegarne le cartelle, lavorare con T3 Code remoto, diagnosticare permessi, sync e preview, gestire DEV/TEST sul server o trovare servizi e configurazioni locali.
---

# Lavorare tra Windows e server Linux di sviluppo

Guida di metodo per lo sviluppo su due macchine (PC Windows + server Linux domestico). La skill di prodotto `tailscale` è pubblicata da [Tailscale](https://github.com/tailscale/tailscale-skill). Per OpenSSH e T3 consultare i [manuali OpenSSH](https://www.openssh.org/manual.html) e la [guida T3 agli ambienti remoti](https://github.com/pingdotgg/t3code/blob/main/docs/user/remote-access.md).

Per questi dispositivi usare skill di prodotto pubblicate dal rispettivo manutentore. Verificare l'organizzazione e il percorso upstream prima di installarne una. Se manca una skill ufficiale pertinente, usare la CLI e la documentazione del produttore.

## Inventario locale (fuori da Git)

Nomi host, dominio della tailnet, porte, percorsi locali, alias SSH e servizi attivi **non stanno in questo repo pubblico**: leggili dal file locale `~/Projects/condivisi/homelab.md` (presente nella cartella utente sia su Windows sia sul server Linux e sincronizzato automaticamente via Mutagen).

Per i dettagli specifici di un singolo progetto (preview, deploy, porte, dipendenze, ownership) leggi sempre l'`AGENTS.md` del progetto stesso.

## Eseguire un comando sul dispositivo giusto

- Controlla in `~/Projects/condivisi/homelab.md` i nomi reali degli host Windows e Linux. Se il thread gira già sul dispositivo richiesto, usa la sua shell locale.
- Da un altro host T3, individua il server Linux con `t3_environment_links`, poi il progetto effettivo con `t3_project_list(environmentId)`. Usa l'ambiente e il progetto restituiti dagli strumenti. Per operazioni sul sistema usa il progetto «No project». Riutilizza il collegamento attivo per il lavoro autorizzato.
- Distingui il pairing di T3, il consenso all'esecuzione di una specifica operazione, il controllo d'identità periodico di Tailscale SSH e i privilegi dell'utente Linux. Indica quale livello ha effettivamente richiesto un intervento. Per il lavoro ordinario sul server usa T3 già collegato. Per una sessione SSH interattiva la policy può chiedere di verificare nuovamente l'identità: rispettala. [Tailscale SSH](https://tailscale.com/docs/features/tailscale-ssh)
- Usa un trasporto dedicato ai file entro i suoi percorsi e permessi. Il trasferimento dei sorgenti e l'accesso a una shell amministrativa hanno esigenze di accesso distinte. Mantieni privata l'amministrazione del server.

## Collegare un progetto di sviluppo

I sorgenti vengono modificati su entrambe le macchine e il PC Windows deve poter lavorare anche offline. Il server Linux ospita la copia di sviluppo che alimenta le preview. Entrambi i lati possono produrre modifiche valide; Git conserva la cronologia e il workflow del singolo repository determina il rilascio.

1. Per un nuovo progetto usa una sottocartella di `~/Projects/condivisi` (su Windows o Linux): la sessione Mutagen persistente indicata in `homelab.md` la replica automaticamente sull'altra macchina con lo stesso nome. Per un progetto esistente o con un percorso diverso individua entrambe le cartelle, le modifiche locali, gli eventuali branch e la directory letta dalla preview.
2. Scegli una sola sessione che copra ciascun percorso. Con Mutagen usa `two-way-safe`. Il demone conserva le opzioni alla creazione. Un YAML serve solo se lo si sceglie per riprodurre la configurazione. Prima di sostituire una sessione conservane i parametri e sospendi i writer sovrapposti durante il passaggio. [Sessioni Mutagen](https://mutagen.io/documentation/synchronization/)
3. Confronta i file già presenti prima della prima replica. Mantieni separati metadati Git, credenziali, installazioni, cache, database e volumi. Includi i sorgenti, gli asset di progetto e i manifest necessari. Conserva entrambe le versioni di un file divergente per la risoluzione. Coordina le operazioni Git che riscrivono un intero albero.
4. Verifica un salvataggio in ciascuna direzione con un file temporaneo innocuo, la sua rimozione e l'assenza di conflitti nuovi. Verifica separatamente il risultato sulla preview: un HTTP 200 da solo indica soltanto che il sito risponde.
5. Le regole Git e le porte di un progetto si leggono nel suo repository. Per diagnosticare una preview arretrata confronta cartella editata, cartella replicata, cartella letta dal processo e versione effettivamente servita.

Usa `mutagen sync list -l` (percorso del binario in `homelab.md`) per controllare percorsi, modalità, filtri e conflitti attivi. Per percorsi esterni alla cartella comune crea una coppia dedicata verso l'alias SSH di replica indicato in `homelab.md`, con `--mode two-way-safe --ignore-vcs` e le esclusioni del progetto.

## Fatti da non richiedere

- Docker si usa solo sul server Linux. Sul PC Windows non avviare Docker Desktop, nemmeno con `docker desktop start` o tramite script e test che lo richiedono: eseguili sul server Linux.
- Nessun servizio del server è esposto con Tailscale Funnel. Gli ambienti di sviluppo e i pannelli restano su Tailscale Serve. Solo i siti pubblici passano da Cloudflare.
- La sincronizzazione Mutagen tra Windows e server Linux è già attiva via SSH: non proporre altri meccanismi di copia. Per un problema di sync, diagnostica la sessione esistente.
- Per Cloudflare controlla prima le autorizzazioni già configurate nell'ambiente, senza visualizzare i token.
