# Test modułu szkoleń

## 1. Dane wbudowane w BC

Wykorzystaj istniejących **nabywców A i B**, **dostawcę** oraz **zasób typu Osoba**. A i B to oznaczenia na potrzeby testu, nie nowe nazwy firm.

W **Kontaktach** wybierz lub dodaj osoby **A1 i A2** powiązane z nabywcą A oraz **B1** powiązaną z B.

## 2. Nasze ustawienia i strony

- Wybierz profil **Manager szkoleń** → dostępne skróty do szkoleń, instruktorów, sal i rejestracji. Sam wybór profilu jest funkcją BC.
- **Ustawienia sprzedaży i należności → Moduł szkoleń → Nr konta K/G** → wybierz istniejące konto, np. `731-001`. Nasze są zakładka i pole; strona ustawień i plan kont są wbudowane.

## 3. Szkolenie, instruktorzy i sala — nasze

| Tabela w projekcie | Polska nazwa | Strona w BC |
| --- | --- | --- |
| 50010 `Seminar` | Szkolenie | Szkolenia |
| 50020 `Instructor` | Instruktor | Instruktorzy |
| 50030 `Seminar Room` | Sala szkoleniowa | Sale szkoleniowe |

- **Szkolenia → Nowy:** kod `TEST-EXCEL`, nazwa `Excel`, czas `1,5`, minimum `1`, maksimum `3`, cena `100`.
  → Nazwa szukana to `EXCEL`. Po zmianie rekordu data ostatniej modyfikacji odpowiada dacie roboczej BC.
- **Instruktorzy:** dodaj Pracownika i wybierz zasób typu Osoba; dodaj Podwykonawcę i wybierz dostawcę.
  → Nazwy pobierają się odpowiednio z zasobu i dostawcy.
- **Sale szkoleniowe → Nowy:** kod `TEST-SALA`, nazwa, pojemność `3`, typ Wewnętrzna, adres i istniejący kod pocztowy.
  → Miasto uzupełnia się po wyborze kodu pocztowego.

## 4. Rejestracja i uczestnicy — nasze

| Tabela w projekcie | Polska nazwa | Strona w BC |
| --- | --- | --- |
| 50040 `Seminar Registration Header` | Nagłówek rejestracji szkolenia | Rejestracje szkoleń → Kartoteka rejestracji szkolenia |
| 50050 `Seminar Registration Line` | Wiersz rejestracji szkolenia | Uczestnicy — część kartoteki rejestracji |

- **Rejestracje szkoleń → Nowy:** nr `TEST-R1`, szkolenie `TEST-EXCEL`, data początkowa, instruktor i sala `TEST-SALA`.
  → Kopiują się dane szkolenia i sali, pojawia się nazwa instruktora. Data księgowania to data robocza BC.
- Dodaj uczestników **A/A1, A/A2, B/B1**, wybierając najpierw nabywcę, potem kontakt.
  → Lista kontaktów jest ograniczona do nabywcy. Nazwy uczestników pobierają się automatycznie. Cena i kwota każdego wiersza to `100`, suma rejestracji `300`, **Do fakturowania** domyślnie odznaczone.
- W pierwszym wierszu sprawdź kolejno: rabat `10%` → kwota `90`; kwota rabatu `20` → kwota `80` i rabat `20%`; kwota `75` → rabat `25%` i kwota rabatu `25`.
- Przywróć pierwszemu wierszowi rabat `10%` i zaznacz **Zarejestrowane**.
  → Data rejestracji uzupełnia się datą roboczą. Usunięcie wiersza i zmiana jego nabywcy są blokowane.
- Zmień cenę nagłówka na `150`, odpowiedz **Nie**.
  → Ceny wierszy pozostają bez zmian.
- Zmień cenę nagłówka na `120`, odpowiedz **Tak**.
  → Zarejestrowany wiersz pozostaje z kwotą `90`; dwa pozostałe mają po `120`. Suma to `330`.
- Przywróć cenę nagłówka `100`, odpowiedz **Tak**.
  → Suma to `290`.

## 5. Blokady — nasze

- Spróbuj zmienić numer rejestracji → blokada.
- Przy zarejestrowanym uczestniku spróbuj zmienić szkolenie na inne, niezablokowane → blokada.
- W stanie **Planowanie** zmień datę początkową → dozwolone. W stanie **Rejestracja** powtórz zmianę → blokada.
- Na osobnej pustej rejestracji sprawdź usuwanie → dozwolone tylko w stanie **Planowanie**.
- Zablokuj osobne szkolenie w katalogu i spróbuj wybrać je w nowej rejestracji → wybór niedozwolony.

## 6. Tworzenie faktur — nasze

- W `TEST-R1` zaznacz **Do fakturowania** przy wszystkich trzech uczestnikach.
- W stanie **Rejestracja** wybierz **Utwórz fakturę sprzedaży** → blokada.
- Ustaw **Zakończone** i ponów akcję.
  → Powstają dwie faktury: dla A na `190` netto i dla B na `100` netto. Numery trafiają do wierszy uczestników.
- Ponów akcję → nie powstają duplikaty.

## 7. Sprawdzenie dokumentów — wbudowane BC

- Otwórz **Faktury sprzedaży** i znajdź wygenerowane numery.
  → Właściwi nabywcy, pozycje typu **Konto K/G**, konto z ustawień projektu, ilość `1`, ceny i rabaty zgodne z uczestnikami.
- Uruchom **Podgląd księgowania**.
  → Brak błędów brakujących danych; nie trzeba ręcznie uzupełniać faktury. Podgląd nie księguje dokumentu.
