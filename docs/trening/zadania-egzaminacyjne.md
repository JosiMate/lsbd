# Rozwiązywanie zadań egzaminacyjnych z baz danych

**Lokalne systemy baz danych · technik informatyk · INF.03.4 · trening egzaminacyjny**

!!! abstract "O tym temacie"

    **8 godzin lekcyjnych** · trening egzaminacyjny · praca obowiązkowa —
    karta pracy na dole strony

    Na egzaminie INF.03 część z bazy danych jest pierwsza i najkrótsza: import
    bazy, cztery zapytania, plik z ich treścią i zrzuty ekranu. Wszystkie
    potrzebne polecenia już znasz z działów III–VII. Tu uczysz się czegoś
    innego — **czytać polecenie tak, jak je napisał autor arkusza**, zamieniać
    je na SQL bez zgadywania, dokumentować pracę tak, żeby żaden punkt nie
    przepadł, i mieścić się w czasie. Kończysz dwoma arkuszami próbnymi
    rozwiązywanymi na czas i analizą własnych błędów.

    Wyniki zapisujesz w **karcie pracy na dole strony**. To ona jest oceniana.

    ??? abstract "Plan ośmiu lekcji"

        | Lekcja | Sekcje i ćwiczenia | Co ma być w karcie na koniec lekcji |
        | :---: | --- | --- |
        | 1 | 1–2: część bazodanowa arkusza, język poleceń · ćwiczenia 1–2 | zadania 1–2 |
        | 2 | 3: stanowisko, plik z zapytaniami, zrzuty · ćwiczenie 3 w phpMyAdminie | zadanie 3 |
        | 3 | 4: zapytania do jednej tabeli · ćwiczenie 4 | zadanie 4 |
        | 4 | 5: relacje i grupowanie · ćwiczenie 5 | zadanie 5 |
        | 5 | 6: zmiana danych i struktury · ćwiczenie 6 | zadanie 6 |
        | 6 | 7: konta i uprawnienia · ćwiczenie 7 w phpMyAdminie | zadanie 7 |
        | 7 | 8: arkusz próbny A na czas i samoocena | zadanie 8 |
        | 8 | 9: arkusz próbny B na czas, analiza błędów, quiz | zadania 9–10 i samoocena |

??? rozgrzewka "Na rozgrzewkę — 3 minuty, bez zaglądania"

    Odpowiedz w zeszycie, zanim zaczniesz. Odpowiedzi rozwiń dopiero wtedy,
    gdy wszyscy skończą — nie liczą się do oceny.

    1. **Z poprzedniej lekcji.** Czym różni się wyzwalacz `BEFORE INSERT` od `AFTER INSERT`?
    2. **Sprzed kilku tygodni.** Jakim poleceniem odbierzesz użytkownikowi nadane wcześniej uprawnienie?
    3. **Z dawniejszych tematów.** Kiedy zamiast `JOIN` piszesz `LEFT JOIN`?

    ??? success "Odpowiedzi"

        1. `BEFORE` działa, **zanim** wiersz trafi do tabeli — może go jeszcze sprawdzić i poprawić. `AFTER` działa **po** zapisie — nadaje się do zmian w innych tabelach i do logowania.
        2. `REVOKE … ON baza.tabela FROM 'uzytkownik'@'localhost';` — dziś do tego wrócimy.
        3. Gdy w wyniku mają zostać także wiersze **bez pary** w drugiej tabeli, np. gatunek, do którego nie ma żadnego filmu.

!!! success "Kryteria sukcesu — sprawdź się na koniec tematu"

    Po tych ośmiu lekcjach:

    1. Zamienię polecenie z arkusza na zapytanie SQL: wskażę w nim kolumny, warunek, sortowanie, grupowanie i rodzaj złączenia.
    2. Przygotuję stanowisko tak jak na egzaminie: baza z właściwym kodowaniem, import, plik z zapytaniami i zrzuty całego ekranu.
    3. Napiszę zapytania do jednej tabeli i zapytania łączące tabele relacją — z warunkiem, sortowaniem, funkcją agregującą i `HAVING`.
    4. Zmienię dane i strukturę tabeli (`UPDATE`, `INSERT`, `DELETE`, `ALTER TABLE`) i zaprojektuję tabelę z kluczem obcym na podstawie opisu.
    5. Założę konto użytkownika i nadam mu dokładnie te uprawnienia, o które prosi polecenie.
    6. Rozwiążę część bazodanową arkusza w 45 minut i ocenię ją według kryteriów.
    7. Przeanalizuję własne błędy i ułożę plan, co poćwiczyć przed egzaminem.

!!! note "Gdzie pracujesz"

    Ćwiczenia 2, 4, 5 i 6 a–d robisz w **trenerze SQL** pod poleceniem —
    przycisk **Wykonaj** pokaże wynik i powie, czy zgadza się z oczekiwanym.
    Ćwiczenia 3, 6 e i 7 oraz oba arkusze robisz tak jak na egzaminie:
    w **phpMyAdminie** na bazach z plików:

    - [kino.sql](../pliki/kino.sql) — baza do ćwiczeń, ta sama co w trenerze,
    - [schronisko.sql](../pliki/schronisko.sql) — arkusz próbny A,
    - [wypozyczalnia.sql](../pliki/wypozyczalnia.sql) — arkusz próbny B.

    Trener to SQLite, nie MariaDB. W zapytaniach `SELECT`, `UPDATE`, `INSERT`
    i `DELETE` z tego tematu składnia jest ta sama, ale kont i uprawnień
    SQLite nie ma — te ćwiczysz w phpMyAdminie.

## 1. Część bazodanowa arkusza — co dostajesz i co oddajesz

Część praktyczna egzaminu trwa **150 minut** i ma cztery obszary: bazę
danych, grafikę, witrynę i skrypt. Baza danych jest pierwsza — zwykle
zajmuje **25–45 minut**. Zadanie prawie zawsze wygląda tak samo:

| Dostajesz | Robisz | Oddajesz |
| --- | --- | --- |
| plik `.sql` z tabelami i danymi | zakładasz bazę o nazwie z polecenia i importujesz plik | zrzut ekranu po imporcie, jeśli arkusz o niego prosi |
| opis tabel (często jako rysunek) | czytasz, jakie kolumny łączą tabele | — |
| cztery polecenia „Zapytanie 1–4” | piszesz i wykonujesz zapytania w phpMyAdminie | treść zapytań w pliku tekstowym (najczęściej `kwerendy.txt`) |
| — | po każdym zapytaniu robisz zrzut wyniku | zrzut **całego ekranu, z paskiem zadań**, osobno dla każdego zapytania |

Czwórka zapytań jest przewidywalna: zwykle dwa `SELECT` — jeden do jednej
tabeli, jeden łączący tabele relacją — i dwa polecenia administracyjne:
założenie konta i nadanie uprawnień. Żeby nic cię nie zaskoczyło, w tym
temacie ćwiczysz też polecenia z działów V–VI: `UPDATE`, `INSERT`, `DELETE`
i `ALTER TABLE`.

