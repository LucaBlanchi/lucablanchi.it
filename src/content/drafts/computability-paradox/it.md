Un numero reale è detto calcolabile se esiste un algoritmo che lo può calcolare fino a una precisione arbitraria.\
&#x20;Siccome gli algoritmi sono numerabili (ad esempio si possono elencare i programmi in C in ordine lessicografico), anche i numeri calcolabili sono di cardinalità infinita numerabile.

Possiamo quindi elencare in ordine tutti i numeri calcolabili nello stesso ordine in cui compaiono nella lista degli algoritmi, assegnando a ciascun numero il primo algoritmo che lo calcola.\
&#x20;\
&#x20;Data la lista dei numeri calcolabili, possiamo costruire un nuovo numero con l’argomento diagonale di Cantor: il nuovo numero sarà 0 seguito da decimali ottenuti modificando l’n-esima cifra dell’n-esimo numero calcolabile, ad esempio sommando 1 (e convertendo i 9 in 0).\
&#x20;\
&#x20;Questo numero sarà quindi non calcolabile, in quanto diverso dalla lista di tutti i numeri calcolabili.\
&#x20;Ma abbiamo apparentemente un algoritmo per calcolarlo. Questo costituisce il paradosso.\
&#x20;\
&#x20;Il trucco consiste nel fatto che la lista dei numeri calcolabili ordinata - sebbene esista - non si può costruire algoritmicamente per problemi di indecidibilità sulla terminazione degli algoritmi (halting problem).

In effetti, questo argomento si dovrebbe poter invertire per dimostrare l’indecidibilità dell’halting problem, al fine di evitare assurdi.
