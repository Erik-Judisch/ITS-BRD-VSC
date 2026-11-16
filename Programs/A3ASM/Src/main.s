;************************************************
;* Beginn der globalen Daten *
;************************************************
                   AREA MyData, DATA, align = 2
Base
VariableA          DCW 0x1234
VariableB          DCW 0x4711

VariableC          DCD  0

MeinHalbwortFeld   DCW 0x22 , 0x3e , -52, 78 , 0x27 , 0x45

MeinWortFeld       DCD 0x12345678 , 0x9dca5986
                   DCD -872415232 , 1308622848
                   DCD 0x27000000
                   DCD 0x45000000

MeinTextFeld       DCB "ABab0123",0

                   EXPORT VariableA
                   EXPORT VariableB
                   EXPORT VariableC
                   EXPORT MeinHalbwortFeld
                   EXPORT MeinWortFeld
                   EXPORT MeinTextFeld

;***********************************************
;* Beginn des Programms *
;************************************************
    AREA |.text|, CODE, READONLY, ALIGN = 3
; ----- S t a r t des Hauptprogramms -----
                EXPORT main
                EXTERN initITSboard
main            PROC
                bl    initITSboard                 ; HW Initialisieren

; Laden von Konstanten in Register
;Anw-01 & Anw-02 schreibt jeweils in R0 & R1 zwei wertde.
                mov   r0,#0x12                      ; Anw-01
                mov   r1,#-128                      ; Anw-02
;Anw-03 lädt in R2 die Speicherposition "=0x12345678" ???
                ldr   r2,=0x12345678                ; Anw-03

; Zugriff auf Variable
;Anw-04 lädt in R0 die Speicherposition der Variable "=VariableA"
                ldr   r0,=VariableA                 ; Anw-04
;Anw-05 lädt in R1 ein 2 Byte (Startposition posotion VarialbeA)
                ldrh  r1,[r0]                       ; Anw-05
;Anw-06 Lädt in R2 den wert der hinter der posiotion R0 abgelegt ist.
                ldr   r2,[r0]                       ; Anw-06
;der inhalt von R2 wird in VariableC gespeichert.
                str   r2,[r0,#VariableC-VariableA]  ; Anw-07

; Zugriff auf Felder (Speicherzellen)
;R0 = Speicherposition von MeinHalbwortFeld.
                ldr   r0,=MeinHalbwortFeld          ; Anw-08
;R1 = die ersten Beiden Byte von von Speicherposition R0.
                ldrh  r1,[r0]                       ; Anw-09
;R2 = das Dritte und Vierte Byte von Speicherposition R0.
                ldrh  r2,[r0,#2]                    ; Anw-10
;R3 = Dezimal 10
                mov   r3,#10                        ; Anw-11
;in R4 wird der inhalt von position R0 + 10 abgelegt 2Byte.
                ldrh  r4,[r0,r3]                    ; Anw-12

;R5 = inhalt der position R0 + 2Byte und R0 = (R0 + 2)
                ldrh  r5,[r0,#2]!                   ; Anw-13
;R6 = inhalt der position R0 + 2Byte und R0 = (R0 + 2)
                ldrh  r6,[r0,#2]!                   ; Anw-14
;der wert in R6 2Byte wird in der position (R0 + 2) gespeichert.
                strh  r6,[r0,#2]!                   ; Anw-15

; Addition und Subtraktion von unsigned / signed Integer-Werten
;R0 = Speicherposition von MeinHalbwortFeld.
                ldr  r0,=MeinWortFeld               ; Anw-16
;r1 = 4Byte der position R0.
                ldr  r1,[r0]                        ; Anw-17
;R2 = 4Byte der position (R0 +4)
                ldr  r2,[r0,#4]                     ; Anw-18
;R3 = werte aus speicherposition R1 und R2 addiert.
                adds r3,r1,r2                       ; Anw-19

;R4 = der inhatt 4Byte der Speicherposition (R0 + 8)
                ldr  r4,[r0,#8]                     ; Anw-20
;R5 = der inhatt 4Byte der Speicherposition (R0 + 12)
                ldr  r5,[r0,#12]                    ; Anw-21
;R6 = der der wert der Subtraierten Werte aus Speicherposition R4 und R5.
                subs r6,r4,r5                       ; Anw-22

                ldr  r7,[r0,#16]                    ; Anw-23
;R7 = die speicherposition von (R0 +16)
                ldr  r8,[r0,#20]                    ; Anw-24
;R9 = der wert R7 und R8 subtraiert.
                subs r9,r7,r8                       ; Anw-25

forever         b   forever                         ; Anw-26
                ENDP
                END