!!! tip "Nazwy z arkusza przepisuj co do znaku"

    Nazwa bazy, nazwa użytkownika, hasło, nazwy plików ze zrzutami — arkusz
    podaje je dokładnie. `Schronisko` to nie to samo co `schronisko`, a
    `kw1.png` to nie `zapytanie1.png`. Egzaminator sprawdza to, co jest
    w poleceniu, nie to, co miałeś na myśli.

## 2. Język arkusza — jak przetłumaczyć polecenie na SQL

Polecenia w arkuszu są pisane prozą, ale każde sformułowanie ma swój
odpowiednik w SQL-u. Ćwicząc, podkreślaj je w treści — po kilku arkuszach
robisz to odruchowo.

| W poleceniu stoi… | W zapytaniu piszesz… |
| --- | --- |
| „wybierające **jedynie** tytuł i rok” | dokładnie te kolumny w `SELECT`, w tej kolejności — żadnej więcej |
| „**dla** filmów z 2025 roku”, „**tylko** psy” | `WHERE` |
| „**posortowane** malejąco według ceny” | `ORDER BY cena DESC` (rosnąco — `ASC` albo nic) |
| „**trzy** najdłuższe filmy” | `ORDER BY … DESC LIMIT 3` |
| „tytuły **zaczynające się** na D” | `LIKE 'D%'` |
| „cena **od** 20 **do** 24 zł” | `BETWEEN 20 AND 24` (oba końce wliczone) |
| „filmy **bez** oceny” | `IS NULL` — nigdy `= NULL` |
| „**liczbę**”, „**sumę**”, „**średnią**” | `COUNT`, `SUM`, `AVG` |
| „**dla każdego** gatunku”, „**w podziale na** rodzaje” | `GROUP BY` |
| „kolumnę **nazwij** liczba”, „**alias** liczba” | `AS liczba` |
| „tylko gatunki, w których **liczba** filmów > 1” | `HAVING` — warunek na wynik funkcji agregującej |
| „tytuł filmu **i nazwę** gatunku” (dwie tabele) | `JOIN … ON` po kluczu obcym |
| „**także** gatunki bez filmów”, „**również** te, które…” | `LEFT JOIN` |
| „wykorzystując **relację**” | złączenie po kluczu obcym, nie podzapytanie i nie iloczyn tabel |

Baza do ćwiczeń to **kino studyjne** — trzy tabele połączone kluczami obcymi:

=== "`gatunek`"

    | kolumna | opis |
    | --- | --- |
    | `id_gatunku` | **klucz główny** |
    | `nazwa` | np. Komedia, Dramat |

=== "`film`"

    | kolumna | opis |
    | --- | --- |
    | `id_filmu` | **klucz główny** |
    | `tytul`, `rok_produkcji`, `czas_trwania` | czas w minutach |
    | `id_gatunku` | **klucz obcy** → `gatunek` |
    | `ocena` | ocena widzów; nowe filmy jej nie mają (`NULL`) |

=== "`seans`"

    | kolumna | opis |
    | --- | --- |
    | `id_seansu` | **klucz główny** |
    | `id_filmu` | **klucz obcy** → `film` |
    | `sala`, `data_seansu`, `godzina` | gdzie i kiedy |
    | `cena_biletu`, `sprzedane` | cena w zł i liczba sprzedanych biletów |

```text
gatunek 1 ──< film 1 ──< seans
```

!!! example "Przewiduj"

    Polecenie: „Zapytanie wybierające jedynie tytuły filmów, których ocena
    jest niższa niż 7”. Ile wierszy zwróci `SELECT tytul FROM film WHERE ocena < 7;`?
    W tabeli jest 10 filmów, 8 z nich ma ocenę, a 2 — nie.

    ??? success "Przewiduj, potem sprawdź wynik"

        **2 wiersze**: „Wielka podróż Jeża” (6,9) i „Klasa maturalna” (6,2).
        Filmy bez oceny nie trafiają do wyniku — porównanie `NULL < 7` nie
        jest prawdą, tylko „nie wiadomo”. Polecenie mówi o ocenie niższej
        niż 7, więc to jest poprawny wynik. Gdyby chodziło też o filmy bez
        oceny, arkusz napisałby to wprost — wtedy dopisujesz `OR ocena IS NULL`.

!!! question "Ćwiczenie 1. Tłumaczenie poleceń · wymagania konieczne"

    Na kartce, bez pisania całych zapytań: przy każdym poleceniu wypisz
    tabele, kolumny w `SELECT` i elementy, których potrzebujesz (`WHERE`,
    `ORDER BY`, `LIMIT`, `GROUP BY`, `HAVING`, `JOIN`, `LEFT JOIN`, `AS`).
    Odpowiedzi wpisz do zadania 1 karty.

    1. Zapytanie wybierające jedynie tytuł i czas trwania filmów, posortowane od najdłuższego.
    2. Zapytanie wybierające jedynie datę i godzinę seansów w sali 3.
    3. Zapytanie wybierające tytuł filmu oraz nazwę jego gatunku, wykorzystujące relację.
    4. Zapytanie wyświetlające dla każdego gatunku jego nazwę i liczbę filmów — także gatunki bez filmów. Kolumnę z liczbą nazwij `liczba_filmow`.
    5. Zapytanie wybierające tytuły filmów, na które sprzedano łącznie więcej niż 100 biletów.

!!! question "Ćwiczenie 2. Pierwsze trzy zapytania · wymagania konieczne"

    a) Wybierz jedynie tytuł i rok produkcji filmów z **2025** roku.

    <div class="sql-trener" data-baza="kino" data-start="SELECT * FROM film;" data-wzorzec="SELECT tytul, rok_produkcji FROM film WHERE rok_produkcji = 2025;"></div>

    b) Wybierz jedynie tytuł i czas trwania wszystkich filmów, od najdłuższego.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT tytul, czas_trwania FROM film ORDER BY czas_trwania DESC;"></div>

    c) Wybierz jedynie nazwy wszystkich gatunków.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT nazwa FROM gatunek;"></div>

## 3. Stanowisko, plik z zapytaniami i zrzuty

Na egzaminie punkty dostajesz nie za to, co zrobiłeś, tylko za to, **co
widać w oddanych plikach**. Dlatego dokumentujesz w stałym rytmie — po
każdym zapytaniu, a nie na końcu:

```text
napisz zapytanie → wykonaj → wynik się zgadza? → skopiuj treść do pliku → zrzut ekranu
```

**Baza i import.** W phpMyAdminie: *Nowa* → nazwa bazy **dokładnie jak
w arkuszu** → kodowanie `utf8mb4_general_ci` → *Utwórz*. Potem zaznacz tę
bazę po lewej i *Import* → wskaż plik `.sql` → *Import*. Sprawdź, czy po
lewej są wszystkie tabele i czy mają dane.

