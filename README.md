# zadatci_app

Provjera razumijevanja 1: 

Funkcija učitavanja podataka pripada ViewModelu jer je on zadužen za dohvaćanje podataka po MVVM obrascu. Također, funkcije obrade podataka ne pripadaju ekranu, već ViewModelu. ViewModel je također zadužen za funkcije upravljanja promjenama podataka i brisanja podataka. 

Provjera razumijevanja 2:

Kada bi StatistikaEkran stvorio novi ZadatciViewModel(ZadatakRepozitorij()), dobili bi novu, odvojenu instancu ViewModela, što znači da StatistikaEkran ne bi koristio isti ViewModel kao ZadatciEkran. To stvara problem jer promjene nastale na jednom ViewModelu ne bi bile automatski vidljive na drugom, budući da bi StatistikaEkran imala novi ViewModel sa novim podacima. Također, statistika ne bi nužno bila točna jer bi potencijalno pokazivala drugačije podatke.

Provjera razumijevanja 3:

ViewModel izlaže UnmodifiableListView umjesto obične liste kako bi spriječio vanjske dijelove aplikacije da direktno mijenjaju podatke. Kada se ne bi koristio UnmodifiableListView, moglo bi doći do težeg debugginga, izmjene podataka bez ViewModela što dovodi do većih problema kao otežani dio kontrole izmjena podataka kao i izostanak notifyListeners() naredbe, tako da može doći do ne osvježavanja podataka.

Provjera razumijevanja 4: 

Ako u metodi promijeniZavrsen() izostavimo notifyListeners(), ekran se neće automatski osvježiti nakon promjene statusa zadatka. To znači da kada kliknemo na promjenu je li zadatak završen, nećemo vidjeti da je on označen/odznačen, iako je funkcija odrađena. Međutim, ako odemo u statistiku, možemo primjetiti da je broj završenih zadataka promjenjen (funkcija se pravilno izvršila).

Mate Marić, Windows 11 Pro Flutter verzija: 3.47.7 Dart verzija: 3.13.5