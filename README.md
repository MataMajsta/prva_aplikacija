# zadatci_app

Provjera razumijevanja 1: 

Build_runner je Dart-ov alat za automatsko generiranje koda/datoteka na temelju već postojećeg koda. Može generirati kod za dohvaćanje podataka iz baze, uređivanje podataka u bazi, određene provjere nad podacima i slično. Ako pokušamo izvesti program bez da ga izvedemo, datoteke koje planiramo koristiti neće biti generirane, što znači da ih ne možemo referencirati ni koristiti njihove funkcionalnosti. Također se poziva u slučaju da se te iste datoteke trebaju ažurirati, a ako ne ažuriramo, možemo imati zastarjele funkcionalnosti koje više nisu iskoristive. Prednost toga što se pogreška u imenu stupca otkriva pri prevođenju je u tome što olakšava bug-fixing, ne moramo ručno provjeravati, povećava sigurnost aplikacije i na vrijeme saznajemo za potencijalnu grešku. 

Provjera razumijevanja 2: 

Funkcija zamjeniSve() se nalazi u transakciji zbog cijelovitosti akcije. S obzirom da se više funkcija nalazi unutar transakcije, neće se dogoditi da se dio funkcija izvrši i promjeni podatke dok drugi dio se prekine radi greške ili prestanka rada. U ovom slučaju se podaci prvo brišu iz baze podataka, te se tek onda novi zadatci zapisuju u bazu. U šlučaju da ove funkcije nisu bile u transakciji, moglo bi se dogoditi da se podatci uspješno obrišu, a zatim pri upisivanju novih se dogodi greška tako da se dio podataka upisao, a dio ne, te bi u bazi bio samo dio podataka dok bi stari trajno nestali. Zbog toga sve stavljamo u transakciju, jer ako dođe do greške, onda se svaki dio transakcije poništava.

Provjera razumijevanja 3: 

PredmemoriraniIzvor prvo šalje izmjenu na mrežu, a tek nakon uspješnog odgovora sprema promjene u lokalnu bazu, tako da podaci koje korisnik vidi uvijek odgovaraju stanju u bazi na poslužitelju. To se radi s ciljem da korisnik vidi podatke kakvi se oni trenutno nalaze u bazi, za razliku od situacije kada bi prije odgovora promjenili podatke korisniku, ako promjena ne bi uspjela, korisniku bi se prikazalo kao da i jeste jer smo mu ažurirali podatke prije nego li smo dobili poruku o grešci/odgovor. Sličnim principom smo u ViewModelu ažurirali lokalne podatke tek nakon što smo dobili odgovor od izvora podataka iz istog razloga.

Provjera razumijevanja 4: 

Ako želimo da aplikacija radi i u offline modu, moramo mijenjati datoteke koje upravljaju dohvaćanjem i spremanjem podataka izvora koji se koriste kada nema mreže, dok izgled aplikacije i njezine funkcionalnosti bi trebale moći raditi nezavisno. To znači da moramo mijenjati datoteke poput zadatci_viewmodel, memorijski_izvor, lokalni_izvor i konfiguriranje datoteka poput baza.g.dart. S druge strane, datoteke poput forma_ekran, statistika_ekran i slično koje suže samo za prikaz ne moramo mjenjati jer one funkcioniraju na isti način, samo sa drugim podacima. Izuzetak ovom pravilu je izvor supabase_izvor, samo zato što je on svakako predviđen da radi u stanju kada ima mreže (podrazumijeva se da ima).

Provjera razumijevanja 5: 

Ako pokušamo pokrenuti aplikaciju van mreže bez da imamo kopiju baze, izbacit će se poruka o pogrešci. To je zato što smo definirali da nakon što dohvaćanje podataka neuspije, dohvaćaju se podaci iz lokalne kopije. Ako ni kopije nema, pozivamo funkciju rethrow koja ponovno samo vraća grešku.

Provjera razumijevanja 6: 

Odabrana tema je tema C. Migracija sheme (trebala je biti laka, zakomplicirao sam, izgubio se, al sad sam tu...). Što se tiče koji su slojevi dirani, dirana je svaka datoteka osim statistika_ekran i lokalno_test, tako da je diran svaki sloj osim onih par datoteka koji nisu imali nikakve veze sa ovim unaprijeđenjem. Provjereno je da radi pokretanjem aplikacije (screenshot u mapi dokazi) kao i pokretanje naredbe flutter analyze i flutter test. Isprobana je i verzija 1 prije izmjena kao i verzija 2 nakon izmjena.