Obergrenze = 1000;
Anzahl = 0

Feld Sieb 1001 indizes, Byte
Feld Primzahlen 500, indizes, Halfword


//	Feld Sieb prepariren 
    Feld Sieb[0] = 0
    Feld Sieb[1] = 0

    for (int i = 2; i <= Obergrenze; i++) {
        sieb[i] = 1;
    }

//	Sieb des Eratosthenes

    for (int p = 2; p * p <= Obergrenze; p++) {

    if sieb[p] == 1 {

       for (int j = p * p; j <= Obergrenze; j = j + p) {
	        sieb[j] = 0;
        }
    }

//  Abspeichern der Primzahlen

    for (int i = 2; i <= Obergrenze; i++) {

        if (sieb[i] == 1) {

            Feld Primzahlen[anzahl] = i;
            anzahl++;
        }
    }

      



      

        AREA SiebData, DATA, READWRITE

Sieb    SPACE 1001              ; Reserviert 1001 Byte im Speicher

Obergrenze EQU 1000             ; Konstante Obergrenze

        AREA |.text|, CODE, READONLY
        THUMB
        EXPORT main
        IMPORT initITSboard

main
        BL      initITSboard

        ; Registerbelegung:
        ; R0 = Obergrenze
        ; R1 = Startadresse des Siebs
        ; R2 = i
        ; R3 = p
        ; R4 = j
        ; R5 = p * p
        ; R6 = Hilfsvariable


       
        ; Feld Sieb vorbereiten
    
        MOV     R0, #Obergrenze
        LDR     R1, =Sieb

        MOV     R6, #0
        STRB    R6, [R1, #0]    ; Sieb[0] = 0
        STRB    R6, [R1, #1]    ; Sieb[1] = 0

        MOV     R2, #2          ; i = 2
        MOV     R6, #1

For_01

Until_01
        CMP     R2, R0          ; Vergleiche i mit Obergrenze
        BGT     endFor_01       ; Abbruch, wenn i > Obergrenze

DoFor_01
        STRB    R6, [R1, R2]    ; Sieb[i] = 1

Step_01
        ADD     R2, R2, #1      ; i++
        B       Until_01

endFor_01

 

        ;Sieb

        MOV     R3, #2          ; p = 2

For_02

        MUL     R5, R3, R3      ; Berechne p * p

Until_02
        CMP     R5, R0          ; Vergleiche p * p mit Obergrenze
        BGT     endFor_02       ; Abbruch, wenn p * p > Obergrenze

DoFor_02

if_01
        ; if (Sieb[p] == 1)

        LDRB    R6, [R1, R3]    ; Lade Sieb[p] in R6
        CMP     R6, #1          ; Ist Sieb[p] gleich 1?
        BNE     endIf_01        ; Wenn nicht, ueberspringe if-Block

then_01
        ; Vielfache herausstreichen

        MOV     R4, R5          ; j = p * p
        MOV     R6, #0

For_03

Until_03
        CMP     R4, R0          ; Vergleiche j mit Obergrenze
        BGT     endFor_03       ; Abbruch, wenn j > Obergrenze

DoFor_03
        STRB    R6, [R1, R4]    ; Sieb[j] = 0

Step_03
        ADD     R4, R4, R3      ; j = j + p
        B       Until_03

endFor_03

endIf_01

Step_02
        ADD     R3, R3, #1      ; p++
        B       For_02

endFor_02