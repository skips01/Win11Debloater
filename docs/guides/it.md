# Guida all'uso (Italiano)

> Questa guida è stata tradotta con l'IA. In caso di dubbi fa fede il [README in inglese](../../README.md). Le correzioni sono benvenute.

Script di pulizia (debloat) e ottimizzazione per Windows 11, con 3 profili:

| Profilo | Per |
|---|---|
| **Gaming** | PC desktop da gaming con SSD (es. i5-12400F / RTX 3060 Ti / 32 GB di RAM) |
| **Laptop** | Qualsiasi portatile. Combinazione per il risparmio di energia, batteria e temperature non vengono toccate |
| **Low-spec** | PC vecchi o poco potenti (4-8 GB di RAM, HDD) |

Elenco completo delle modifiche: [TWEAKS.md](../TWEAKS.md)

---

## Prima di avviarlo (una sola volta)

1. Premi Win, digita "Crea un punto di ripristino" e aprilo.
2. Nella scheda "Protezione sistema", l'unità C: deve risultare "Attivata".
3. Se risulta "Disattivata": seleziona C: > Configura... > "Attiva protezione sistema" > Applica > OK.

Lo script prova ad attivarla da solo, ma è meglio controllare.

---

## Come avviarlo

1. Su GitHub: pulsante verde **Code** > **Download ZIP**, poi **estrai** l'archivio (non avviarlo dall'interno dello ZIP).
2. Fai doppio clic su **`START-HERE.bat`** e accetta la richiesta di amministratore. Se compare "PC protetto da Windows": **Ulteriori informazioni > Esegui comunque**.
3. Scegli prima **Preview** (4, 5 o 6) per vedere cosa cambierà. L'anteprima non modifica nulla.
4. Scegli il tuo profilo (1, 2 o 3) e attendi 1-3 minuti.
5. **Riavvia il PC** perché tutte le modifiche abbiano effetto.

Puoi anche avviare direttamente gli script nelle cartelle `gaming-highend`, `laptop-balanced` e `low-spec`.

---

## Cosa succede a ogni esecuzione

1. Viene creato un **punto di ripristino** e se ne **verifica** la creazione. Se non riesce, lo script chiede prima di continuare.
2. Prima della prima modifica, il valore originale viene salvato in `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Tutto viene scritto anche in un log in `C:\ProgramData\WinDebloatToolkit\logs\`.

Puoi eseguirlo più volte senza rischi: i valori originali nel backup non vengono mai sovrascritti.

---

## Come annullare

- **Revert** (menu 7, 8 o 9, oppure `Revert-<profilo>.bat`): ripristina esattamente i tuoi valori precedenti dal backup.
- **Ripristino configurazione di sistema**: Win + R, digita `rstrui`, Invio, scegli il punto `WinDebloatToolkit before ...`.
- Le **app rimosse** non possono essere reinstallate da Revert. Revert ne mostra l'elenco; reinstalla quelle che vuoi dal Microsoft Store (oppure usa il Ripristino configurazione di sistema).

---

## Opzioni avanzate

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: mostra solo cosa cambierebbe
- `-Skip network.nagle`: salta l'ottimizzazione di rete
- `-Skip input`: lascia invariata l'accelerazione del mouse

---

## Note importanti

- Gli **effetti visivi** non aumentano gli FPS nei giochi; rendono solo il desktop più reattivo. I caratteri restano smussati (ClearType).
- **SysMain/Superfetch** viene disattivato solo in Low-spec. Su un SSD disattivarlo non porta benefici.
- **Low-spec rimuove i componenti Xbox**: Game Bar e l'accesso Xbox in alcuni giochi Game Pass (Forza ecc.) smettono di funzionare. Se li usi, scegli Laptop o avvialo con `-Skip apps.bloatware`.
- **L'ottimizzazione di rete (Nagle)** si applica solo alle schede fisiche (Ethernet/Wi-Fi), mai a Docker/WSL/VPN.
- L'**ibernazione** viene disattivata solo sui desktop (saltata automaticamente sui portatili).
- Dopo, Edge e Impostazioni potrebbero mostrare "Alcune impostazioni sono gestite dall'organizzazione". È normale e scompare dopo Revert.
- Mai toccati: Windows Update, Defender, firewall, driver, Microsoft Store.
