# Moduł szkoleń — test ręczny

Przejdź kolejno przez poniższe kroki. Po każdym sprawdź opisany wynik. **Oczekiwany błąd oznacza poprawną blokadę** — zamknij komunikat i pozostaw poprzednią wartość.

Test obejmuje funkcje z `references/` dostępne w `Project/`. Szkolenie to pozycja katalogu, a **rejestracja szkolenia** to jego konkretna edycja z terminem i uczestnikami.

## 1. Przygotowanie

- Pracuj **wyłącznie w odizolowanej firmie testowej Business Central** z zainstalowanym rozszerzeniem. Nie używaj danych produkcyjnych.
- Poproś administratora o język polski i profil **Manager szkoleń**. Na stronie głównej sprawdź skróty: **Szkolenia, Instruktorzy, Sale szkoleniowe, Rejestracje szkoleń**.
- Strony otwieraj przez lupę (**Alt+Q**), wpisując ich nazwę. **Nowy** tworzy rekord; kliknięcie kodu/numeru lub **Edytuj** otwiera kartotekę. Instruktorów edytuje się bezpośrednio na liście. Zmiany pól zatwierdzaj klawiszem Tab; szeroką tabelę uczestników przewijaj poziomo.
- W **Moje ustawienia** ustaw **datę roboczą** inną niż dzisiejsza, ale w dozwolonym okresie księgowania. Zapisz ją jako datę **D**.
- Przygotuj dwóch testowych **Nabywców**: A i B, zasób typu **Osoba**, zasób innego typu oraz dostawcę. Nabywcy muszą mieć konfigurację umożliwiającą sprzedaż.
- W **Kontaktach** utwórz osoby A1, A2 i B1: **Typ = Osoba**, **Nr firmy = kontakt firmy odpowiedniego nabywcy**, **Nazwa = imię i nazwisko**. Kontakt firmy musi być powiązany z nabywcą; sprawdzisz to przez akcję **Kontakt** na stronie nabywcy. Samo wpisanie podobnej nazwy nie tworzy powiązania.
- Otwórz **Ustawienia sprzedaży i należności → Moduł szkoleń**. W **Nr konta K/G** wybierz testowe konto przychodowe. Administrator powinien zapewnić: brak blokady, **Księgowanie bezpośrednie**, właściwe grupy księgowe i VAT oraz numerację faktur.

## 2. Katalog szkoleń, instruktorzy i sale

1. W **Szkoleniach** utwórz szkolenie `TEST-EXCEL`: nazwa „Excel test”, czas trwania `1,5`, minimum `2`, maksimum `3`, cena `100`. Zmień nazwę i zapisz.
   **Wynik:** nazwa szukana jest wielkimi literami, data ostatniej modyfikacji to D i nie można jej ręcznie edytować.
2. Utwórz drugie szkolenie `TEST-BLOK` i zaznacz **Zablokowane**.
3. W **Instruktorach** dodaj dwa rekordy z własnymi kodami:
   - **Pracownik** + **Nr zasobu** typu Osoba → nazwa pobiera się z zasobu; zasób innego typu nie jest dostępny/dozwolony.
   - **Podwykonawca** + **Nr dostawcy** → nazwa pobiera się z dostawcy.
   Sprawdź też, że wybór dostawcy dla Pracownika lub zasobu dla Podwykonawcy nie nadpisuje nazwy.
4. W **Salach szkoleniowych** utwórz `TEST-S3` (Wewnętrzna, pojemność `3`) i `TEST-S1` (Zewnętrzna, pojemność `1`). Uzupełnij nazwę, nazwę 2, oba adresy, kraj, telefon i faks. Wybierz istniejący **kod pocztowy**.
   **Wynik:** miasto uzupełnia się automatycznie; po ponownym otwarciu kartoteki dane są zachowane.

## 3. Edycja szkolenia i uczestnicy

1. W **Rejestracjach szkoleń → Nowy** wpisz własny **Nr** `TEST-R1`, wybierz `TEST-EXCEL` i datę początkową. Pozostaw stan **Planowanie**.
   **Wynik:** nazwa, czas trwania, minimum, maksimum i cena kopiują się ze szkolenia; **Data księgowania = D**. Numer rejestracji wpisujesz sam, nie pochodzi z automatycznej numeracji.
2. Wybierz kolejno obu instruktorów — nazwa powinna się odświeżać i być nieedytowalna. Wybierz salę `TEST-S3`.
   **Wynik:** kopiują się nazwa sali, oba adresy, kod pocztowy, miasto i telefon.
