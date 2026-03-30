CREATE DATABASE forrage;
\c forrage

CREATE TABLE Client (
    id_client SERIAL PRIMARY KEY, 
    Nom VARCHAR(200),
    Contact INT 
);

CREATE TABLE type_devis (
    id_typedevis SERIAL PRIMARY KEY, 
    libelle VARCHAR(200)
);

CREATE TABLE Demande (
    id_demande SERIAL PRIMARY KEY,
    id_client INT, 
    lieu VARCHAR(200),
    district VARCHAR(200),
    FOREIGN KEY (id_client) REFERENCES Client(id_client)
);

CREATE TABLE Devis (
    id_devis SERIAL PRIMARY KEY, 
    id_typedevis INT, 
    id_demande INT,
    daty DATE,
    id_statut INT, 
    FOREIGN KEY (id_statut) REFERENCES Statut (id_statut),
    FOREIGN KEY (id_typedevis) REFERENCES TypeDevis(id_typedevis),
    FOREIGN KEY (id_demande) REFERENCES Demande(id_demande)
);

CREATE TABLE DemandeStatut (
    id_demande_statut SERIAL PRIMARY KEY,
    id_demande INT NOT NULL,
    id_statut INT NOT NULL,
    Daty TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_demande) REFERENCES Demande(id_demande),
    FOREIGN KEY (id_statut) REFERENCES Statut(id_statut)
);


CREATE TABLE DevisDetail (
    id_devisDetail SERIAL PRIMARY KEY,
    id_devis INT,
    libelle VARCHAR(200),
    quantite INT
    montant DECIMAL(10,2),
    FOREIGN KEY (id_devis) REFERENCES Devis(id_devis)
);

CREATE TABLE Statut (
    id_statut SERIAL PRIMARY KEY, 
    libelle VARCHAR(100)
);


CREATE TABLE Travaux (
    id_travaux INT SERIAL PRIMARY KEY, 
    id_demande INT,
    Foreign Key (id_demande) REFERENCES Demande (id_demande)
);

CREATE TABLE TravauxStatut (
    id_travaux_statut SERIAL PRIMARY KEY,
    id_travaux INT, 
    id_statut INT,
    daty date,
    Foreign Key (id_statut) REFERENCES Statut (id_statut),
    Foreign Key (id_travaux) REFERENCES Travaux (id_travaux)
);

INSERT INTO Client (id_client, nom, contact) VALUES
(1, 'Nancia', 0383161011);

INSERT INTO type_devis (libelle) VALUES ('ETUDE');
INSERT INTO type_devis (libelle) VALUES ('FORAGE');

INSERT INTO Statut (libelle) VALUES 
('CREÉ'),
('REJETÉ'),
('ACCEPTÉ');






