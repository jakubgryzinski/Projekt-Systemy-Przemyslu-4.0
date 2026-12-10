# Test modułu szkoleń

Naciśnij Alt+Q, wpisz nazwę strony, np. "Kontakty", i kliknij wynik. Po uzupełnieniu pola naciśnij Tab, żeby przejść dalej. BC zapisuje dane automatycznie. Do listy wrócisz strzałką w lewym górnym rogu. Jeśli wpis z podanym kodem już istnieje, otwórz go zamiast dodawać drugi.

## 1. Przygotuj kontakty uczestników

Kontakty to wbudowana część BC. Nasz moduł korzysta z nich przy zapisywaniu uczestników na szkolenie.

Zasoby i Kontakty to osobne listy. Zasób DONALD będzie instruktorem. Uczestników OTIS, DONALD i GRUCHA trzeba też mieć w Kontaktach. Nie zmieniaj osób dodanych wcześniej w Zasobach.

1. Otwórz Kontakty. Są tam już firmy ElectronicBay z numerem `K0005` i JanuszexPOL z numerem `K0006`.
2. Wyszukaj OTIS. Jeśli nie ma kontaktu osoby o tej nazwie, kliknij Nowy.
3. Ustaw Typ na Osoba. W polu Nazwa wpisz `OTIS`.
4. W polu Nr firmy wybierz `K0005`, czyli ElectronicBay. Jeśli pola nie widać, kliknij Pokaż więcej w sekcji Ogólne. Pole Nr zostaw z numerem nadanym przez BC. Numer `K0005` wybierasz tylko w polu Nr firmy.
5. Wróć do listy i tak samo przygotuj DONALDA oraz GRUCHĘ.

| Kontakt osoby | Typ | Nr firmy | Firma |
| --- | --- | --- | --- |
| OTIS | Osoba | K0005 | ElectronicBay |
| DONALD | Osoba | K0005 | ElectronicBay |
| GRUCHA | Osoba | K0006 | JanuszexPOL |

Na liście kontaktów powinny być teraz te trzy osoby oraz firmy. Nie dodawaj ponownie nabywców ani dostawcy.

## 2. Wybierz profil i konto

Profil Manager szkoleń dodaliśmy w projekcie. Wybór profilu jest funkcją BC.

1. Kliknij zębatkę w prawym górnym rogu i otwórz Moje ustawienia.
2. Przy polu Rola kliknij przycisk z trzema kropkami. Wybierz Manager szkoleń i kliknij OK.
3. Zatwierdź Moje ustawienia przyciskiem OK. Jeśli BC zapyta o przeładowanie strony, potwierdź.
4. Na stronie głównej sprawdź skróty do Szkoleń, Instruktorów, Sal szkoleniowych i Rejestracji szkoleń.
5. Otwórz Ustawienia sprzedaży i należności. Rozwiń zakładkę Moduł szkoleń i w polu Nr konta K/G wybierz `731-001`.
6. Zamknij ustawienia i otwórz je ponownie. Konto powinno nadal być wybrane.

W ustawieniach dodaliśmy zakładkę i pole. Samo konto pochodzi z planu kont BC. Jeśli przy tworzeniu faktury pojawi się błąd dotyczący księgowania bezpośredniego lub grup księgowych, pokaż go prowadzącemu.

## 3. Dodaj szkolenia

To nasza tabela `50010 Seminar`, po polsku Szkolenie. W BC otwierasz listę Szkolenia.

1. Otwórz Szkolenia i kliknij Nowy. Uzupełnij pola:

| Pole | Wartość |
| --- | --- |
| Kod | TEST-EXCEL |
| Nazwa | Excel |
| Czas trwania | 1,5 |
| Min. liczba uczestników | 1 |
| Maks. liczba uczestników | 3 |
| Cena szkolenia | 100 |

2. Zmień nazwę na `Excel test`. Wróć do listy i otwórz szkolenie ponownie. Nazwa szukana powinna być równa `EXCEL TEST`, a data ostatniej modyfikacji powinna odpowiadać dacie roboczej BC. Daty nie powinno dać się edytować.
3. Dodaj drugie szkolenie z kodem `TEST-DRUGIE` i nazwą `Word`. Ustaw minimum na `1`, maksimum na `3`, a cenę na `80`. Nie zaznaczaj pola Zablokowane.

## 4. Dodaj instruktorów i salę

To nasze tabele `50020 Instructor`, czyli Instruktor, oraz `50030 Seminar Room`, czyli Sala szkoleniowa. Korzystają z wbudowanych zasobów, dostawców i kodów pocztowych.

