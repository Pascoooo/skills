---
name: pasco-handoff
description: Passa il lavoro in corso a una nuova chat o a un altro agente senza perdere istruzioni e decisioni. Usarla quando Pasco dice "altra chat", "nuova chat", "lancia un thread", "con le stesse istruzioni", "sempre stesse regole", quando il contesto è quasi pieno o quando va affidato un compito a un altro modello.
---

# Passaggio a un'altra chat

## Scrivi il brief

Il nuovo agente sa solo quello che scrivi qui. Usa le parole di Pasco per le decisioni, senza riassumerle a modo tuo, e non inventarne di nuove.

```
Obiettivo: <cosa deve esistere alla fine, in una frase>
Progetto e perimetro: <cartella, branch, commit di partenza, file e aree assegnate; cosa non toccare>
Riferimenti: <fonte di verità UI, fonte API e contratti, docs canonici da leggere>
Decisioni già prese: <elenco, con citazioni di Pasco dove contano>
Vincoli: <cosa Pasco ha vietato o corretto in questa chat>
Stato: <fatto e verificato / fatto ma non verificato / aperto>
Prossimo passo: <la prima cosa concreta da fare>
Modo di lavorare: <modello ed effort, se Pasco li ha indicati; massimo subagenti; skill da usare (es. pasco-review, pasco-implement, pasco-loop e skill dello stack) e skill mancanti>
Fine lavoro: <cosa riportare e quando fermarsi; niente commit, push o deploy senza richiesta; in un pasco-loop riporta invece le sue regole su branch, commit, push, dipendenze e server di sviluppo>
```

## Avvia

- In T3 Code, quando Pasco chiede una nuova chat: aprila nel progetto giusto con il brief come primo messaggio e il modello indicato da Pasco. Se lo stesso progetto ha più checkout, usa la cartella su cui si stava lavorando.
- Altrove: mostra il brief pronto da incollare.
- Poi rispondi in una riga con il link o il titolo della nuova chat e cosa farà.
