Ci poniamo il problema di codificare mosse, posizioni, partite, e
alberi o grafi di partite di scacchi, curando in primo luogo
l'efficienza di storage, e secondariamente semplicità e velocità
di lettura.

Seguono alcune considerazioni.

## Partite come sequenze di mosse

Una partita può essere codificata tramite la sequenza delle singole
posizioni; è anche però possibile riportare solamente l'elenco
delle singole mosse, in modo che la partita e le posizioni che la
compongono possano essere ricostruite. Una codifica efficiente per
le mosse diventa una codifica efficiente per le partite.

## Encoding di mosse

### Encoding mosse con partenza e destinazione

Notiamo che possiamo definire una mossa come il pezzo da muovere, o
forse meglio la sua casella, e la casella di destinazione; questo è
vero notando che l'arrocco può essere codificato muovendo il re di
2 caselle, fino alla sua destinazione, rendendo ovvio come la torre
debba seguire. Naturalmente selezionando una delle 64 caselle,
individuata con 6 bit, in partenza, e una in arrivo, individueremo
una qualsiasi mossa con 12 bit.

Una seconda osservazione importante è che molte mosse sono
illegali; in particolare, il re avrà sempre una moltitudine di
mosse illegali. Queste possono essere usate per rappresentare stati
più particolari di una mossa standard, in particolare una resa o
una patta.

Possiamo per esempio indicare una patta con la cattura di un re da
parte dell'altro re. Possiamo invece muovere il re in un corner
inaccessibile, per indicare la resa del giocatore con il colore
della casella di destinazione, dato che ci sarà sempre un tale
corner illegale.

Un altro uso creativo delle mosse illegali è la promozione di
pedone: possiamo indicare solo la colonna di destinazione, e
utilizzare la traversa 1, 2, 3, 4 per il bianco, e 8, 7, 6, 5 per il
nero, per indicare una promozione rispettivamente a regina, torre,
alfiere, cavallo.

Possiamo rendere l'encoding più efficiente se sappiamo di chi è
il turno: possiamo elencare i pezzi del giocatore di turno in
ordine lessicografico e selezionarne uno usando 4 bit, massimo 16
pezzi, e usare 6 bit per la casella di destinazione.

Questo garantisce di individuare una mossa con 10 bit, 11 se si
vuole specificare il giocatore, e di conseguenza di codificare una
partita con 10 bit per semi-mossa: per una partita di 40 mosse
basteranno 100 byte.

### Encoding mosse tramite enumerazione

Un peso inferiore si può ottenere se, invece di utilizzare 4 bit
per individuare un pezzo, se ne allocano dinamicamente tanti quanti
sono necessari per individuare uno dei pezzi presenti nella
scacchiera con mosse valide. Per esempio, se solo 8 pezzi possono
muoversi, decreteremo che solo i primi 3 bit individueranno il
pezzo, individuando una mossa con 9 bit. Una mossa obbligata peserà
7 bit.

Proseguendo in questa direzione, ordiniamo in ordine lessicografico
anche le possibili mosse che un pezzo può fare dopo essere stato
individuato, allocando dinamicamente i bit necessari, aggiungendo 3
mosse per patta e rese, e aggiungendo mosse per le diverse
promozioni di pedone. Il numero massimo di mosse per un pezzo è 27,
per una regina centralizzata, per cui saranno necessari al massimo 5
bit.

Una mossa, sapendo chi è di turno, sarà rappresentata quindi al
massimo da 9 bit: 4 per scegliere il pezzo, 5 per muovere. Nel caso
minimo, una mossa obbligata, non servono bit per individuare il
pezzo, e useremo solo 2 bit per fare la mossa, o scegliere una patta
o una resa.

Questi due accorgimenti riducono lo spazio occupato dalla codifica,
ma richiedono di leggere la posizione attuale per poter decodificare
il pezzo selezionato, per il quale vanno calcolate tutte le mosse
possibili, a meno di non voler escludere i pezzi che non possono
muovere, e la mossa eseguita.

Seguendo questa pista, possiamo calcolare tutte le mosse possibili
in una posizione, elencarle in ordine lessicografico dopo aver
elencato i pezzi in ordine lessicografico, e aggiungere patta e
rese. Possiamo poi allocare i soli bit necessari a coprire le mosse
disponibili. Un miglioramento in termini di storage si può ottenere
solo in termini di media se si introduce il concetto di mossa più
plausibile di altre, o per le partite con una codifica che non sia
mossa per mossa.

### Encoding mosse geometricamente ammesse [13 Giugno]

Una via di mezzo sarebbe considerare solo le mosse geometricamente
ammesse in base alla tipologia del pezzo e alla posizione nella
board, ignorando gli altri pezzi in gioco e le regole scacchistiche.

Ad esempio, una regina avrà al più 27 posizioni in cui muovere se è
centralizzata. Questo è più semplice che calcolare le mosse ammesse,
che richiede un engine di scacchi e considerazioni su ostruzioni da
parte degli altri pezzi della scacchiera, oltre che sugli scacchi.

Potremmo dunque scegliere il pezzo da muovere con al più 4 bit, e
poi la mossa geometricamente sensata con al più 5 bit, ottenendo un
encoding discretamente pulito fino a 9 bit.

Possiamo però anche enumerare tutte le azioni geometricamente
plausibili enumerando i pezzi in ordine lessicografico, ed
enumerando poi per ciascuno le mosse geometricamente plausibili in
base a tipologia e posizione, considerando rese e pareggi come
azioni extra.