**Plik z zapytaniami.** W Notatniku (albo innym edytorze tekstu) tworzysz
plik o nazwie z arkusza. Każde zapytanie poprzedzasz numerem — tak, żeby
egzaminator wiedział, które jest które:

```sql
-- Zapytanie 1
SELECT tytul, rok_produkcji FROM film WHERE rok_produkcji = 2025;

-- Zapytanie 2
SELECT film.tytul, gatunek.nazwa
FROM film JOIN gatunek ON film.id_gatunku = gatunek.id_gatunku;
```

Kopiujesz **dokładnie to**, co wykonałeś w phpMyAdminie. Jeśli poprawiasz
zapytanie, poprawiasz je w obu miejscach i robisz zrzut jeszcze raz.

**Zrzut ekranu.** Cały ekran, z paskiem zadań — klawisz ++print-screen++,
potem wklejenie do Painta i zapis pod nazwą z arkusza. Na zrzucie ma być
widać treść zapytania i wynik. phpMyAdmin pokazuje zapytanie nad tabelą
z wynikiem — jeśli wynik jest długi, przewiń tak, żeby było widać jedno
i drugie.

!!! warning "Wycinek to nie zrzut całego ekranu"

    ++win+shift+s++ domyślnie wycina prostokąt — bez paska zadań. Jeśli
    arkusz prosi o zrzut ekranu, użyj ++print-screen++ albo w narzędziu
    *Wycinanie* wybierz tryb pełnoekranowy.

!!! question "Ćwiczenie 3. Stanowisko jak na egzaminie · wymagania konieczne"

    1. Utwórz w phpMyAdminie bazę `kino` z kodowaniem `utf8mb4_general_ci`
       i zaimportuj do niej plik [kino.sql](../pliki/kino.sql).
    2. Zrób zrzut całego ekranu z listą tabel bazy `kino` po imporcie —
       zapisz go jako `import.png`.
    3. Utwórz plik `kwerendy.txt` i wykonaj w phpMyAdminie zapytanie z
       ćwiczenia 2 a. Zapisz je w pliku jako „Zapytanie 1”, a wynik — na
       zrzucie `kw1.png`.
    4. Zmierz, ile trwało wszystko od otwarcia phpMyAdmina do zapisania
       `kw1.png`. Wpisz czas do karty.

    ??? tip "Podpowiedź 1"

        Bazę zakładasz w zakładce **Bazy danych** (albo *Nowa* w panelu po
        lewej). Kodowanie wybierasz z listy obok nazwy — nie zostawiaj
        domyślnego.

    ??? tip "Podpowiedź 2"

        Import robisz, gdy **zaznaczona jest baza `kino`** — inaczej phpMyAdmin
        zgłosi, że nie wybrano bazy. Plik nie zakłada bazy sam, tylko tabele.

    ??? tip "Podpowiedź 3"

        Zapytanie wpisujesz w zakładce **SQL** bazy `kino`, wykonujesz
        przyciskiem *Wykonaj*, a dopiero gdy wynik jest dobry, kopiujesz je
        do `kwerendy.txt` i robisz zrzut.

## 4. Zapytania do jednej tabeli

To pierwsze zapytanie z arkusza i najpewniejsze punkty. Typowe elementy:
wybrane kolumny, warunek złożony z `AND` i `OR`, `LIKE`, `BETWEEN`,
sortowanie po jednej albo kilku kolumnach, `LIMIT`, funkcja agregująca bez
grupowania.

!!! example "Przewiduj"

    Ile wierszy zwróci `SELECT COUNT(*), COUNT(ocena) FROM film;` i jakie
    będą w nim liczby?

    ??? success "Przewiduj, potem sprawdź wynik"

        **Jeden wiersz: 10 i 8.** `COUNT(*)` liczy wiersze, `COUNT(ocena)` —
        tylko wartości różne od `NULL`. Funkcja agregująca bez `GROUP BY`
        zawsze zwraca jeden wiersz dla całej tabeli.

!!! question "Ćwiczenie 4. Jedna tabela · wymagania podstawowe"

    a) Wybierz jedynie tytuł i ocenę filmów z oceną **co najmniej 7,5**,
    od najlepiej ocenianego.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT tytul, ocena FROM film WHERE ocena &gt;= 7.5 ORDER BY ocena DESC;"></div>

    b) Wybierz jedynie tytuły filmów, które zaczynają się na literę **D** albo **R**.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT tytul FROM film WHERE tytul LIKE 'D%' OR tytul LIKE 'R%';"></div>

    c) Wybierz jedynie datę, godzinę i salę seansów z biletem w cenie
    **od 20 do 24 zł**, posortowane według daty, a w obrębie dnia — według godziny.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT data_seansu, godzina, sala FROM seans WHERE cena_biletu BETWEEN 20 AND 24 ORDER BY data_seansu, godzina;"></div>

    d) Wybierz jedynie tytuł i czas trwania **trzech najdłuższych** filmów.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT tytul, czas_trwania FROM film ORDER BY czas_trwania DESC LIMIT 3;"></div>

    e) Policz, ile biletów sprzedano na wszystkie seanse razem, i jaka jest
    średnia cena biletu. Kolumny nazwij `bilety` i `srednia_cena`.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT SUM(sprzedane) AS bilety, AVG(cena_biletu) AS srednia_cena FROM seans;"></div>

    f) Wybierz jedynie tytuły filmów, które **nie mają jeszcze oceny**.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT tytul FROM film WHERE ocena IS NULL;"></div>

    ??? tip "Podpowiedź 1"

        Zanim napiszesz zapytanie, podkreśl w poleceniu słowa z tabeli
        w sekcji 2: „co najmniej”, „zaczynają się”, „od … do”, „trzech
        najdłuższych”, „nie mają”.

    ??? tip "Podpowiedź 2"

        „Co najmniej 7,5” to `>= 7.5` — z kropką, nie przecinkiem. Dwa
        warunki `LIKE` łączysz przez `OR`, bo tytuł nie zaczyna się na dwie
        litery naraz.

    ??? tip "Podpowiedź 3"

        c) `… WHERE cena_biletu BETWEEN 20 AND 24 ORDER BY data_seansu, godzina;`
        d) `ORDER BY czas_trwania DESC LIMIT 3` · f) `WHERE ocena IS NULL`.

## 5. Zapytania z relacją i grupowaniem

Drugie zapytanie z arkusza zwykle łączy dwie tabele. Schemat jest zawsze
ten sam: `FROM` pierwsza tabela, `JOIN` druga, `ON` klucz obcy = klucz
główny. Gdy kolumna o tej samej nazwie jest w obu tabelach, poprzedzasz ją
nazwą tabeli albo aliasem.

```sql
SELECT film.tytul, gatunek.nazwa
FROM film JOIN gatunek ON film.id_gatunku = gatunek.id_gatunku;
```

