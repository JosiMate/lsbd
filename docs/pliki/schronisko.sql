-- Arkusz próbny A „Schronisko” — serwis lsbd, PCEiKZ Szczucin.
-- Temat „Rozwiązywanie zadań egzaminacyjnych z baz danych”: opiekunowie i zwierzęta.
-- Import: phpMyAdmin → Import → wskaż ten plik.
--
-- Plik NIE tworzy bazy. Załóż ją wcześniej ręcznie — o nazwie schronisko,
-- z kodowaniem utf8mb4_general_ci — i dopiero wtedy zaimportuj tę zawartość.

SET NAMES utf8mb4;

CREATE TABLE opiekun (
  id_opiekuna INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  imie        VARCHAR(30) NOT NULL,
  nazwisko    VARCHAR(40) NOT NULL,
  telefon     VARCHAR(15)
);
CREATE TABLE zwierze (
  id_zwierzecia  INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  imie           VARCHAR(30) NOT NULL,
  gatunek        VARCHAR(20) NOT NULL,
  rasa           VARCHAR(40),
  wiek           TINYINT,
  data_przyjecia DATE NOT NULL,
  adoptowany     TINYINT(1) NOT NULL DEFAULT 0,
  id_opiekuna    INT,
  FOREIGN KEY (id_opiekuna) REFERENCES opiekun(id_opiekuna)
);

INSERT INTO opiekun VALUES
 (1,'Agnieszka','Mazur','600111222'),
 (2,'Bartosz','Kaczmarek','600333444'),
 (3,'Celina','Pawlik','600555666'),
 (4,'Dawid','Sowa',NULL);
INSERT INTO zwierze VALUES
 (1,'Burek','pies','kundel',6,'2026-03-12',0,1),
 (2,'Mruczek','kot','europejski',3,'2026-05-02',1,2),
 (3,'Luna','pies','owczarek niemiecki',2,'2026-06-18',0,1),
 (4,'Figa','kot','europejski',1,'2026-08-09',0,2),
 (5,'Reksio','pies','kundel',9,'2025-11-20',0,3),
 (6,'Pusia','kot','perski',7,'2026-01-15',0,3),
 (7,'Kajtek','pies','jamnik',4,'2026-07-01',1,1),
 (8,'Tosia','pies','beagle',1,'2026-09-23',0,2),
 (9,'Śnieżka','królik',NULL,2,'2026-10-05',0,NULL),
 (10,'Gacek','kot','europejski',5,'2026-02-28',1,3),
 (11,'Bruno','pies','labrador',3,'2026-10-14',0,1),
 (12,'Kropka','kot',NULL,2,'2026-11-03',0,2);
