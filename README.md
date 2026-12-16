# zadatci_app

Provjera razumijevanja 1: 

Always Free je besplatna instanca poslužitelja koju Oracle nudi za korištenje bez mjesečne naknade, dok god se poštuju ograničenja besplatnog paketa. Supabase Micro predstavlja veću količinu RAM-a koju nam dopušta koristiti, međutim to dolazi uz očekivanu naplatu (Nano - besplatna verzija, 0.5 GB RAM-a, Micro - oko 10$ mjesečno, 1 GB RAM-a). Odabirom Micro verzije Supabase neće funkcionirati bez da je plaćena naknada.

Provjera razumijevanja 2: 

Docker slika (image) je predložak prema kojem se izrađuje Docker kontejner, dok je Docker kontejner pokrenuta instanca Docker slike. Slika određuje konfiguraciju, biblioteke potrebne za pokretanje i slično, dok kontejner koristi resurse računala za pokretanje aplikacije, upravljanje podacima i slično. 

Provjera razumijevanja 3: 

Postgres je sustav za upravljanje relacijskom bazom podataka, slično kao MySQL. Služi za kreiranje tablica, upravljanje redaka i stupaca tablica, povezivanje tablica i sigurnost baze. PostgREST omogućuje poludirektno pretvaranje Postgre baze podataka u REST API tako što omogućuje upravljanje bazom pomoću HTTP requestova. Auth je servis za autentifikaciju i upravljanje korisnicima koji služi za registraciju, prijavu korisnika, upravljanje sesijama i slično. Storage je sustav koji služi za pohranu podataka. Pohranjuje podatke (slike, tekst, dokumente...), razmjenu datoteka i upravljanje pristupom datotekama. Studio je grafičko sučelje koje se koristi za administraciju nad Supabaseom. Omogućuje lagano upravljanje svim djelovima projekta, datoteka i tablica. Gateway na portu 8000 je port koji je otvoren za komunikaciju aplikacije i Supabase servisa. On prima zahtjeve i usmjerava, provjerava ključeve i olakšava upravljanje.

Provjera razumijevanja 4: 

Ako u Supabase SQL skripti nema politike „anon čita”, aplikacija ne bi mogla dohvatiti zadatke iz baze podataka. U našem slučaju, Supabase bi vratilo prazan popis bez greške, budući da Supabase ne javlja grešku o pristupu nego samo ne vraća retke kojima korisnik nema pristup (tj. vraća retke kojima ima pristup, to jeste nijedan), tako da bi aplikacija vjerojatno samo vratila prazan popis. 

Provjera razumijevanja 5: 

ViewModel mijenja lokalni popis tek nakon što izvor podataka uspješno izvrši operaciju kako bi aplikacija uvijek prikazivala točne i potvrđene podatke. Time spriječavamo da se korisniku ne prikazuju promjene koje nisu spremljene, lokalni podaci su jednaki pravom stanju baze čak i kad dođe do greške pri izmjeni te možemo samo korisniku ispisati poruku o grešci. Kada bi bilo obrnuto, a veza padne, korisnik bi vidio novi zadatak na zaslonu iako on zapravo nije spremljen u bazu podataka, što nije željeni rezultat u našem slučaju.

Provjera razumijevanja 6: 

Publishable ključ je javni ključ koji služi za povezivanje aplikacije sa Supabase projektom. Njega je sigurno stavljati u kod jer ne daje neograničen pristup svim podacima, nego samo omogućuje aplikaciji komunikaciju sa Supabase serverima. S druge strane, Secret ključ je ključ koji omogućuje potpuni pristup Supabase serverima. On se može iskoristiti za zaobilaženje RLS zaštite baze podataka, upravljanje bazom te postavkama iste. Objavljivanje Secret ključa bi kompromitiralo sigurnost čitavog sustava te se potencijalno mogao iskoristiti za maliciozne napade ili krađu podataka.