//	berechnePrimzahlen

Obergrenze = 1000;

Feld Sieb 1001(Byte)
Feld Primzahlen 500(Halfword)
Anzahl = 0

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

      
