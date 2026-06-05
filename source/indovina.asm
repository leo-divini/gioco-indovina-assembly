.MODEL SMALL
.STACK 100h
; Formato attributo: 0xSFONDO_TESTO
; bit 7 : lampeggio (0=no 1=si)
; bit 6-4 : colore sfondo (0-7)
; bit 3 : intensita testo (0=normale 1=chiaro)
; bit 2-0 : colore testo (0-7)
;
; Colori disponibili:
; 0=Nero 1=Blu 2=Verde 3=Ciano
; 4=Rosso 5=Magenta 6=Marrone/Giallo 7=Bianco
; 2Ah = sfondo Verde scuro + testo Verde chiaro
; 4Eh = sfondo Rosso scuro + testo Giallo
.DATA
COLOR_ATTR db 4Eh ; <--
titolo db 13,10, '___ INDOVINA I NUMERI ___',13,10,'$'
m1 db '_1_ Gioca facile_________',13,10,'$'
m2 db '_2_ Gioca medio__________',13,10,'$'
m3 db '_3_ Regole_______________',13,10,'$'
m4 db '_4_ Esci_________________',13,10,'$'
ask db '_Scelta: $'
rulesT db 13,10, '___ REGOLE ___',13,10,'$'
r1 db 'Facile: indovina 1 cifra da 0 a 9.',13,10,'$'
r2 db 'Medio : indovina 2 cifre, esempio 27.',13,10,'$'
r3 db 30, ' = troppo basso, ',31,' = troppo alto.',13,10,'$'
pressMsg db 13,10, 'Premi un tasto...$'
hdrEasy db 13,10, '___ FACILE ___ indovina 1 cifra (0-9)',13,10,13,10,'$'
hdrMed db 13,10, '___ MEDIO ____ indovina 2 cifre (00-99)',13,10,13,10,'$'
promptE db 'Cifra: $'
promptM db 'Numero: $'
fbLow db ' ',30,' troppo basso',13,10,'$'
fbHigh db ' ',31,' troppo alto',13,10,'$'
fbEq db ' = $'
msgWin db 13,10,'*** VITTORIA! *** Tentativi: $'
msgWinNL db 13,10,'$'
errMenu db 13,10,'Scelta non valida!',13,10,'$'
errInput db ' <- solo cifre 0-9!',13,'$'
s1 db '0' ; cifra segreta 1 (facile) o cifra 1 del numero segreto (medio)
s2 db '0' ; cifra 2 del numero segreto (medio)
g1 db ? ; cifra indovinata 1 (facile) o cifra 1 del numero indovinato (medio)
g2 db ? ; cifra indovinata 2 del numero indovinato (medio)
tries dw 0 ; numero tentativi
seed db 0 ; seme per generatore di numeri casuali
.CODE ;sezione codice
main PROC ; punto di ingresso
mov ax, @data ; inizializza segmento dati
mov ds, ax ; Serve per poter accedere alle variabili e stringhe definite nella sezione .DATA usando i loro nomi simbolici
call Cls ; primo Cls applica subito il colore
menu:
call Cls
lea dx, titolo
call Print
lea dx, m1
call Print
lea dx, m2
call Print
lea dx, m3
call Print
lea dx, m4
call Print
lea dx, ask
call Print
call ReadKeyEcho
cmp al, '1'
je doEasy
cmp al, '2'
je doMed
cmp al, '3'
je doRules
cmp al, '4'
je fine
lea dx, errMenu
call Print
call PauseKey
jmp menu
doEasy:
call EasyMode
jmp menu
doMed:
call MedMode
jmp menu
doRules:
call ShowRules
jmp menu
fine:
mov ah, 4Ch
int 21h
main ENDP
; MODALITA FACILE
EasyMode PROC
mov tries, 0
call MakeRandom1
call Cls
lea dx, hdrEasy
call Print
easyLoop:
lea dx, promptE
call Print
call ReadDigitEcho
cmp al, 0FFh
je easyBad
mov g1, al
inc tries
cmp al, s1
je easyWin
jb easyLow
lea dx, fbHigh
call Print
jmp easyLoop
easyLow:
lea dx, fbLow
call Print
jmp easyLoop
easyBad:
call Beep
lea dx, errInput
call Print
jmp easyLoop
easyWin:
lea dx, fbEq
call Print
call WinScreen
ret
EasyMode ENDP
; MODALITA MEDIA
MedMode PROC
mov tries, 0
call MakeRandom2
call Cls
lea dx, hdrMed
call Print
medLoop:
lea dx, promptM
call Print
call ReadDigitEcho
cmp al, 0FFh
je medBad
mov g1, al
call ReadDigitEcho
cmp al, 0FFh
je medBad
mov g2, al
inc tries
mov dl, ' '
call PrintChar
mov al, g1
cmp al, s1
je med1Eq
jb med1Low
mov dl, 31
call PrintChar
jmp med2Check
med1Low:
mov dl, 30
call PrintChar
jmp med2Check
med1Eq:
mov dl, '='
call PrintChar
med2Check:
mov al, g2
cmp al, s2
je med2Eq
jb med2Low
mov dl, 31
call PrintChar
jmp medAfterFb
med2Low:
mov dl, 30
call PrintChar
jmp medAfterFb
med2Eq:
mov dl, '='
call PrintChar
medAfterFb:
mov dl, 13
call PrintChar
mov dl, 10
call PrintChar
mov al, g1
cmp al, s1
jne medLoop
mov al, g2
cmp al, s2
jne medLoop
call WinScreen
ret
medBad:
call Beep
lea dx, errInput
call Print
jmp medLoop
MedMode ENDP
; REGOLE
ShowRules PROC
call Cls
lea dx, rulesT
call Print
lea dx, r1
call Print
lea dx, r2
call Print
lea dx, r3
call Print
call PauseKey
ret
ShowRules ENDP
; SCHERMATA VITTORIA
WinScreen PROC
call Beep
lea dx, msgWin
call Print
call PrintTries
lea dx, msgWinNL
call Print
call PauseKey
ret
WinScreen ENDP
; RANDOM 1 CIFRA
MakeRandom1 PROC
mov ah, 2Ch
int 21h
mov al, dl
xor al, dh
xor al, seed
xor ah, ah
mov bl, 10
div bl
add ah, '0'
mov s1, ah
inc seed
ret
MakeRandom1 ENDP
; RANDOM 2 CIFRE
MakeRandom2 PROC
mov ah, 2Ch
int 21h
mov al, dl
xor al, dh
xor al, seed
xor ah, ah
mov bl, 10
div bl
add ah, '0'
mov s1, ah
inc seed
mov ah, 2Ch
int 21h
mov al, dh
xor al, dl
xor al, seed
xor ah, ah
mov bl, 10
div bl
add ah, '0'
mov s2, ah
inc seed
ret
MakeRandom2 ENDP
; LEGGI CIFRA CON ECHO MANUALE
; Ritorna al = '0'-'9', oppure 0FFh se non valido
ReadDigitEcho PROC
rdLoop:
mov ah, 08h
int 21h
cmp al, 0 ; tasto esteso: consuma scan code e riprova
jne rdNotExt
mov ah, 08h
int 21h
jmp rdLoop
rdNotExt:
cmp al, 13 ; ignora Invio
je rdLoop
cmp al, '0' ; valida prima di fare echo
jb rdInvalid
cmp al, '9'
ja rdInvalid
mov dl, al ; echo manuale solo se valido
push ax
mov ah, 02h
int 21h
pop ax
ret
rdInvalid:
mov al, 0FFh
ret
ReadDigitEcho ENDP
; LETTURA TASTO MENU
ReadKeyEcho PROC
rkLoop:
mov ah, 08h
int 21h
cmp al, 0
jne rkNotExt
mov ah, 08h
int 21h
jmp rkLoop
rkNotExt:
cmp al, 13
je rkLoop
mov dl, al
push ax
mov ah, 02h
int 21h
pop ax
ret
ReadKeyEcho ENDP
; STAMPA STRINGA ($-terminata)
Print PROC
mov ah, 09h
int 21h
ret
Print ENDP
; STAMPA CARATTERE (DL)
PrintChar PROC
mov ah, 02h
int 21h
ret
PrintChar ENDP
; PAUSA — attende tasto
PauseKey PROC
lea dx, pressMsg
call Print
pkWait:
mov ah, 08h
int 21h
cmp al, 0
jne pkDone
mov ah, 08h
int 21h
jmp pkWait
pkDone:
ret
PauseKey ENDP
; BEEP — PC speaker hardware ~1000 Hz ~150ms
Beep PROC
push ax
push bx
push cx
push dx
mov al, 0B6h ; PIT 8253: timer 2, mode 3 (square wave), binary
out 43h, al
mov ax, 04A9h ; divisore: 1193180 / 1193 = ~1000 Hz
out 42h, al ; byte basso
mov al, ah
out 42h, al ; byte alto
in al, 61h ; porta 61h: accendi speaker (bit 0 e 1)
or al, 03h
out 61h, al
mov cx, 0FFFFh ; ritardo ~150ms
bDelay:
push cx
mov cx, 05h
bInner:
loop bInner
pop cx
loop bDelay
in al, 61h ; spegni speaker
and al, 0FCh
out 61h, al
pop dx
pop cx
pop bx
pop ax
ret
Beep ENDP
; PULISCI SCHERMO con colore da COLOR_ATTR
; INT 10h/06h: AH=06 AL=0(tutto) BH=attributo CX=angolo-alto DX=angolo-basso
Cls PROC
push ax
push bx
push cx
push dx
mov ah, 06h
mov al, 0 ; 0 = pulisci tutto lo schermo
mov bh, COLOR_ATTR ; attributo colore letto dalla variabile
mov cx, 0000h ; riga 0, colonna 0
mov dx, 184Fh ; riga 24, colonna 79
int 10h
; Riposiziona cursore in alto a sinistra
mov ah, 02h
mov bh, 00h
mov dx, 0000h
int 10h
; Imposta attributo corrente del cursore via INT 10h/09h
; cosi i caratteri stampati dopo usano il colore giusto
mov ah, 09h
mov al, ' '
mov bh, 00h
mov bl, COLOR_ATTR
mov cx, 2000h ; 80x25 = 2000 celle
int 10h
; Ritorna cursore in alto a sinistra (INT 10h/09h non muove il cursore)
mov ah, 02h
mov bh, 00h
mov dx, 0000h
int 10h
pop dx
pop cx
pop bx
pop ax
ret
Cls ENDP
; STAMPA NUMERO TENTATIVI (divisioni successive per 10)
PrintTries PROC
push ax
push bx
push cx
push dx
mov ax, tries
mov bx, 10
xor cx, cx
pt1: ; estrai cifre sullo stack (ordine inverso)
xor dx, dx
div bx
push dx
inc cx
cmp ax, 0
jne pt1
pt2: ; stampa in ordine corretto (LIFO)
pop dx
add dl, '0'
mov ah, 02h
int 21h
loop pt2
pop dx
pop cx
pop bx
pop ax
ret
PrintTries ENDP
END main
