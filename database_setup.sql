-- Crearea bazei de date
DROP DATABASE IF EXISTS artists_exhibitions;
CREATE DATABASE artists_exhibitions;
USE artists_exhibitions;

-- Crearea tabelei artists
CREATE TABLE artists (
    idartist INT NOT NULL AUTO_INCREMENT,
    Nume VARCHAR(50) NOT NULL,
    Prenume VARCHAR(50) NOT NULL,
    TaraOrigine VARCHAR(50),
    PRIMARY KEY (idartist)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Crearea tabelei exhibitions
CREATE TABLE exhibitions (
    idexhibition INT NOT NULL AUTO_INCREMENT,
    Titlu VARCHAR(100) NOT NULL,
    Locatie VARCHAR(100) NOT NULL,
    DataInceput DATE NOT NULL,
    DataSfarsit DATE NOT NULL,
    PRIMARY KEY (idexhibition)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Crearea tabelei participare (tabela de legatura M:N)
CREATE TABLE participare (
    idparticipare INT NOT NULL AUTO_INCREMENT,
    idartist INT NOT NULL,
    idexhibition INT NOT NULL,
    TipParticipare VARCHAR(50),
    NumarOpere INT,
    PRIMARY KEY (idparticipare),
    FOREIGN KEY (idartist) REFERENCES artists(idartist) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (idexhibition) REFERENCES exhibitions(idexhibition) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Inserare date de test pentru artists
INSERT INTO artists (Nume, Prenume, TaraOrigine) VALUES
('Grigorescu', 'Nicolae', 'Romania'),
('Picasso', 'Pablo', 'Spania'),
('Van Gogh', 'Vincent', 'Olanda'),
('Monet', 'Claude', 'Franta'),
('Andreescu', 'Ion', 'Romania');

-- Inserare date de test pentru exhibitions
INSERT INTO exhibitions (Titlu, Locatie, DataInceput, DataSfarsit) VALUES
('Arta Romaneasca Contemporana', 'Muzeul National de Arta, Bucuresti', '2024-03-15', '2024-05-15'),
('Impresionismul European', 'Louvre, Paris', '2024-06-01', '2024-08-31'),
('Pictura Moderna', 'MOMA, New York', '2024-09-10', '2024-12-10'),
('Expozitie de Vara', 'Galeria Nationala, Londra', '2024-07-01', '2024-09-30');

-- Inserare date de test pentru participare
INSERT INTO participare (idartist, idexhibition, TipParticipare, NumarOpere) VALUES
(1, 1, 'Artist Principal', 15),
(5, 1, 'Artist Invitat', 8),
(2, 2, 'Artist Principal', 20),
(3, 2, 'Artist Invitat', 12),
(4, 2, 'Artist Invitat', 10),
(2, 3, 'Artist Principal', 25),
(3, 4, 'Artist Invitat', 7);

-- Verificare date
SELECT 'Artists Table:' AS '';
SELECT * FROM artists;

SELECT 'Exhibitions Table:' AS '';
SELECT * FROM exhibitions;

SELECT 'Participare Table:' AS '';
SELECT * FROM participare;

-- Interogare cu JOIN pentru a vedea participarile complete
SELECT 'Full Participare View:' AS '';
SELECT 
    a.Nume AS NumeArtist, 
    a.Prenume AS PrenumeArtist, 
    a.TaraOrigine, 
    e.Titlu, 
    e.Locatie, 
    e.DataInceput, 
    e.DataSfarsit, 
    p.TipParticipare, 
    p.NumarOpere 
FROM artists a
JOIN participare p ON a.idartist = p.idartist
JOIN exhibitions e ON e.idexhibition = p.idexhibition;

USE artists_exhibitions;
   SELECT * FROM artists;
   SELECT * FROM exhibitions;
   SELECT * FROM participare;