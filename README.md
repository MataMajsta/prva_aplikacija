# zadatci_app

Provjera razumijevanja 1:

Polja modela su nepromjenjiva zbog toga što im se vrijednosti dodjeljuju prilikom kreiranja objekta i kasnije se ne mogu mijenjati (korištenje ključne riječi final). 
U slučaju da u JSON-u nedostaje polje naslov, došlo bi do greške (TypeError) zbog pokušaja parsiranja vrijednosti null u string (null as String). To se može riješiti postavljanjem vrijednosti varijable na nullable te zadavanjem defaultne vrijednosti u slučaju greške.

Provjera razumijevanja 2: 

Ako iznimku ne uhvatimo ni na jednom mjestu, Flutter dohvaća grešku, prekida program i javlja u konzoli "Unhandled exception". U ovom slučaju radi slično onome što smo dizajnirali, samo što radi defaultno Flutter ponašanje, dok u suprotnom mi možemo obraditi exception kako želimo.

Provjera razumijevanja 3:

Future se stvara u polju umjesto u metodi "build" tako da se ne mora ponovno dohvatati svaki put kada se poziva metoda "build". To se radi zato što se metoda "build" može pozvati jako puno puta tokom izvođenja aplikacije, pa je zbog performansi i stabilnosti bolje pozvati odvojeno. Tri stanja koja svaki zaslon s podacima mora imati su: učitavanje (u procesu čekanja dohvata podataka), uspjeh (nakon uspješnog dohvata podataka) i pogreška (nakon neuspjelog dohvata podataka).

PS: Zadaća 2 je kasno završena iako je na vrijeme postavljen link (zaboravljeno pushat na git...)

Mate Marić, Windows 11 Pro Flutter verzija: 3.47.7 Dart verzija: 3.13.5