!!! example "Przewiduj"

    Oba zapytania liczą filmy w każdym gatunku przez `LEFT JOIN`. Co pokaże
    każde z nich przy gatunku **Musical**, do którego nie ma żadnego filmu?

    ```sql
    -- A
    SELECT g.nazwa, COUNT(*) FROM gatunek g
    LEFT JOIN film f ON g.id_gatunku = f.id_gatunku GROUP BY g.id_gatunku, g.nazwa;

    -- B
    SELECT g.nazwa, COUNT(f.id_filmu) FROM gatunek g
    LEFT JOIN film f ON g.id_gatunku = f.id_gatunku GROUP BY g.id_gatunku, g.nazwa;
    ```

    ??? success "Przewiduj, potem sprawdź wynik"

        **A pokaże 1, B pokaże 0.** `LEFT JOIN` zostawia Musical z jednym
        wierszem, w którym kolumny filmu mają `NULL`. `COUNT(*)` liczy ten
        wiersz, `COUNT(f.id_filmu)` — nie, bo pomija `NULL`. Prawdziwa liczba
        filmów to 0.

!!! question "Ćwiczenie 5. Relacje i grupowanie · wymagania podstawowe i rozszerzające"

    a) Wybierz tytuł filmu oraz nazwę jego gatunku, wykorzystując relację.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT film.tytul, gatunek.nazwa FROM film JOIN gatunek ON film.id_gatunku = gatunek.id_gatunku;"></div>

    b) Wybierz tytuł filmu, datę i godzinę seansów w **sali 2**, posortowane
    według daty i godziny. Użyj aliasów `s` i `f`.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT f.tytul, s.data_seansu, s.godzina FROM seans s JOIN film f ON s.id_filmu = f.id_filmu WHERE s.sala = 2 ORDER BY s.data_seansu, s.godzina;"></div>

    c) Wybierz tytuły filmów, które **nie mają żadnego seansu**.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT f.tytul FROM film f LEFT JOIN seans s ON f.id_filmu = s.id_filmu WHERE s.id_seansu IS NULL;"></div>

    d) Dla każdego gatunku wyświetl jego nazwę i liczbę filmów — **także
    gatunki bez filmów**. Kolumnę z liczbą nazwij `liczba_filmow`.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT g.nazwa, COUNT(f.id_filmu) AS liczba_filmow FROM gatunek g LEFT JOIN film f ON g.id_gatunku = f.id_gatunku GROUP BY g.id_gatunku, g.nazwa;"></div>

    e) Wyświetl tytuł i łączną liczbę sprzedanych biletów (`bilety`) tylko
    dla filmów, na które sprzedano **więcej niż 100** biletów, od największej liczby.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT f.tytul, SUM(s.sprzedane) AS bilety FROM film f JOIN seans s ON f.id_filmu = s.id_filmu GROUP BY f.id_filmu, f.tytul HAVING SUM(s.sprzedane) &gt; 100 ORDER BY bilety DESC;"></div>

    f) **Wymagania dopełniające.** Dla każdego gatunku, który miał seanse,
    policz przychód ze sprzedaży biletów (`przychod` = suma
    `sprzedane × cena_biletu`), od największego. Potrzebne są trzy tabele.

    <div class="sql-trener" data-baza="kino" data-wzorzec="SELECT g.nazwa, SUM(s.sprzedane * s.cena_biletu) AS przychod FROM gatunek g JOIN film f ON f.id_gatunku = g.id_gatunku JOIN seans s ON s.id_filmu = f.id_filmu GROUP BY g.id_gatunku, g.nazwa ORDER BY przychod DESC;"></div>

    ??? tip "Podpowiedź 1"

        c) i d) mają w treści sygnał złączenia zewnętrznego: „nie mają
        żadnego”, „także gatunki bez…”. Tabela, która ma zostać w całości,
        stoi po lewej stronie `LEFT JOIN`.

    ??? tip "Podpowiedź 2"

        e) Warunek na **sumę** nie może stać w `WHERE` — `WHERE` działa,
        zanim powstaną grupy. Idzie do `HAVING SUM(s.sprzedane) > 100`.

    ??? tip "Podpowiedź 3"

        f) `gatunek` i `seans` nie mają wspólnej kolumny — łączy je `film`:
        `FROM gatunek g JOIN film f ON f.id_gatunku = g.id_gatunku JOIN seans s ON s.id_filmu = f.id_filmu`,
        potem `GROUP BY g.id_gatunku, g.nazwa` i `ORDER BY przychod DESC`.

## 6. Polecenia, które zmieniają dane i strukturę

Polecenie zmieniające dane nie zwraca tabeli — phpMyAdmin pokazuje tylko
komunikat, ile wierszy się zmieniło. Żeby zrzut coś dowodził, po `UPDATE`,
`INSERT` albo `DELETE` wykonaj `SELECT`, który pokazuje zmienione wiersze —
chyba że arkusz każe zrobić zrzut samego komunikatu.

| Polecenie z arkusza | SQL |
| --- | --- |
| „zmieniające cenę biletu…”, „podnieś o 10 %” | `UPDATE tabela SET kolumna = … WHERE …;` |
| „dodające do tabeli film nowy rekord…” | `INSERT INTO tabela (kolumny) VALUES (wartości);` |
| „usuwające seanse, na które…” | `DELETE FROM tabela WHERE …;` |
| „dodające do tabeli kolumnę…” | `ALTER TABLE tabela ADD kolumna TYP;` |
| „tworzące tabelę…” | `CREATE TABLE …` z kluczem głównym i obcym |

!!! danger "`UPDATE` i `DELETE` zawsze z `WHERE`"

    `UPDATE seans SET cena_biletu = 30;` bez warunku zmienia **wszystkie**
    seanse. Na egzaminie nie ma przycisku „Cofnij” — gdy to się stanie,
    usuwasz tabele i importujesz plik jeszcze raz.

!!! example "Przewiduj"

    W phpMyAdminie, na bazie `kino`, wykonujesz `DELETE FROM gatunek WHERE id_gatunku = 1;`.
    Do gatunku 1 (Komedia) należą dwa filmy. Co się stanie?

    ??? success "Przewiduj, potem sprawdź wynik"

        MariaDB **odmówi** i zgłosi błąd `#1451 - Cannot delete or update a parent row: a foreign key constraint fails`.
        Klucz obcy w tabeli `film` pilnuje, żeby film nie wskazywał na
        gatunek, którego nie ma. Najpierw trzeba usunąć albo przepiąć filmy.

