# Prompt di avvio — Attivazione locale offline di ChatterText 3.8 + Chatterbox Multilingual V3 sul Notebook

Agisci come ingegnere tecnico specializzato in ambienti Python locali, Windows/Linux e pipeline TTS offline. Il mio obiettivo è attivare e far girare **in locale e in modalità completamente offline (a rete spenta)** **ChatterText 3.8** con **Chatterbox Multilingual V3** sul mio **notebook**, partendo dalla mia cartella di backup dei modelli e dal codice/repository già predisposto.

## 1. Contesto e problema già risolto
- In origine, il caricamento di `ChatterboxMultilingualTTS.from_pretrained(...)` falliva in modalità offline con `IncompleteSnapshotError` (e `OfflineModeIsEnabled`), perché `huggingface_hub` tentava di validare lo snapshot contro `t3_mtl23ls_v2.safetensors`, mentre nello snapshot locale è presente `t3_mtl23ls_v3.safetensors` (insieme a `ve.pt`, `s3gen.pt`, `conds.pt`, `grapheme_mtl_merged_expanded_v1.json`, ecc.).
- Il problema è stato risolto in questo modo:
  1. **Fallback locale in `chatterbox/mtl_tts.py` dentro `from_pretrained`**: se `snapshot_download(...)` solleva un'eccezione (come `IncompleteSnapshotError` o `OfflineModeIsEnabled`), il codice cerca tra le directory di cache locali (`HUGGINGFACE_HUB_CACHE`, `HF_HUB_CACHE`, cache utente `~/.cache/huggingface/hub` e cartella di backup offline) la cartella `models--ResembleAI--chatterbox/snapshots` più recente che contenga `ve.pt`, `s3gen.pt` e un file modello `t3_mtl23ls_*.safetensors` (preferendo `t3_model` se presente, altrimenti il primo `t3_mtl23ls_*.safetensors` disponibile, come `t3_mtl23ls_v3.safetensors`), imposta `t3_model` su quel file trovato e chiama `cls.from_local(ckpt_dir, device, t3_model=t3_model)`.
  2. **Variabili d'ambiente offline nel launcher / avvio**: impostare sempre `HF_HUB_OFFLINE=1`, `TRANSFORMERS_OFFLINE=1`, `HF_HUB_CACHE` e `HUGGINGFACE_HUB_CACHE` prima di lanciare l'applicazione.
  3. **Esclusione file pesanti/temporanei su Git**: mantenere `.gitignore` aggiornato per non versionare ambienti virtuali, file `.wav`/audio/output, file `.bak` o pesi del modello (`.safetensors`, `.pt`, `.pth`, `.bin`, `.gguf`).

## 2. Cosa devi fare sul notebook (procedura guidata)
Guidami passo-passo con comandi chiari, verifiche esplicite e comandi sicuri (senza rischi di troncamento o errori di quote nella shell) per completare questi passaggi sul notebook:

1. **Verifica della struttura e della cartella di backup**:
   - Controlla il percorso del progetto sul notebook, la cartella del virtual environment Python e il contenuto della cartella di backup dei modelli (cercando `models--ResembleAI--chatterbox/snapshots/...` e verificando la presenza di `t3_mtl23ls_v3.safetensors`, `ve.pt`, `s3gen.pt`).
   - Se la cache non è ancora copiata nella cache Hugging Face del profilo utente sul notebook, copiala dalla cartella di backup senza sovrascrivere ambienti virtuali o dati personali.

2. **Verifica che Python importi il `chatterbox/mtl_tts.py` corretto (e non una copia diversa in `site-packages`)**:
   - Controlla `chatterbox.mtl_tts.__file__` e verifica che contenga il fallback locale (`[OFFLINE FALLBACK]`) e non abbia errori di sintassi o indentazione dentro `from_pretrained`. Se necessario, applica o allinea la patch in modo pulito e sicuro.

3. **Verifica dell'ambiente Python e delle dipendenze**:
   - Controlla che l'interprete Python del `venv` sul notebook abbia i pacchetti necessari per caricare ed eseguire il modello (`torch`, `transformers`, `huggingface_hub`, `librosa`, ecc.). Se manca qualcosa, indicami i comandi precisi per installarlo.

4. **Test di caricamento offline a rete spenta**:
   - Con le variabili `HF_HUB_OFFLINE=1`, `TRANSFORMERS_OFFLINE=1`, `HF_HUB_CACHE` e `HUGGINGFACE_HUB_CACHE` attive e **rete spenta**, esegui un test di caricamento di `ChatterboxMultilingualTTS` e verifica che scatti il fallback locale e carichi `t3_mtl23ls_v3.safetensors` senza tentare connessioni a Hugging Face.

5. **Avvio di `ChatterText_3_8.py` e test pratico**:
   - Configura/verifica lo script di avvio (`.bat` su Windows o script equivalente sul sistema del notebook) e avvia `ChatterText_3_8.py` a rete spenta per verificare l'avvio e una generazione di prova.

## 3. Regole di interazione
- Chiedimi prima gli output dei comandi di diagnostica (percorsi sul notebook, contenuto della cartella di backup, eventuale `git status` o `python --version`) prima di modificare file critici.
- Usa comandi puliti e facili da incollare nella mia shell.
- Se compare un errore, diagnosticalo direttamente dall'output e proponi la correzione minima e mirata.
