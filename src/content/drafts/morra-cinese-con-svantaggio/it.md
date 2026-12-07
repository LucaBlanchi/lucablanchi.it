Consideriamo il gioco della morra cinese, dove in caso di pareggio
la partita prosegue con nuovi lanci finché non viene decretato un
vincitore. Introduciamo una variante: uno dei due giocatori
(“giocatore B”) non può tirare forbici. La domanda è: quanto è
svantaggiato?

Notiamo che:

- se A gioca carta, B pareggia con carta e perde con sasso
- se A gioca forbici, B perde con carta e vince con sasso (la partita finisce sicuramente)

Se A giocasse sasso, B vincerebbe con carta e pareggerebbe con
sasso, una situazione strettamente sconveniente per A rispetto il
giocare carta.

Quello che segue, è che ogni partita razionale si svolge così: una
successione di pareggi carta carta (potenzialmente vuota) seguita
da uno dei seguenti due casi:

- A gioca carta e B gioca sasso, A vince
- A gioca forbici e B gioca carta, A vince
- A gioca forbici e B gioca sasso, B vince

Si può sostanzialmente pensare alla partita come a una successione
di turni carta-carta, che sarà interrotta a un certo punto da uno
dei due giocatori. Se e solo se entrambi interrompono nello stesso
momento, vince B, altrimenti vince A.

In maniera equivalente, possiamo dire che A decide un turno in cui
giocare forbici. Se B indovina questo turno giocando sasso, vince.
Altrimenti, se gioca sasso troppo presto o gioca carta al turno in
cui A cambia simbolo, perde.

Il problema si rivela quindi equivalente a “A sceglie un intero
positivo, B vince se e solo se lo indovina”. La domanda rimane:
quanto è svantaggiato B?

A ha strategie arbitrariamente buone: scegliendo un intero N
idealmente grande, se sceglie il suo numero (che corrisponde nel
problema iniziale al turno in cui giocare forbici) casualmente con
distribuzione uniforme tra 1 e N, la probabilità di vittoria di B
sarà al più 1/N. Infatti non importa quale strategia B adotti, se
sceglie un numero &lt;= N avrà probabilità 1/N di vincere, e con
numeri &gt; N perderà sicuramente.

D’altro canto, A non può avere probabilità pari a 1 di vittoria con
alcuna strategia. Infatti B può scegliere il suo numero secondo una
distribuzione geometrica (ad esempio), che associa a ciascun intero
positivo una probabilità positiva di essere scelto. Non importa
quale numero scelga A e come: la probabilità che venga indovinato
da B non sarà mai 0.

Questo dovrebbe seguire dal fatto che gli interi positivi, essendo
numerabili, non ammettono una distribuzione di probabilità uniforme,
quindi “A non può scegliere a caso”.

Quindi, quanto è svantaggiato B? Molto. A ha una torre infinita di
strategie arbitrariamente buone. Però non c’è una strategia
migliore di tutte le altre, dunque B avrò sempre una chance di
vittoria.
