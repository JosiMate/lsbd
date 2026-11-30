-- Arkusz próbny B „Wypożyczalnia” — serwis lsbd, PCEiKZ Szczucin.
-- Temat „Rozwiązywanie zadań egzaminacyjnych z baz danych”: sprzęt, klienci, wypożyczenia.
-- Import: phpMyAdmin → Import → wskaż ten plik.
--
-- Plik NIE tworzy bazy. Załóż ją wcześniej ręcznie — o nazwie wypozyczalnia,
-- z kodowaniem utf8mb4_general_ci — i dopiero wtedy zaimportuj tę zawartość.

SET NAMES utf8mb4;

CREATE TABLE sprzet (
  id_sprzetu    INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nazwa         VARCHAR(60) NOT NULL,
  rodzaj        VARCHAR(20) NOT NULL,
  cena_za_dobe  DECIMAL(6,2) NOT NULL
);
CREATE TABLE klient (
  id_klienta  INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  imie        VARCHAR(30) NOT NULL,
  nazwisko    VARCHAR(40) NOT NULL,
  miasto      VARCHAR(40)
);
CREATE TABLE wypozyczenie (
  id_wypozyczenia    INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_sprzetu         INT NOT NULL,
  id_klienta         INT NOT NULL,
  data_wypozyczenia  DATE NOT NULL,
  liczba_dni         TINYINT NOT NULL,
  FOREIGN KEY (id_sprzetu) REFERENCES sprzet(id_sprzetu),
  FOREIGN KEY (id_klienta) REFERENCES klient(id_klienta)
);

INSERT INTO sprzet VALUES
 (1,'Narty Atomic 160','narty',45.00),
 (2,'Narty Rossignol 170','narty',50.00),
 (3,'Snowboard Burton 150','snowboard',55.00),
 (4,'Buty narciarskie 42','buty',20.00),
 (5,'Buty narciarskie 44','buty',20.00),
 (6,'Kask Uvex M','kask',10.00),
 (7,'Kask Uvex L','kask',10.00),
 (8,'Narty biegowe Fischer','narty',35.00);
INSERT INTO klient VALUES
 (1,'Jan','Kowal','Tarnów'),
 (2,'Ola','Bąk','Kraków'),
 (3,'Igor','Wilk','Szczucin'),
 (4,'Maja','Lis','Tarnów'),
 (5,'Kuba','Nowak','Dębica'),
 (6,'Zofia','Kos','Kraków');
INSERT INTO wypozyczenie VALUES
 (1,1,1,'2026-01-05',3),
 (2,4,1,'2026-01-05',3),
 (3,3,2,'2026-01-10',5),
 (4,6,2,'2026-01-10',5),
 (5,2,3,'2026-01-12',2),
 (6,8,4,'2026-01-15',7),
 (7,5,4,'2026-01-15',7),
 (8,1,5,'2026-02-01',4),
 (9,7,5,'2026-02-01',4),
 (10,3,3,'2026-02-03',1);
