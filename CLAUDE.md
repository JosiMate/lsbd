# CLAUDE.md — lsbd

Instrukcja dla Claude Code. Krótka z założenia: ładuje się do każdej sesji.

Lokalne systemy baz danych, technik informatyk, **INF.03** (MariaDB przez phpMyAdmina). Układ działów idzie za częścią praktyczną egzaminu. MkDocs Material na GitHub Pages (`josimate.github.io/lsbd/`). Repo nie ma AGENTS.md — standard tematu jak w pozostałych serwisach (np. `../inf-lo/AGENTS.md`, sekcja 5 — czytaj tylko ją).

## Zasady — obowiązują zawsze

1. **Commit i push robi Józef.** Nie uruchamiaj `git add`, `git commit`, `git push`
   (są zablokowane w `.claude/settings.json`). Na koniec podaj listę zmienionych plików.
2. **Repozytorium jest publiczne.** Klucze, rozwiązania, scenariusze i prawdziwe arkusze
   sprawdzianów trafiają tylko do `../_materialy-nauczycielskie/<klasa>`, nigdy tutaj.
3. **Nie zmieniaj** `id` pól w kartach pracy, `data-karta`, `id` pytań w bankach ani tekstu
   wierszy w spisach tematów — przeglądarki uczniów trzymają pod nimi postęp.
4. Pliki UTF-8, końce linii pilnuje `.gitattributes`. Zmieniaj fragmenty (Edit), nie
   przepisuj całych plików — w diffie mają być tylko twoje zmiany.
5. **Nie zmyślaj faktów.** Liczby, wersje, nazwy opcji — z repozytorium, z uruchomienia
   albo z pewnego źródła; niepewne wypisz na końcu jako „Do sprawdzenia”.
6. Język: polski, do ucznia per „ty”; polskie cudzysłowy „…”.

## Oszczędzanie tokenów — jak pracować

- **Nie czytaj dużych plików w całości** (README, strony tematów, skrypty JS) — najpierw
  `grep -n` po nagłówkach, potem Read z `offset`/`limit`.
- **Jeden wzorzec, nie kilka.** Przed pisaniem tematu przeczytaj tylko wzorzec wskazany niżej;
  strony tematów mają po 300–650 wierszy, więc i je czytaj fragmentami.
- **Szukaj, zamiast czytać:** Grep/Glob po nazwie, nagłówku, `data-karta`, id pola.
- **Nie otwieraj** plików binarnych ani bibliotek — lista w „Mapie repo”; Read jest dla nich
  zablokowany w `.claude/settings.json`.
- **Sprawdzaj cicho:** `mkdocs build --strict -q` (drukuje tylko ostrzeżenia), raz na końcu;
  JSON przez `python -m json.tool plik.json > /dev/null`. Nie uruchamiaj `mkdocs serve`.
- **Mała zmiana** (literówka, jedna ramka, jedno pytanie) — zrób od razu, bez planu,
  bez podagentów. **Duże zadanie** (nowy temat, dostosowanie do standardu) — najpierw plan
  w 5–8 punktach, potem praca bez przerywania pytaniami o drobiazgi.
- **Krótkie odpowiedzi:** na końcu tylko — co zrobione (2–4 zdania), lista plików do commita,
  „Do sprawdzenia”. Bez streszczania kodu i bez powtarzania treści plików.
- Jedno zadanie = jedna sesja. Po skończeniu Józef robi `/clear`.

## Mapa repo

| Gdzie | Co |
| --- | --- |
| `docs/dzial-N/*.md` | strony tematów; nawigacja z `.nav.yml` (awesome-nav), w `mkdocs.yml` nie ma `nav` |
| `docs/assets/karty/<plik>.json` | karty pracy; identyfikatory z przedrostkiem `lsbd-` |
| `docs/assets/js/sql-trener.js` | trener SQL — źródło prawdy dla danych ćwiczeniowych |
| `docs/pliki/obuwie.sql` | baza ćwiczeniowa w składni MariaDB |
| `narzedzia/` | `sprawdz.py`, `sprawdz_zapytania.py`, `zadania6.py`, `prompty/` |
| **nie czytaj** | `docs/assets/sqljs/`, `docs/assets/js/docx.umd.js`, `Claude outputs/`, `site/` |

## Wymagania edukacyjne — punkt wyjścia każdego tematu

Temat wynika z wymagań na oceny, nie odwrotnie. Zanim cokolwiek napiszesz:

1. **Znajdź wymagania tematu.** Wymagania edukacyjne to zawsze pierwszy temat serwisu (`wymagania-i-bhp.md`) — szczegóły niżej. Czytaj tylko blok jego działu, nie całą stronę.
2. **„O tym temacie”:** godziny, dział i zapisy podstawy programowej przepisz z tabeli działu — kodów nie wymyślaj.
3. **Kryteria sukcesu** (1. osoba) = wymagania na 2–5 dotyczące tego tematu, przełożone na język ucznia. Każde takie wymaganie ma pokrycie w ćwiczeniu, „Przewiduj” albo polu karty pracy.
4. **Stopniowanie ćwiczeń jak w wymaganiach:** konieczne/podstawowe (2–3) → z podpowiedziami (4) → samodzielne, problemowe (5). Wymagania na 6 realizują zadania działowe (`zadania6`), nie temat.
5. **Karta pracy:** pole `poziom` = poziom wymagań, który to pole sprawdza.
6. Wymagań **nie zmieniaj** bez polecenia (to ustalone wymagania przedmiotu). Rozjazd temat ↔ wymagania wpisz do „Do sprawdzenia”.

**Gdzie:** pierwszy temat `docs/dzial-1/wymagania-i-bhp.md` podaje zasady i odsyła do działów; same wymagania na oceny są w `docs/dzial-N/index.md` (Przegląd działu), sekcja „Wymagania na oceny w tym dziale”; wymagania wywodzą się z jednostki INF.03.4 podstawy programowej. Tematy działu są w sekcji „Tematy działu” tej samej strony.

## Wzorzec do naśladowania

- `docs/dzial-4/zamowienia-praktyka.md` — temat w standardzie (rozgrzewka, kryteria, „Przewiduj”, podpowiedzi, trener SQL)

## Sprawdzenie przed oddaniem

```bash
python narzedzia/sprawdz.py
python narzedzia/sprawdz_zapytania.py
mkdocs build --strict -q
```
Każde zapytanie wstawione na stronę (`data-wzorzec`, `data-start`) dopisz do `sprawdz_zapytania.py` z oczekiwaną liczbą wierszy.

## Materiały nauczyciela (poza repozytorium)

`../_materialy-nauczycielskie/` — scenariusze lekcji w Wordzie
(`narzedzia/scenariusze/scen_lib.py` + `wzor-scenariusza.docx`, uruchamianie `python scenariusz_….py`),
klucze do kart (`<klasa>/klucze/*.json`, sprawdzanie `python narzedzia/sprawdz_klucz.py`),
generatory plików do ćwiczeń. Scenariusz robisz tylko na wyraźne polecenie.