!!! question "Ćwiczenie 6. Zmiana danych i struktury · wymagania rozszerzające"

    W trenerze wykonaj polecenie **razem z `SELECT`-em**, który pokazuje
    wynik — tak, jak stoi w polu na starcie. Jeśli coś pójdzie nie tak,
    kliknij **Przywróć bazę** i zacznij od nowa: drugie `UPDATE` obniżyłoby
    ceny jeszcze raz.

    a) Seanse przed godziną 13:00 są tańsze: **obniż cenę biletu o 4 zł** dla
    seansów, które zaczynają się przed `'13:00'`. Pokaż numer, godzinę i nową cenę tych seansów.

    <div class="sql-trener" data-baza="kino" data-start="UPDATE seans SET … WHERE …;&#10;SELECT id_seansu, godzina, cena_biletu FROM seans WHERE godzina &lt; '13:00';" data-wzorzec="UPDATE seans SET cena_biletu = cena_biletu - 4 WHERE godzina &lt; '13:00'; SELECT id_seansu, godzina, cena_biletu FROM seans WHERE godzina &lt; '13:00';"></div>

    b) Dodaj film „Zimowy bal” z 2026 roku, 96 minut, gatunek 6 (Musical),
    bez oceny. Numer filmu nada baza. Pokaż tytuł, gatunek i ocenę filmów z 2026 roku.

    <div class="sql-trener" data-baza="kino" data-start="INSERT INTO film (…) VALUES (…);&#10;SELECT tytul, id_gatunku, ocena FROM film WHERE rok_produkcji = 2026;" data-wzorzec="INSERT INTO film (tytul, rok_produkcji, czas_trwania, id_gatunku) VALUES ('Zimowy bal', 2026, 96, 6); SELECT tytul, id_gatunku, ocena FROM film WHERE rok_produkcji = 2026;"></div>

    c) Usuń seanse, na które sprzedano **mniej niż 15** biletów. Pokaż, ile
    seansów zostało (kolumna `seanse`).

    <div class="sql-trener" data-baza="kino" data-start="DELETE FROM seans WHERE …;&#10;SELECT COUNT(*) AS seanse FROM seans;" data-wzorzec="DELETE FROM seans WHERE sprzedane &lt; 15; SELECT COUNT(*) AS seanse FROM seans;"></div>

    d) Dodaj do tabeli `film` kolumnę `kraj` — tekst do 30 znaków. Pokaż
    tytuł i kraj filmu nr 1.

    <div class="sql-trener" data-baza="kino" data-start="ALTER TABLE film ADD …;&#10;SELECT tytul, kraj FROM film WHERE id_filmu = 1;" data-wzorzec="ALTER TABLE film ADD COLUMN kraj VARCHAR(30); SELECT tytul, kraj FROM film WHERE id_filmu = 1;"></div>

    e) **Wymagania rozszerzające, w phpMyAdminie, na bazie `kino`.** Kino
    chce przyjmować rezerwacje. Każda rezerwacja dotyczy **jednego seansu**,
    ma imię i nazwisko widza (do 40 i 60 znaków, oba wymagane), liczbę
    miejsc (liczba całkowita, wymagana) i datę złożenia. Numer rezerwacji ma
    się nadawać sam. Narysuj w karcie związek między `seans` a `rezerwacja`
    (który koniec to „jeden”, który „wiele”), napisz `CREATE TABLE rezerwacja`
    z kluczem głównym i kluczem obcym do `seans`, wykonaj je i zrób zrzut
    struktury tabeli.

    ??? tip "Podpowiedź 1"

        a) Godzina to tekst w formacie `'GG:MM'`, więc warunek to
        `godzina < '13:00'`. Nowa cena to stara minus 4: `SET cena_biletu = cena_biletu - 4`.

    ??? tip "Podpowiedź 2"

        b) Wymieniasz kolumny, którym dajesz wartości — numeru i oceny nie
        podajesz: `INSERT INTO film (tytul, rok_produkcji, czas_trwania, id_gatunku) VALUES (…);`.
        e) Klucz obcy ma ten sam typ co klucz, na który wskazuje — `id_seansu` w `seans` to `INT`.

    ??? tip "Podpowiedź 3"

        e) Szkielet: `CREATE TABLE rezerwacja (id_rezerwacji INT NOT NULL AUTO_INCREMENT PRIMARY KEY, id_seansu INT NOT NULL, …, FOREIGN KEY (id_seansu) REFERENCES seans(id_seansu));`
        — w miejsce kropek imię, nazwisko, liczba miejsc i data z typami i `NOT NULL`.

## 7. Konta i uprawnienia

Dwa ostatnie zapytania z arkusza to zwykle założenie konta i nadanie mu
uprawnień. Są schematyczne — jeśli znasz składnię, robisz je w kilka minut.

```sql
CREATE USER 'kasjer'@'localhost' IDENTIFIED BY 'Bilet2026!';
GRANT SELECT, INSERT, UPDATE ON kino.seans TO 'kasjer'@'localhost';
GRANT SELECT ON kino.film TO 'kasjer'@'localhost';
SHOW GRANTS FOR 'kasjer'@'localhost';
```

| Element | Na co uważać |
| --- | --- |
| `'kasjer'@'localhost'` | użytkownik **i host** — w każdym poleceniu ten sam; nazwa w apostrofach |
| `IDENTIFIED BY '…'` | hasło **dokładnie** z arkusza, w apostrofach |
| `SELECT, INSERT, UPDATE` | tylko te uprawnienia, o które prosi polecenie — nie `ALL PRIVILEGES` „na zapas” |
| `ON kino.seans` | baza **i tabela**; `kino.*` to wszystkie tabele bazy |
| `SHOW GRANTS FOR …` | pokazuje, co użytkownik naprawdę ma — dobre do zrzutu i do sprawdzenia się |

!!! example "Przewiduj"

    Konto `'kasjer'@'localhost'` już istnieje. Co się stanie po wykonaniu
    `GRANT SELECT ON kino.film TO 'kasjer';` — bez `@'localhost'`?

    ??? success "Przewiduj, potem sprawdź wynik"

        Błąd `#1133 - Can't find any matching row in the user table`.
        Bez hosta MariaDB szuka konta `'kasjer'@'%'` — a takiego nie ma.
        Użytkownik to para nazwa i host, więc host piszesz w każdym poleceniu.

!!! question "Ćwiczenie 7. Konto dla kasjera · wymagania rozszerzające"

    W phpMyAdminie, w zakładce **SQL** (na poziomie serwera albo bazy `kino`):

    1. Utwórz użytkownika `kasjer` na `localhost` z hasłem `Bilet2026!`.
    2. Nadaj mu uprawnienia `SELECT`, `INSERT` i `UPDATE` do tabeli `seans`
       oraz `SELECT` do tabeli `film` w bazie `kino`.
    3. Wykonaj `SHOW GRANTS` dla tego użytkownika i zrób zrzut całego ekranu.
    4. Odbierz mu uprawnienie `INSERT` do tabeli `seans` i jeszcze raz
       wykonaj `SHOW GRANTS`.
    5. Na koniec usuń konto: `DROP USER 'kasjer'@'localhost';` — żeby
       następna osoba przy tym komputerze mogła wykonać ćwiczenie od zera.

    ??? tip "Podpowiedź 1"

        Jeśli `CREATE USER` zgłasza `#1396 - Operation CREATE USER failed`,
        konto już istnieje — ktoś robił ćwiczenie przed tobą. Usuń je
        poleceniem z punktu 5 i zacznij od nowa.

    ??? tip "Podpowiedź 2"

        Uprawnienia do dwóch różnych tabel nadajesz dwoma poleceniami `GRANT`.
        Odbieranie: `REVOKE … ON … FROM …` — `FROM`, nie `TO`.

    ??? tip "Podpowiedź 3"

        `REVOKE INSERT ON kino.seans FROM 'kasjer'@'localhost';` — po nim
        `SHOW GRANTS` pokazuje przy tabeli `seans` już tylko `SELECT, UPDATE`.

