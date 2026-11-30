-- Baza ćwiczeniowa „kino” — serwis lsbd, PCEiKZ Szczucin.
-- Temat „Rozwiązywanie zadań egzaminacyjnych z baz danych”: gatunki, filmy, seanse.
-- Import: phpMyAdmin → Import → wskaż ten plik.
--
-- Plik NIE tworzy bazy. Załóż ją wcześniej ręcznie — o nazwie kino,
-- z kodowaniem utf8mb4_general_ci — i dopiero wtedy zaimportuj tę zawartość.

SET NAMES utf8mb4;

CREATE TABLE gatunek (
  id_gatunku INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nazwa      VARCHAR(40) NOT NULL
);
CREATE TABLE film (
  id_filmu       INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  tytul          VARCHAR(80) NOT NULL,
  rok_produkcji  SMALLINT NOT NULL,
  czas_trwania   SMALLINT NOT NULL,
  id_gatunku     INT,
  ocena          DECIMAL(3,1),
  FOREIGN KEY (id_gatunku) REFERENCES gatunek(id_gatunku)
);
CREATE TABLE seans (
  id_seansu    INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_filmu     INT NOT NULL,
  sala         TINYINT NOT NULL,
  data_seansu  DATE NOT NULL,
  godzina      TIME NOT NULL,
  cena_biletu  DECIMAL(5,2) NOT NULL,
  sprzedane    SMALLINT NOT NULL,
  FOREIGN KEY (id_filmu) REFERENCES film(id_filmu)
);

INSERT INTO gatunek VALUES
 (1,'Komedia'),
 (2,'Dramat'),
 (3,'Animacja'),
 (4,'Thriller'),
 (5,'Dokument'),
 (6,'Musical');
INSERT INTO film VALUES
 (1,'Lato w Szczucinie',2024,98,1,7.4),
 (2,'Ostatni prom',2023,124,2,8.1),
 (3,'Wielka podróż Jeża',2025,85,3,6.9),
 (4,'Cień nad miastem',2022,112,4,7.8),
 (5,'Klasa maturalna',2025,105,1,6.2),
 (6,'Rzeka',2021,90,5,8.4),
 (7,'Tajemnica latarni',2024,131,4,NULL),
 (8,'Smok i kalkulator',2025,79,3,7.0),
 (9,'Dom pod lipą',2020,140,2,7.6),
 (10,'Pierwszy śnieg',2025,101,2,NULL);
INSERT INTO seans VALUES
 (1,1,1,'2026-12-04','17:00',22.00,45),
 (2,1,1,'2026-12-04','19:30',26.00,80),
 (3,2,2,'2026-12-04','18:00',26.00,32),
 (4,3,3,'2026-12-05','12:00',18.00,60),
 (5,3,3,'2026-12-05','14:00',18.00,71),
 (6,4,2,'2026-12-05','20:00',28.00,54),
 (7,5,1,'2026-12-06','16:00',22.00,12),
 (8,6,3,'2026-12-06','18:30',20.00,8),
 (9,7,2,'2026-12-06','21:00',28.00,66),
 (10,8,3,'2026-12-07','11:00',18.00,90),
 (11,9,1,'2026-12-07','17:30',24.00,27),
 (12,2,2,'2026-12-07','19:00',26.00,41);
