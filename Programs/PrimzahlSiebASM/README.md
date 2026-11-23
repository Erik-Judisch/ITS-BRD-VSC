Ziel ist die Ermittlung aller Primzahlen im Intervall von 2 bis 1000 mithilfe des Siebes des Eratosthenes.
Die ermittelten Primzahlen sollen anschließend in einem separaten Speicherbereich abgelegt werden.

Aufbau des Programms
Das Programm wird in drei Teilbereiche unterteilt:

-Initialisierung: Alle Zahlen von 2 bis 1000 werden zunächst als mögliche Primzahlen markiert.
-Sieb: Die Vielfachen der ermittelten Primzahlen werden, beginnend bei ihrem jeweiligen Quadrat,
 herausgestrichen. Der Vorgang endet, sobald das Quadrat des Primzahlkandidaten größer als 1000 ist.
-Abspeichern: Die verbliebenen Primzahlen werden in einem zweiten Feld abgespeichert.

Aufbau des Speichers

- Sieb: 1001 Feldelemente vom Typ `boolean` (1 Byte pro Element in Assembler). Der Feldindex entspricht der natürlichen Zahl.
- Primzahlen: 500 Feldelemente vom Typ Halfword (2 Byte pro Element). Gespeichert werden die ermittelten Primzahlen.

Der Speicherbedarf beider Felder beträgt insgesamt 2001 Byte.

Erwartetes Ergebnis

Die Priemzahlen von 3-1000 abgespeichert in einem "Feld" und die Anzahl der Priemzahlen als Variable.