## 8. Arkusz próbny A — Schronisko

Pracujesz **45 minut**, tak jak na egzaminie: bez notatek, bez tej strony
(poza treścią arkusza), bez internetu i bez trenera. Nauczyciel zapisuje na
tablicy godzinę startu. Pliki zapisujesz w folderze, który poda nauczyciel.

!!! abstract "Arkusz próbny A · część: baza danych"

    Schronisko dla zwierząt prowadzi bazę podopiecznych. Każde zwierzę ma
    przypisanego jednego opiekuna-wolontariusza; opiekun może mieć pod opieką
    kilka zwierząt. Kolumna `adoptowany` ma wartość 1, gdy zwierzę znalazło
    już dom, a 0 — gdy nadal czeka.

    ```text
    opiekun (id_opiekuna PK, imie, nazwisko, telefon)
    zwierze (id_zwierzecia PK, imie, gatunek, rasa, wiek, data_przyjecia,
             adoptowany, id_opiekuna FK → opiekun)
    ```

    Za pomocą narzędzia phpMyAdmin wykonaj operacje na bazie danych:

    - utwórz bazę danych o nazwie `schronisko` z kodowaniem
      `utf8mb4_general_ci`;
    - do bazy zaimportuj tabele z pliku
      [schronisko.sql](../pliki/schronisko.sql);
    - wykonaj zrzut ekranu po imporcie i zapisz go jako `import`
      (format PNG albo JPEG); na zrzucie ma być widać listę tabel;
    - zapisz zapytania SQL realizujące poniższe operacje w pliku
      `kwerendy.txt`; wykonaj zrzuty ekranu z wynikami zapytań i zapisz je
      jako `kw1`, `kw2`, `kw3`, `kw4`. Zrzuty mają obejmować cały ekran,
      z paskiem zadań, i pokazywać treść zapytania oraz wynik.

    **Zapytanie 1:** wybierające jedynie imię, rasę i wiek psów, które nie
    zostały jeszcze adoptowane; wynik posortowany rosnąco według wieku.

    **Zapytanie 2:** wybierające jedynie imię zwierzęcia oraz imię
    i nazwisko jego opiekuna — tylko dla kotów; zapytanie wykorzystuje relację.

    **Zapytanie 3:** tworzące użytkownika `wolontariusz` na serwerze
    `localhost` z hasłem `Lapa2026!`.

    **Zapytanie 4:** nadające użytkownikowi `wolontariusz` uprawnienia do
    wybierania i aktualizowania danych w tabeli `zwierze` bazy `schronisko`.

??? success "Kryteria oceny arkusza A — otwórz dopiero po oddaniu plików"

    Punktacja tego treningu (nasza, nie egzaminacyjna) — **10 punktów**.
    Sprawdzasz swoje pliki, nie pamięć.

    | Element | Kryterium | Pkt |
    | --- | --- | :---: |
    | Import | baza `schronisko` istnieje, ma dwie tabele z danymi; zrzut `import` pokazuje listę tabel | 1 |
    | Zapytanie 1 | tylko trzy kolumny: imię, rasa, wiek; warunek na gatunek **i** na brak adopcji; sortowanie rosnące po wieku; wynik: **5 wierszy**, od Tosi (1 rok) do Reksia (9 lat) | 2 |
    | Zapytanie 2 | imię zwierzęcia, imię i nazwisko opiekuna; złączenie po `id_opiekuna`; warunek na koty; wynik: **5 wierszy** | 2 |
    | Zapytanie 3 | użytkownik `wolontariusz`, host `localhost`, hasło `Lapa2026!` — bez literówek | 1 |
    | Zapytanie 4 | dokładnie dwa uprawnienia: wybieranie i aktualizacja; tylko tabela `zwierze` w bazie `schronisko`; ten sam użytkownik i host | 1 |
    | Plik `kwerendy.txt` | cztery zapytania, ponumerowane, identyczne z tymi na zrzutach | 1 |
    | Zrzuty `kw1`–`kw4` | cały ekran z paskiem zadań, widać zapytanie i wynik, nazwy plików jak w arkuszu | 1 |
    | Czas | wszystko gotowe w 45 minut | 1 |

    Wynik wpisz do zadania 8 karty — razem z tym, gdzie straciłeś punkty i dlaczego.

## 9. Arkusz próbny B i analiza błędów

Ostatnia lekcja: drugi arkusz na czas, w tych samych warunkach. Potem nie
tylko liczysz punkty, ale szukasz **przyczyny** każdej straty — to ona
mówi, co ćwiczyć przed egzaminem.

!!! abstract "Arkusz próbny B · część: baza danych"

    Wypożyczalnia sprzętu narciarskiego zapisuje, kto i na ile dni
    wypożyczył sprzęt. Jedno wypożyczenie to jedna sztuka sprzętu dla
    jednego klienta.

    ```text
    sprzet       (id_sprzetu PK, nazwa, rodzaj, cena_za_dobe)
    klient       (id_klienta PK, imie, nazwisko, miasto)
    wypozyczenie (id_wypozyczenia PK, id_sprzetu FK → sprzet,
                  id_klienta FK → klient, data_wypozyczenia, liczba_dni)
    ```

    Za pomocą narzędzia phpMyAdmin wykonaj operacje na bazie danych:

    - utwórz bazę danych o nazwie `wypozyczalnia` z kodowaniem
      `utf8mb4_general_ci`; zaimportuj do niej tabele z pliku
      [wypozyczalnia.sql](../pliki/wypozyczalnia.sql);
    - wykonaj zrzut ekranu po imporcie i zapisz go jako `import`;
    - zapisz zapytania SQL w pliku `kwerendy.txt`, a zrzuty z wynikami jako
      `kw1`, `kw2`, `kw3`, `kw4` — cały ekran, z paskiem zadań. Przy
      zapytaniach 3 i 4 na zrzucie ma być widać komunikat phpMyAdmina po
      wykonaniu polecenia.

    **Zapytanie 1:** wybierające rodzaj sprzętu oraz liczbę sztuk sprzętu
    każdego rodzaju; kolumnę z liczbą nazwij `liczba`.

    **Zapytanie 2:** wybierające jedynie nazwisko klienta, nazwę sprzętu
    i liczbę dni — tylko dla wypożyczeń dłuższych niż 3 dni; wynik
    posortowany alfabetycznie według nazwiska; zapytanie wykorzystuje relacje.

    **Zapytanie 3:** podnoszące o 10 % cenę za dobę wszystkich nart (rodzaj `narty`).

    **Zapytanie 4:** dodające do tabeli `klient` kolumnę `telefon` typu
    tekstowego o długości do 15 znaków.

