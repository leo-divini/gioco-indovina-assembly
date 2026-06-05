# Gioco Indovina in Assembly

Videogioco logico sviluppato in Assembly 8086 per ambiente DOS, eseguibile tramite DOSBox. Il programma genera un numero segreto casuale e guida il giocatore con feedback visivi: troppo basso o troppo alto.

Sono presenti due modalita':

- Facile: 1 cifra, da 0 a 9.
- Medio: 2 cifre, da 00 a 99.

Il codice lavora direttamente con registri CPU, interrupt DOS/BIOS, stack e PC speaker hardware, senza librerie esterne.

## Materiale principale per Unica

Questi file sono nel root della cartella per corrispondere al materiale caricato su Unica:

- `Relazione_assembly.pdf`: relazione completa.
- `Presentazione_assembly.pdf`: presentazione del progetto.
- `Codice_sorgente_asm.pdf`: codice sorgente in formato PDF.

## Struttura

- `source/indovina.asm`: sorgente Assembly testuale estratto dal documento originale.
- `old/`: materiali originali di lavoro, inclusi documento, presentazione e una copia del sorgente in formato documento compresso con estensione `.asm`.

Nota: `old/indovina.asm` non e' un file Assembly puro; e' un documento OpenDocument compresso. Per leggere o compilare il sorgente usare `source/indovina.asm`.

## Esecuzione

Ambiente consigliato:

- DOSBox.
- TASM/TLINK o toolchain equivalente per Assembly 8086 DOS.

Flusso tipico:

```bat
tasm indovina.asm
tlink indovina.obj
indovina.exe
```

## Descrizione per Unica

"Indovina i Numeri" e' un videogioco logico sviluppato in linguaggio Assembly 8086 per ambiente DOS, eseguito tramite DOSBox. Il programma genera un numero segreto casuale e guida il giocatore tramite feedback visivi, indicando quando il numero inserito e' troppo basso o troppo alto. Sono presenti due modalita': Facile, con 1 cifra da 0 a 9, e Media, con 2 cifre da 00 a 99. Il codice gestisce direttamente registri CPU, interrupt DOS/BIOS, stack e PC speaker hardware, senza librerie esterne.

## Motivo della scelta

Ho scelto questo progetto per approfondire il funzionamento reale del processore, lavorando a basso livello con registri, stack e interrupt. Programmare in Assembly 8086 mi ha permesso di capire concretamente come il software interagisce con l'hardware, cosa che nessun linguaggio ad alto livello mostra in modo diretto. E' stato stimolante affrontare problemi come la generazione pseudo-casuale, la gestione dell'input con echo manuale e il controllo del PC speaker tramite il PIT 8253.

## Competenze emerse

Lavorare in Assembly 8086 ha richiesto rigore logico, attenzione ai dettagli e capacita' di problem solving a basso livello. Ho imparato a leggere documentazione tecnica, a debuggare il codice istruzione per istruzione e a collaborare in gruppo dividendo le parti teoriche da quelle pratiche. Il progetto mi ha anche insegnato a testare in ambienti emulati come DOSBox per lavorare in sicurezza senza rischiare il sistema reale.