1. Otwórz Instruktorzy i kliknij Nowy. Wpisz kod `TEST-PRAC`. W polu Pracownik/Podwykonawca wybierz Pracownik, a w polu Nr zasobu wybierz DONALD. Nazwa powinna uzupełnić się z zasobu. Lista zasobów powinna pozwalać na wybór tylko typu Osoba.
2. Dodaj instruktora z kodem `TEST-PODW`. Wybierz typ Podwykonawca i dostawcę HURTCOMP. Nazwa powinna uzupełnić się z dostawcy.
3. Przy Pracowniku wybierz też dostawcę. Nie powinno to zmienić nazwy instruktora. Przy Podwykonawcy sprawdź to samo, wybierając zasób.
4. Otwórz Sale szkoleniowe i kliknij Nowy. Wpisz kod `TEST-SALA`, nazwę `Sala testowa` i maksymalną liczbę uczestników `3`. W polu Wewnętrzna/Zewnętrzna wybierz Wewnętrzna.
5. Uzupełnij adres, adres 2 i telefon. Wybierz istniejący kod pocztowy. Program powinien uzupełnić miasto.
6. Wróć do listy i ponownie otwórz salę. Sprawdź, czy dane się zapisały.

## 5. Utwórz rejestrację szkolenia

To nasze tabele `50040 Seminar Registration Header`, czyli Nagłówek rejestracji szkolenia, oraz `50050 Seminar Registration Line`, czyli Wiersz rejestracji szkolenia. Wiersze widzisz w części Uczestnicy.

1. Otwórz Rejestracje szkoleń i kliknij Nowy. Uzupełnij pola:

| Pole | Wartość |
| --- | --- |
| Nr | TEST-R1 |
| Kod szkolenia | TEST-EXCEL |
| Data początkowa | Wybrany termin szkolenia |
| Kod instruktora | TEST-PRAC |
| Stan | Planowanie |
| Kod sali szkoleniowej, w sekcji Sala szkoleniowa | TEST-SALA |

2. Sprawdź, czy program skopiował nazwę, czas trwania, limity i cenę szkolenia. Powinien też uzupełnić nazwę, adres i telefon sali. Data księgowania powinna odpowiadać dacie roboczej BC.
3. Zmień instruktora na `TEST-PODW`, a potem z powrotem na `TEST-PRAC`. Nazwa instruktora powinna się zmieniać. Nie powinno dać się jej wpisać ręcznie.
4. W części Uczestnicy dodaj poniższe wiersze. W każdym najpierw wybierz Nr odbiorcy faktury, a potem Nr kontaktu uczestnika.

| Wiersz | Nr odbiorcy faktury | Kontakt uczestnika |
| --- | --- | --- |
| 1 | NAB0001 ElectronicBay | OTIS |
| 2 | NAB0001 ElectronicBay | DONALD |
| 3 | NAB0002 JanuszexPOL | GRUCHA |

5. Przy ElectronicBay sprawdź listę kontaktów. Powinni być na niej OTIS i DONALD, ale nie GRUCHA.
6. Sprawdź dane wierszy. Nazwy uczestników powinny uzupełnić się same. Numery wierszy i numer rejestracji w wierszach program nadaje automatycznie. Każdy uczestnik powinien mieć cenę i kwotę `100`, a suma rejestracji powinna wynosić `300`.
7. Sprawdź, czy Do fakturowania jest odznaczone. Nazw uczestników i sumy rejestracji nie powinno dać się edytować.

## 6. Sprawdź rabaty i zmianę ceny

Te obliczenia wykonuje nasz moduł. Otwórz `TEST-R1` i wybierz wiersz OTISA.

1. Wpisz `10` w polu Rabat wiersza (%). Kwota rabatu powinna wynosić `10`, a kwota wiersza `90`.
2. Wpisz `20` w polu Kwota rabatu wiersza. Procent rabatu powinien zmienić się na `20`, a kwota wiersza na `80`.
3. Wpisz `75` w polu Kwota. Procent rabatu powinien wynosić `25`, a kwota rabatu `25`.
4. Przywróć rabat `10%` i zaznacz Zarejestrowane. Program powinien wpisać datę roboczą w pustym polu Data rejestracji. Nie powinno dać się jej ręcznie zmienić.
5. W górnej części rejestracji zmień Cenę szkolenia na `150`. Na pytanie o zmianę cen uczestników odpowiedz Nie. Ceny wierszy powinny pozostać bez zmian.
6. Zmień cenę szkolenia na `120` i odpowiedz Tak. OTIS powinien nadal mieć kwotę `90`, a DONALD i GRUCHA po `120`. Suma powinna wynosić `330`.
7. Przywróć cenę szkolenia `100` i odpowiedz Tak. Suma powinna wrócić do `290`.

## 7. Sprawdź blokady

Blokady dodaliśmy w projekcie. Po spodziewanym błędzie zamknij komunikat i wróć do poprzedniej wartości.