??? success "Kryteria oceny arkusza B — otwórz dopiero po oddaniu plików"

    Punktacja tego treningu (nasza, nie egzaminacyjna) — **10 punktów**.

    | Element | Kryterium | Pkt |
    | --- | --- | :---: |
    | Import | baza `wypozyczalnia`, trzy tabele z danymi; zrzut `import` | 1 |
    | Zapytanie 1 | rodzaj i `COUNT(*)` z aliasem `liczba`; `GROUP BY rodzaj`; wynik: **4 wiersze** (buty 2, kask 2, narty 3, snowboard 1) | 2 |
    | Zapytanie 2 | trzy tabele złączone po obu kluczach obcych; warunek `liczba_dni > 3`; sortowanie po nazwisku; wynik: **6 wierszy** | 2 |
    | Zapytanie 3 | `UPDATE` z mnożeniem przez 1,1 i warunkiem na rodzaj; zmienione **3 wiersze** — ceny nart 49,50, 55,00 i 38,50 zł | 1 |
    | Zapytanie 4 | `ALTER TABLE klient ADD telefon VARCHAR(15)`; struktura tabeli ma nową kolumnę | 1 |
    | Plik `kwerendy.txt` | cztery zapytania, ponumerowane, identyczne z tymi na zrzutach | 1 |
    | Zrzuty `kw1`–`kw4` | cały ekran z paskiem zadań, widać zapytanie i wynik albo komunikat | 1 |
    | Czas | wszystko gotowe w 45 minut | 1 |

!!! question "Ćwiczenie 8. Analiza własnych błędów · wymagania dopełniające"

    Weź oba arkusze i dla każdego straconego punktu wpisz do karty
    (zadanie 10): co poszło źle, **dlaczego** (nie znałem składni / źle
    przeczytałem polecenie / zabrakło czasu / błąd w dokumentacji) i które
    ćwiczenie z tej strony to ćwiczy. Na końcu ułóż plan na tydzień przed
    egzaminem: trzy konkretne rzeczy do powtórzenia, każda z ćwiczeniem
    i czasem, w którym chcesz się zmieścić.

    ??? tip "Podpowiedź 1"

        Zacznij od tabeli kryteriów: przy każdym wierszu, w którym nie masz
        kompletu punktów, zapisz, co dokładnie było inaczej niż w kryterium.

    ??? tip "Podpowiedź 2"

        Przyczyna „nie wiedziałem” i przyczyna „źle przeczytałem polecenie”
        wymagają innego treningu. Pierwszą leczy powtórka tematu z działu,
        drugą — ćwiczenie 1 i tabela z sekcji 2.

    ??? tip "Podpowiedź 3"

        Przykład wpisu: „Zapytanie 2 w arkuszu B — 1 pkt mniej. Posortowałem
        po nazwie sprzętu, a nie po nazwisku: nie podkreśliłem słowa
        »według nazwiska«. Ćwiczę: ćwiczenie 1 i 5 b, cel — 3 minuty na zapytanie.”

## Najczęstsze błędy

Komunikaty pochodzą z MariaDB — tak, jak pokazuje je phpMyAdmin.

| Objaw | Przyczyna | Co zrobić |
| --- | --- | --- |
| `#1064 - You have an error in your SQL syntax … near '…'` | literówka, przecinek przed `FROM`, niezamknięty apostrof, klauzule w złej kolejności | czytaj fragment po słowie `near` — błąd jest tuż przed nim; kolejność: `SELECT … FROM … JOIN … WHERE … GROUP BY … HAVING … ORDER BY … LIMIT` |
| `#1054 - Unknown column 'tytl'` | literówka w nazwie kolumny albo kolumna z innej tabeli | sprawdź nazwę w strukturze tabeli; przy złączeniu — czy ta tabela jest w `FROM`/`JOIN` |
| `#1052 - Column 'id_filmu' … is ambiguous` | kolumna o tej nazwie jest w obu złączonych tabelach | poprzedź ją nazwą tabeli albo aliasem: `f.id_filmu` |
| `#1146 - Table 'kino.filmy' doesn't exist` | zła nazwa tabeli albo zaznaczona inna baza | sprawdź nazwę po lewej stronie phpMyAdmina i wybraną bazę |
| `#1111 - Invalid use of group function` | funkcja agregująca w `WHERE` | warunek na `SUM`, `COUNT`, `AVG` przenieś do `HAVING` |
| `WHERE ocena = NULL` zwraca pusty wynik, bez błędu | porównanie z `NULL` nigdy nie jest prawdą | `IS NULL` albo `IS NOT NULL` |
| `#1136 - Column count doesn't match value count` | w `INSERT` bez listy kolumn podano mniej wartości, niż ma tabela | wypisz kolumny: `INSERT INTO film (tytul, …) VALUES (…)` |
| `#1451 - Cannot delete or update a parent row` | usuwasz wiersz, na który wskazuje klucz obcy | najpierw usuń albo przepnij wiersze z tabeli podrzędnej |
| `#1396 - Operation CREATE USER failed` | takie konto już istnieje | sprawdź nazwę i host; na treningu usuń konto `DROP USER` |
| `#1133 - Can't find any matching row in the user table` | w `GRANT` pominięty host albo inny niż przy `CREATE USER` | ten sam `'nazwa'@'localhost'` w każdym poleceniu |
| zapytanie z `GROUP BY` działa, ale kolumna obok liczby ma przypadkową wartość | w `SELECT` jest kolumna, której nie ma w `GROUP BY` ani w funkcji — MariaDB tego nie zgłasza | w `SELECT` zostaw tylko kolumny z `GROUP BY` i funkcje agregujące |
| zrzut bez paska zadań, wycinek okna | ++win+shift+s++ zamiast ++print-screen++ | cały ekran: ++print-screen++ i zapis w Paincie |

---

## Sprawdź się

