USE bibliotheque;

DROP TABLE IF EXISTS emprunt;
DROP TABLE IF EXISTS ouvrage;
DROP TABLE IF EXISTS abonne;
DROP TABLE IF EXISTS auteur;

CREATE TABLE auteur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE ouvrage (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    auteur_id INT NOT NULL,
    CONSTRAINT fk_ouvrage_auteur FOREIGN KEY (auteur_id) REFERENCES auteur(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE abonne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE emprunt (
    ouvrage_id INT NOT NULL,
    abonne_id INT NOT NULL,
    date_debut DATE NOT NULL DEFAULT (CURRENT_DATE),
    date_fin DATE,
    PRIMARY KEY (ouvrage_id, abonne_id, date_debut),
    CONSTRAINT fk_emprunt_ouvrage FOREIGN KEY (ouvrage_id) REFERENCES ouvrage(id) ON DELETE RESTRICT,
    CONSTRAINT fk_emprunt_abonne FOREIGN KEY (abonne_id) REFERENCES abonne(id) ON DELETE CASCADE,
    CONSTRAINT ck_date_emprunt CHECK (date_fin IS NULL OR date_fin >= date_debut)
) ENGINE=InnoDB;

ALTER TABLE ouvrage ADD INDEX (disponible);
ALTER TABLE emprunt ADD INDEX (date_fin);


-- Auteurs
INSERT INTO auteur (nom) VALUES
('Victor Hugo'),
('Albert Camus'),
('J.K. Rowling');

-- Ouvrages
INSERT INTO ouvrage (titre, disponible, auteur_id) VALUES
('Les Misérables', TRUE, 1),
('L\'Étranger', TRUE, 2),
('Harry Potter à l\'école des sorciers', FALSE, 3);

-- Abonnés
INSERT INTO abonne (nom, email) VALUES
('Alice Dupont', 'alice@example.com'),
('Bob Martin', 'bob@example.com'),
('Clara Petit', 'clara@example.com');

-- Emprunts
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut, date_fin) VALUES
(1, 1, '2026-01-10', '2026-01-20'),
(3, 2, '2026-01-12', NULL),
(2, 3, '2026-01-08', '2026-01-15');

-------------------------------------------------
-- Show initial state
-------------------------------------------------
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
SELECT * FROM emprunt;

-------------------------------------------------
-- Updates
-------------------------------------------------
UPDATE ouvrage
SET disponible = FALSE
WHERE titre = 'Les Misérables';

UPDATE abonne
SET email = 'alice.new@example.com'
WHERE nom = 'Alice Dupont';

UPDATE emprunt
SET date_fin = CURDATE()
WHERE ouvrage_id = 2 AND abonne_id = 3 AND date_debut = '2026-01-08';

-------------------------------------------------
-- Show after updates
-------------------------------------------------
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
SELECT * FROM emprunt;

-------------------------------------------------
-- Deletes
-------------------------------------------------
DELETE FROM auteur WHERE nom = 'Albert Camus';
DELETE FROM ouvrage WHERE id = 2;
DELETE FROM abonne WHERE nom = 'Clara Petit';

-------------------------------------------------
-- Show after deletes
-------------------------------------------------
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
SELECT * FROM emprunt;

-------------------------------------------------
-- Transaction example
-------------------------------------------------
START TRANSACTION;

INSERT INTO abonne (nom, email) VALUES ('Samir', 'samir@mail.com');
-- Use LAST_INSERT_ID() to get the id of Samir
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut) VALUES (3, LAST_INSERT_ID(), '2026-01-14');

COMMIT;

-- Final state
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
SELECT * FROM emprunt;
