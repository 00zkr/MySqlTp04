-- Créer la base
CREATE DATABASE bibliotheque CHARACTER SET utf8mb4;
USE bibliotheque;

-- Tables
CREATE TABLE AUTEUR (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE OUVRAGE (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    disponible BOOLEAN DEFAULT TRUE,
    auteur_id INT,
    FOREIGN KEY (auteur_id) REFERENCES AUTEUR(id) ON DELETE CASCADE
);

CREATE TABLE ABONNE (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE EMPRUNT (
    ouvrage_id INT,
    abonne_id INT,
    date_debut DATE NOT NULL,
    date_fin DATE,
    PRIMARY KEY (ouvrage_id, abonne_id, date_debut),
    FOREIGN KEY (ouvrage_id) REFERENCES OUVRAGE(id),
    FOREIGN KEY (abonne_id) REFERENCES ABONNE(id),
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

-- Exemples simples de requêtes

-- 1. Titres disponibles
SELECT titre FROM OUVRAGE WHERE disponible = TRUE;

-- 2. Abonnés Gmail
SELECT nom, email FROM ABONNE WHERE email LIKE '%@gmail.com';

-- 3. Emprunts en cours
SELECT * FROM EMPRUNT WHERE date_fin IS NULL;

-- 4. Jointure pour afficher nom d’abonné et titre
SELECT ABONNE.nom, OUVRAGE.titre
FROM EMPRUNT
JOIN ABONNE ON EMPRUNT.abonne_id = ABONNE.id
JOIN OUVRAGE ON EMPRUNT.ouvrage_id = OUVRAGE.id;

-- 5. Compter les emprunts par abonné
SELECT abonne_id, COUNT(*) AS nb_emprunts
FROM EMPRUNT
GROUP BY abonne_id;

-- 6. Mettre un ouvrage indisponible
UPDATE OUVRAGE SET disponible = FALSE WHERE id = 1;

-- 7. Supprimer les anciens emprunts
DELETE FROM EMPRUNT WHERE date_fin < '2025-01-01';

-- 8. Clôturer un emprunt
UPDATE EMPRUNT SET date_fin = CURDATE() WHERE ouvrage_id = 1 AND abonne_id = 1 AND date_fin IS NULL;