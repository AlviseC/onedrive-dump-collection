# 🟦 BSOD Log Collector & Cloud Sync
**Utility per la raccolta automatizzata dei file Minidump e la sincronizzazione su OneDrive.**

Quando Windows subisce un arresto anomalo (schermata blu o BSOD), genera dei file di log chiamati `.dmp`. Questo script estrae automaticamente questi file dalle cartelle protette di sistema e li organizza all'interno del tuo spazio OneDrive per una facile condivisione con i tecnici. Risorsa ufficiale di [angolodiwindows.com](https://www.angolodiwindows.com).

---

## 🚀 Funzionalità principali

### 1. Rilevamento Intelligente di OneDrive
* Identifica automaticamente il percorso della cartella locale di OneDrive tramite variabili d'ambiente di sistema.
* Supporta sia OneDrive Personal che OneDrive for Business.

### 2. Estrazione Log (Minidump)
* Accede alla cartella protetta `%SystemRoot%\Minidump`.
* Copia i file senza rimuovere gli originali, garantendo la conservazione della cronologia dei crash.

### 3. Gestione Memory Dump (Avanzata)
* Rileva la presenza del file `MEMORY.DMP` (il dump completo della memoria).
* Offre una scelta interattiva all'utente: dato che il file può pesare diversi GB, lo script chiede conferma prima di procedere alla copia per non esaurire lo spazio cloud o la banda.

### 4. Organizzazione per Device
* Crea una cartella dedicata rinominata col nome del computer (`BSOD_Logs_NomePC`) per evitare sovrapposizioni in caso di più PC sincronizzati sullo stesso account.

---

## 💻 Istruzioni per l'uso

1. **Download:** Scarica il file `bsod_collector.bat`.
2. **Esecuzione:** Avvia il file. Richiederà i **privilegi di Amministratore** per poter leggere i file nella cartella `C:\Windows\Minidump`.
3. **Sincronizzazione:** Una volta terminata la copia, l'app OneDrive di Windows inizierà automaticamente il caricamento dei file.
4. **Condivisione:** Vai nella tua cartella OneDrive, clicca col tasto destro sulla cartella dei log appena creata e seleziona "Condividi" per inviare il link al supporto tecnico.

---

## ⚠️ Requisiti

* L'app di OneDrive deve essere installata e configurata sul PC.
* È necessario un account Microsoft attivo per la sincronizzazione cloud.

---

## 🤝 Supporto

* **Guida Completa:** [Leggi come analizzare i file DMP su Angolo di Windows]--> https://angolodiwindows.com/2019/05/schermata-blu-come-capire-la-causa-dei-crash-di-sistema/
* **Reddit:** Unisciti alla nostra community per chiedere aiuto sui tuoi log. --> https://www.reddit.com/r/AngolodiWindowsITA/
* **Issues:** Segnala bug o richiedi nuove feature qui su GitHub.

---

## 📄 Licenza
Rilasciato sotto licenza MIT. Libero per uso personale e supporto tecnico.