3. Spróbuj wybrać `TEST-BLOK` — nie jest dostępne/dozwolone. Pozostaw `TEST-EXCEL`.
4. W części **Uczestnicy** dodaj trzy wiersze: **A/A1, A/A2, B/B1**, najpierw wybierając **Nr odbiorcy faktury**, potem **Nr kontaktu uczestnika**.
   **Wynik:** lista kontaktów pokazuje tylko kontakty danego płatnika; wpisanie kontaktu drugiej firmy jest odrzucane. Nazwa uczestnika uzupełnia się automatycznie. Nie wpisujesz numerów wierszy ani rejestracji. Każdy wiersz ma cenę i kwotę `100`, a **Do fakturowania** jest odznaczone. **Kwota** nagłówka wynosi `300`.
5. Dodaj i usuń dodatkowy niezarejestrowany wiersz. W innym roboczym wierszu zmień płatnika i ponownie wybierz kontakt.
   **Wynik:** operacje są dozwolone, zmiana płatnika czyści poprzedni kontakt, suma w nagłówku reaguje na dodanie/usunięcie. Na koniec pozostaw trzy wskazane osoby.
6. Utwórz `TEST-R2` dla tego samego szkolenia, z innym terminem i salą `TEST-S3`.
   **Wynik:** to niezależna edycja — nie widać w niej uczestników R1. Powrót do R1 przywraca jego trzy wiersze.

## 4. Ceny, rabaty i rejestrowanie

Na pierwszym wierszu R1 wykonaj kolejno próby:

| Zmień | Oczekiwany wynik przy cenie 100 |
| --- | --- |
| Rabat wiersza (%) = `10` | Kwota rabatu `10`, kwota `90` |
| Kwota rabatu wiersza = `20` | Rabat `20%`, kwota `80` |
| Kwota = `75` | Rabat `25%`, kwota rabatu `25` |
| Rabat = `0%`, następnie `100%` | Kwota odpowiednio `100` i `0` |
| Rabat = `12,34567%` | Procent zachowuje pięć miejsc; kwoty zaokrąglają się zgodnie z ustawieniami BC |
| Cena = `0` | Kwoty zerowe, bez błędu dzielenia przez zero |
| Rabat poniżej `0%` lub powyżej `100%` | Wartość odrzucona |

1. Przywróć cenę pierwszego wiersza `100`, rabat `10%`. Zaznacz **Zarejestrowane**.
   **Wynik:** **Data rejestracji = D**, bez możliwości ręcznej zmiany. Zapis jest dozwolony mimo minimum dwóch osób. Próba usunięcia tego wiersza lub zmiany płatnika jest blokowana.
2. W nagłówku zmień cenę na `120`, odpowiedz **Nie** na pytanie o aktualizację.
   **Wynik:** ceny istniejących wierszy pozostają `100`.
3. Zmień cenę na `150`, odpowiedz **Tak**.
   **Wynik:** tylko dwa niezarejestrowane wiersze otrzymują `150` i przeliczone kwoty; pierwszy zachowuje cenę `100` i kwotę `90`. Suma nagłówka wynosi `390`.
4. Przywróć cenę nagłówka `100`, wybierając **Tak**. Suma wraca do `290`. Zarejestruj pozostałe dwie osoby — ostatnie, trzecie miejsce jest dostępne.
5. Dodaj czwarty roboczy wiersz. Można go zapisać, ale zaznaczenie **Zarejestrowane** jest blokowane. Zwiększ maksimum nagłówka do `4` i ponów próbę — nadal blokuje pojemność sali `3`. Usuń roboczy wiersz i przywróć maksimum `3`.
6. Przy trzech zarejestrowanych osobach spróbuj ustawić maksimum `2` lub salę `TEST-S1` — obie zmiany są blokowane.
7. W R2 ustaw maksimum `2`, pozostaw salę o pojemności `3` i dodaj trzy robocze wiersze z kontaktami. Zarejestruj dwa — trzeci jest blokowany. **Decyduje mniejszy z limitów edycji i sali, a robocze wiersze nie zajmują miejsc.**

## 5. Stany i ograniczenia edycji