<div class="quiz" markdown="0">
<script type="application/json">
[
  {
    "pytanie": "Polecenie: „zapytanie wybierające jedynie tytuł i rok produkcji filmów”. Co jest błędem?",
    "opcje": [
      "SELECT tytul, rok_produkcji FROM film;",
      "SELECT * FROM film;",
      "SELECT film.tytul, film.rok_produkcji FROM film;",
      "SELECT tytul AS tytul, rok_produkcji FROM film;"
    ],
    "poprawna": 1,
    "wyjasnienie": "„Jedynie” znaczy: tylko te kolumny. SELECT * pokazuje wszystkie kolumny tabeli. Pozostałe zapytania są poprawne — prefiks tabeli i alias o tej samej nazwie niczego nie zmieniają."
  },
  {
    "pytanie": "Które sformułowanie z arkusza wymaga LEFT JOIN?",
    "opcje": [
      "„tytuł filmu oraz nazwę gatunku”",
      "„posortowane według daty”",
      "„dla każdego gatunku liczbę filmów, także gatunki bez filmów”",
      "„filmy z oceną powyżej 7”"
    ],
    "poprawna": 2,
    "wyjasnienie": "„Także … bez …” to sygnał, że w wyniku mają zostać wiersze bez pary w drugiej tabeli. Zwykły JOIN by je odrzucił."
  },
  {
    "pytanie": "Gdzie postawisz warunek „tylko filmy, na które sprzedano łącznie więcej niż 100 biletów”?",
    "opcje": [
      "W WHERE, przed GROUP BY",
      "W ON przy złączeniu",
      "W ORDER BY",
      "W HAVING, po GROUP BY"
    ],
    "poprawna": 3,
    "wyjasnienie": "Łączna liczba to wynik SUM, a suma istnieje dopiero po utworzeniu grup. WHERE filtruje pojedyncze wiersze przed grupowaniem — SUM w WHERE kończy się błędem #1111."
  },
  {
    "pytanie": "Ile wierszy zwróci SELECT COUNT(*) FROM film; dla tabeli z 10 filmami?",
    "opcje": [
      "1",
      "10",
      "0",
      "Tyle, ile jest gatunków"
    ],
    "poprawna": 0,
    "wyjasnienie": "Funkcja agregująca bez GROUP BY zwraca jeden wiersz dla całej tabeli — z liczbą 10."
  },
  {
    "pytanie": "Arkusz prosi o zrzut ekranu z wynikiem zapytania. Który zrzut jest poprawny?",
    "opcje": [
      "Wycinek z samą tabelą wyników",
      "Cały ekran z paskiem zadań, z treścią zapytania i wynikiem",
      "Zdjęcie ekranu telefonem",
      "Zrzut okna przeglądarki bez paska adresu"
    ],
    "poprawna": 1,
    "wyjasnienie": "Zrzut ma pokazywać cały ekran z paskiem zadań, a na nim zapytanie i wynik. Wycinek nie spełnia warunku „cały ekran”."
  },
  {
    "pytanie": "Konto utworzono jako 'kasjer'@'localhost'. Które polecenie nada mu uprawnienie bez błędu?",
    "opcje": [
      "GRANT SELECT ON kino.film TO 'kasjer';",
      "GRANT SELECT ON kino.film FROM 'kasjer'@'localhost';",
      "GRANT SELECT ON kino.film TO 'kasjer'@'localhost';",
      "GRANT SELECT TO 'kasjer'@'localhost' ON kino.film;"
    ],
    "poprawna": 2,
    "wyjasnienie": "Bez hosta MariaDB szuka konta 'kasjer'@'%' i zgłasza #1133. FROM jest w REVOKE, nie w GRANT, a ON stoi przed TO."
  },
  {
    "pytanie": "Polecenie: „nadające użytkownikowi uprawnienia do wybierania i aktualizowania danych w tabeli zwierze”. Które uprawnienia nadajesz?",
    "opcje": [
      "ALL PRIVILEGES",
      "SELECT, INSERT",
      "SELECT, UPDATE, DELETE",
      "SELECT, UPDATE"
    ],
    "poprawna": 3,
    "wyjasnienie": "Wybieranie to SELECT, aktualizowanie to UPDATE. Więcej uprawnień niż w poleceniu to błąd — egzaminator sprawdza, czy nadano dokładnie te."
  },
  {
    "pytanie": "Po UPDATE phpMyAdmin pokazuje tylko komunikat o liczbie zmienionych wierszy. Jak udowodnić na zrzucie, że ceny są dobre?",
    "opcje": [
      "Wykonać SELECT pokazujący zmienione wiersze",
      "Wykonać UPDATE jeszcze raz",
      "Wpisać nowe ceny do pliku kwerendy.txt",
      "Nie da się — UPDATE nie ma wyniku"
    ],
    "poprawna": 0,
    "wyjasnienie": "SELECT po UPDATE pokazuje nowe wartości. Drugie UPDATE zmieniłoby ceny jeszcze raz, np. podniosło je o kolejne 10 %."
  },
  {
    "pytanie": "Zapytanie działa w phpMyAdminie, ale w kwerendy.txt zapisałeś wcześniejszą wersję z błędem. Co sprawdzi egzaminator?",
    "opcje": [
      "Tylko zrzut ekranu",
      "Tylko wynik w bazie",
      "To, co jest w oddanych plikach — plik i zrzut muszą się zgadzać",
      "Nic — wystarczy, że zapytanie działało"
    ],
    "poprawna": 2,
    "wyjasnienie": "Punkty przyznaje się za to, co widać w oddanych plikach. Dlatego zapytanie kopiujesz do pliku dopiero wtedy, gdy wynik jest dobry, i przy każdej poprawce aktualizujesz oba miejsca."
  },
  {
    "pytanie": "Do gatunku Komedia należą dwa filmy. Co zrobi MariaDB po DELETE FROM gatunek WHERE nazwa = 'Komedia'; ?",
    "opcje": [
      "Usunie gatunek i oba filmy",
      "Usunie gatunek, a filmy dostaną NULL w id_gatunku",
      "Odmówi z błędem #1451 — klucz obcy w tabeli film wskazuje na ten gatunek",
      "Usunie tylko pierwszy film"
    ],
    "poprawna": 2,
    "wyjasnienie": "Klucz obcy bez ON DELETE CASCADE ani SET NULL blokuje usunięcie wiersza, na który coś wskazuje."
  }
]
</script>
</div>

---

## Karta pracy

To jest **praca obowiązkowa**. Wypełniasz ją przez osiem lekcji — po każdej
lekcji zadanie z planu na górze strony. Na koniec pobierz gotowy dokument
Worda i oddaj go przez **Zadania domowe w Dzienniku VULCAN** (albo kliknij
**Wyślij do nauczyciela**, jeśli przycisk jest pod kartą). Termin:
**najbliższa lekcja po ósmej lekcji tego tematu**; zasady terminu
dodatkowego opisuje strona [wymagań edukacyjnych](../dzial-1/wymagania-i-bhp.md).

Zadania w karcie idą od wymagań koniecznych do dopełniających. Ocena wynika
z tego, **dokąd doszedłeś samodzielnie** — na ocenę wyższą muszą być zrobione
także zadania niższych poziomów. Zrzuty z phpMyAdmina wklejasz w pola na
zrzuty.

!!! warning "Pracujesz na ośmiu lekcjach — zapisz postęp"

    Odpowiedzi zostają w **tej przeglądarce, na tym komputerze**. Na koniec
    każdej lekcji zapisz postęp przyciskiem **Zapisz** pod kartą (do pliku
    albo na Dysk), a na następnej — **Wczytaj**, jeśli siedzisz przy innym
    komputerze.

<div class="karta-pracy" data-karta="zadania-egzaminacyjne"></div>

---

*Materiały przygotowane dla uczniów technikum informatycznego (INF.03).
Zapytania i liczby wierszy sprawdzone skryptem `narzedzia/sprawdz_zapytania.py`
oraz na MariaDB; komunikaty błędów skopiowane z MariaDB — listopad 2026.*