1. W `TEST-R1` spróbuj usunąć wiersz OTISA i zmienić jego nabywcę. Program powinien zablokować obie zmiany, bo OTIS jest zarejestrowany.
2. Spróbuj zmienić Nr rejestracji. Program nie powinien na to pozwolić.
3. Spróbuj zmienić Kod szkolenia na `TEST-DRUGIE`. Program powinien odmówić, bo rejestracja ma zarejestrowanego uczestnika.
4. W stanie Planowanie zmień datę początkową. Zmiana powinna się udać. Ustaw stan Rejestracja i spróbuj zmienić datę jeszcze raz. Tym razem program powinien odmówić.
5. Utwórz osobną rejestrację `TEST-PROBA` ze szkoleniem `TEST-EXCEL` i salą `TEST-SALA`. Dodaj OTISA z nabywcą `NAB0001`. Nie zaznaczaj Zarejestrowane.
6. Zmień szkolenie na `TEST-DRUGIE`. Odpowiedz Nie na pytanie o zmianę ceny uczestnika. Zmiana szkolenia powinna się udać, a cena OTISA powinna pozostać równa `100`.
7. Ustaw stan Anulowane i zmień cenę szkolenia na `90`. Program nie powinien pytać o aktualizację cen. Cena OTISA powinna pozostać równa `100`.
8. Usuń niezarejestrowany wiersz OTISA. Program powinien na to pozwolić. Pustej rejestracji nie powinno dać się usunąć w stanach Anulowane, Zakończone i Rejestracja. Sprawdź każdy z nich. Następnie ustaw Planowanie i usuń `TEST-PROBA`.
9. Otwórz szkolenie `TEST-DRUGIE` i zaznacz Zablokowane. W nowej rejestracji spróbuj wybrać to szkolenie. Program nie powinien na to pozwolić.

## 8. Utwórz faktury z rejestracji

Akcję Utwórz fakturę sprzedaży i kod tworzący dokumenty dodaliśmy w projekcie. Same faktury są standardowymi dokumentami BC.

1. Otwórz `TEST-R1`. Przy OTISIE i DONALDZIE zaznacz Do fakturowania. Przy GRUSZE zostaw to pole odznaczone.
2. W stanie Rejestracja kliknij Utwórz fakturę sprzedaży. Jeśli nie widzisz przycisku na pasku, poszukaj go w Akcjach. Program powinien odmówić, bo szkolenie nie jest zakończone.
3. Ustaw stan Zakończone i ponownie kliknij Utwórz fakturę sprzedaży. Powinna powstać jedna faktura dla `NAB0001 ElectronicBay` na `190` netto. Ma zawierać OTISA z kwotą `90` i DONALDA z kwotą `100`.
4. Sprawdź numery faktur przy uczestnikach. OTIS i DONALD powinni mieć ten sam numer, a GRUCHA nie powinna go mieć. Nie powinno dać się zmienić numerów ręcznie.
5. Zaznacz Do fakturowania przy GRUSZE i kliknij Utwórz fakturę sprzedaży. Powinna powstać tylko faktura dla `NAB0002 JanuszexPOL` na `100` netto. Faktura ElectronicBay powinna pozostać bez zmian.
6. Kliknij przycisk jeszcze raz. Nie powinny powstać kolejne faktury.

## 9. Sprawdź faktury w BC

Lista Faktury sprzedaży, podgląd księgowania i samo księgowanie są wbudowane w BC. Tutaj sprawdzasz, czy nasz moduł przygotował kompletne dokumenty.

1. Otwórz Faktury sprzedaży i znajdź numery zapisane przy uczestnikach.
2. Sprawdź nabywców i daty. Wiersze powinny mieć typ Konto K/G, konto `731-001`, ilość `1` oraz ceny i rabaty zgodne z rejestracją. Porównuj kwoty netto. VAT zależy od ustawień BC.
3. Uruchom Podgląd księgowania bez uzupełniania faktury ręcznie. Nie powinny pojawić się błędy brakujących danych. Podgląd nie księguje dokumentu.
4. PDF wymaga też sprawdzenia, czy fakturę da się zaksięgować. Ten test wykonaj z prowadzącym. Nasza akcja tylko tworzy faktury, nie księguje ich.

## 10. Sprawdź strony i polskie nazwy

To nasze strony, które korzystają z wyszukiwarki i filtrów BC.

1. Wyszukaj kolejno Szkolenia, Instruktorzy, Sale szkoleniowe i Rejestracje szkoleń. Każda lista powinna być dostępna w wyszukiwarce.
2. Na listach szkoleń, sal i rejestracji kliknij kod lub numer. Powinien otworzyć się formularz ze szczegółami. Możesz też wybrać Edytuj. Dane instruktorów zmieniasz na liście.
3. Sprawdź, czy nagłówki formularzy pokazują kod lub numer oraz nazwę. Wyszukaj i odfiltruj dodane wpisy na listach.
4. Przy polskim języku BC sprawdź nazwy pól, opcje stanów, przycisk tworzenia faktury, pytanie o zmianę cen i komunikaty blokad. Powinny być po polsku.