1. W katalogu odblokuj `TEST-BLOK` i ustaw mu minimum `2`, maksimum `3`, cenę `80`. Wróć do R1: spróbuj zmienić **Nr**, a następnie **Kod szkolenia** na `TEST-BLOK` — obie zmiany są blokowane. Teraz drugie szkolenie jest niezablokowane, więc blokadę jego wyboru powodują zarejestrowani uczestnicy. Pozostaw numer R1 i `TEST-EXCEL`.
2. W stanie **Planowanie** zmień datę początkową — dozwolone. Ustaw **Rejestracja** i ponów zmianę daty — blokada. Spróbuj usunąć rejestrację — również blokada.
3. W R2 odznacz **Zarejestrowane** we wszystkich wierszach. W stanie **Planowanie** wybierz `TEST-BLOK` — zmiana jest dozwolona. Na pytanie o aktualizację cen odpowiedz **Nie**: cena nagłówka wynosi `80`, a istniejących wierszy nadal `100`.
4. W R2 wybierz **Anulowane** i zmień cenę nagłówka na `90` — bez pytania o aktualizację, ceny istniejących wierszy nadal `100`. Przy minimum `2` i zerowej liczbie zarejestrowanych ustaw ręcznie **Zakończone** — dozwolone mimo nieosiągnięcia minimum.
5. Na osobnej, pustej rejestracji sprawdź usuwanie: w stanach **Rejestracja, Zakończone, Anulowane** jest blokowane, w **Planowanie** — dozwolone.
6. W R1 zaznacz **Uczestniczył** i wpisz **Datę potwierdzenia** przy **A1**. Zamknij i otwórz kartotekę — wartości są zachowane.

## 6. Faktury sprzedaży

1. W R1 zaznacz **Do fakturowania** przy A1, A2 i B1. Przy B1 odznacz **Zarejestrowane** i **Uczestniczył** oraz wyczyść **Datę potwierdzenia**, jeśli jest wypełniona. Dodaj czwarty, roboczy wiersz z płatnikiem i kontaktem, **bez Do fakturowania**.
2. W stanie **Rejestracja** wybierz **Utwórz fakturę sprzedaży** (na pasku akcji, ewentualnie w **Akcjach**).
   **Wynik:** blokada — wymagany stan **Zakończone**.
3. Ustaw **Zakończone** i powtórz akcję.
   **Wynik:** powstają **dwie niezaksięgowane faktury**: jedna dla A (dwie pozycje, razem `190` netto), druga dla B (`100` netto). B1 jest uwzględniony mimo braku rejestracji i obecności. Niezaznaczony wiersz nie otrzymuje faktury. Wiersze A1/A2 mają ten sam **Nr faktury**, B1 inny; numerów nie można ręcznie edytować.
4. Przez wyszukiwarkę otwórz **Faktury sprzedaży** i znajdź zapisane numery.
   **Wynik:** właściwi nabywcy, daty z rejestracji, pozycje typu **Konto K/G**, konto z ustawień, ilość `1`, ceny i rabaty zgodne z wierszami. VAT jest doliczany według konfiguracji BC — porównuj kwoty netto.
5. **Przed księgowaniem** ponów tworzenie faktur — nie powstają duplikaty. Następnie zaznacz **Do fakturowania** przy pominiętym wierszu i ponów akcję: tylko on otrzymuje nową fakturę, wcześniejsze numery pozostają bez zmian. R2 nadal nie ma numerów faktur.
6. Wyłącznie w izolowanej firmie testowej otwórz wygenerowaną fakturę i wybierz standardowe **Księgowanie → Księguj**, bez wysyłania dokumentu.
   **Wynik:** można ją zaksięgować bez uzupełniania pól; dokument pojawia się w **Zaksięgowanych fakturach sprzedaży**. Rozszerzenie samo nie księguje faktur. Jeśli brakuje konfiguracji księgowej, przekaż komunikat administratorowi — nie poprawiaj ręcznie faktury, by ukryć problem.

## 7. Zestawienia i zakończenie

- Na listach **Szkolenia, Instruktorzy, Sale szkoleniowe, Rejestracje szkoleń** wyszukaj i odfiltruj rekordy testowe. Sprawdź przejścia lista–kartoteka oraz kod/numer i nazwę w nagłówkach kartotek.
- W rejestracji porównaj **Kwotę** nagłówka z sumą wszystkich wierszy, także roboczych. Listy, filtry i suma stanowią zestawienia modułu — nie ma osobnego raportu ani dashboardu.
- W całym przebiegu sprawdzaj polskie podpisy pól, opcje stanów, akcje, pytanie o cenę i komunikaty. Pola wyliczane (nazwy instruktora/uczestnika, suma nagłówka) nie powinny pozwalać na ręczne wpisanie wartości.
- Przywróć poprzednią datę roboczą. Zanotuj wynik: **OK** albo numer kroku, wykonana czynność, oczekiwany i rzeczywisty rezultat (najlepiej ze zrzutem ekranu). Nie usuwaj zaksięgowanych dokumentów w ramach porządkowania testu.