In questo modo otteniamo un encoding che non richiede un completo
engine scacchistico per la codifica e decodifica, e che nella
maggior parte dei casi riesce a comprimere la mossa in 1 byte o
meno, richiedendo 9 bit solo in rari casi: quelli in cui le mosse
geometricamente plausibili sono più di 255, o 252 per lasciare
spazio alle mosse speciali, sostanzialmente casi con molte
promozioni a regine.

## Encoding di posizioni

### Encoding combinatorio di una posizione legale

Possiamo codificare una posizione legale nel modo che segue.

- 1 bit allocato per determinare il giocatore di turno.
- 6 bit + 6 bit per le posizioni dei re.

Dopodiché, osserviamo che un giocatore avrà 15 altri pezzi, di 6
tipologie: pedone, cavallo, alfiere, torre, regina, o pezzo
catturato, in varie configurazioni, considerando anche la promozione
di pedone. Al fine di fare leva sulla fungibilità di pezzi
equivalenti, utilizziamo dei bit per determinare la configurazione
con la tecnica combinatoria delle stelle e barre:
`****|***|***|*||****`. Le combinazioni totali sono
`20!/(15!*5!)`, e richiedono 14 bit per giocatore per
essere rappresentate, con algoritmi standard di decodifica.

Per ciascuno dei pezzi non catturati, possiamo individuare la
posizione con 6 bit, selezionandoli nell'ordine delle categorie
selezionate allo step precedente. Essendo però pezzi della stessa
tipologia fungibili, possiamo migliorare l'efficienza allocando solo
i bit necessari a individuare l'n-upla tra le caselle rimaste disponibili, decodificandolo con
algoritmi standard come il combinadic. Possiamo in realtà anche comprimere
questa sequenza di numeri con metodo mixed radix per leakare bit per
ciascuna tupla.

Possiamo infine allocare i bit necessari a individuare quali
arrocchi plausibili sono possibili, fino a 4 bit, e quali
en-passant plausibili sono possibili, fino a 3 bit, per coprire
fino a 6 casi.

Il caso ottimo è con solo 2 re, e occupa
`1 + 6 + 6 + 14 + 14 = 41 bit`. Secondo ChatGPT: worst
case 189 bit, starting case 175 bit.

Se si vuole una dimensione fissa, è possibile
`1 + 4 + 3` bit per turno, arrocco, en passant,
`14 + 14` per la configurazione dei pezzi,
`6 + 6` per la posizione dei re, `6*30` per
le posizioni dei pezzi, per un totale di 228; oppure allocare 189
bit sprecando quelli non necessari in coda.

### Encoding di posizioni illegali

Per posizioni con combinazioni di pezzi illegali, possiamo applicare
una strategia simile. Assumendo comunque 2 re, possiamo determinare
la combinazione di pezzi di entrambi i giocatori come scelta di 62
pezzi di 11 tipologie, cioè 5 pezzi bianchi, 5 neri, catturati.
Possiamo poi determinare la posizione delle n-uple, e aggiungere bit
per turno, arrocco, en-passant. Secondo ChatGPT: worst case 249 bit,
starting case 186 bit.

### Second take su encoding di posizioni pseudo-legali [13 Giugno]

Abbiamo effettivamente suddiviso il problema dell'encoding di una
posizione in encoding metadati + encoding dello stato della board.

Per i metadati turno, arrocco, en-passant, abbiamo visto che
bastano da 1 a 8 bit di informazione per l'encoding.

Per lo stato della board, il metodo trattato sopra si divide
concettualmente in determinazione della tipologia dei pezzi nella
scacchiera, e posizionamento che sfrutta la fungibilità tramite
combinadic.

In effetti non c'è motivo di posizionare i re subito: è logicamente
e praticamente meglio relegarlo alla fase successiva in cui vengono
individuate tutte le posizioni.

La maggior parte dell'ottimizzazione che possiamo ancora ottenere
rimane nella fase di determinazione della tipologia dei pezzi: il
metodo stars and bars permette configurazioni illegali, come 15
regine. Se consideriamo che ciascun giocatore abbia al più otto
pedoni, e che rispetto al numero di partenza di 2 torri, 2 alfieri,
2 cavalli, 1 regina, se ne possano avere in eccesso solo se mancano
almeno quei pedoni, per promozione, risultano molte meno
configurazioni legali.

Potremmo enumerare solo quelle configurazioni, alla peggio con
delle lookup table precalcolate, ma sarebbe carino trovare un
encoding pulito per questa tranche, risparmiando dei bit.

Dopodiché, nella fase di posizionamento dei pezzi, è opportuna come
ulteriore ottimizzazione il posizionare subito i pedoni,
considerando che solo 48 caselle possono avere dei pedoni, non la
prima e ultima traversa.

Sono possibili altre ottimizzazioni come mixed radix tra
metadati-tipologia-posizionamento, e notare che alcune
configurazioni di pezzi sono impossibili. Ad esempio, sono
impossibili pedoni in `a2`, `a3`,
`b2`; sono impossibili impedonature senza catture.

Con sufficienti ottimizzazioni di questo tipo si dovrebbe
raggiungere uno starting case a circa 153 bit, un best case a 27
bit, e un worst case intorno ai 185 bit, e potenzialmente anche
garantire 23 byte o meno per posizione.
