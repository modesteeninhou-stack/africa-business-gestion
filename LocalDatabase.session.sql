USE africa_business;

--Creation des tables

-- 1. SERVICE
CREATE TABLE SERVICE (
    id_service INT AUTO_INCREMENT PRIMARY KEY,
    libelle_service VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- 2. CLIENT
CREATE TABLE CLIENT (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    telephone VARCHAR(20),
    email VARCHAR(150),
    adresse VARCHAR(255)
) ENGINE=InnoDB;

-- 3. ROLE_UTILISATEUR
CREATE TABLE ROLE_UTILISATEUR (
    id_role INT AUTO_INCREMENT PRIMARY KEY,
    libelle_role VARCHAR(80) NOT NULL UNIQUE,
    description VARCHAR(255)
) ENGINE=InnoDB;

-- 4. FOURNISSEUR
CREATE TABLE FOURNISSEUR (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    raison_sociale VARCHAR(150) NOT NULL,
    telephone VARCHAR(20),
    email VARCHAR(150),
    adresse VARCHAR(255)
) ENGINE=InnoDB;

-- 5. PRODUIT
CREATE TABLE PRODUIT (
    id_produit INT AUTO_INCREMENT PRIMARY KEY,
    reference VARCHAR(50) NOT NULL UNIQUE,
    designation VARCHAR(150) NOT NULL,
    description TEXT,
    prix_vente DECIMAL(12,2) NOT NULL,
    quantite_stock INT NOT NULL DEFAULT 0,
    seuil_alerte INT NOT NULL DEFAULT 0,
    CHECK (prix_vente >= 0),
    CHECK (quantite_stock >= 0),
    CHECK (seuil_alerte >= 0)
) ENGINE=InnoDB;

-- 6. EMPLOYE
CREATE TABLE EMPLOYE (
    id_employe INT AUTO_INCREMENT PRIMARY KEY,
    id_service INT NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20),
    email VARCHAR(150),
    fonction VARCHAR(100),
    CONSTRAINT fk_employe_service
        FOREIGN KEY (id_service)
        REFERENCES SERVICE(id_service)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 7. COMPTE_UTILISATEUR
CREATE TABLE COMPTE_UTILISATEUR (
    id_compte INT AUTO_INCREMENT PRIMARY KEY,
    id_employe INT NOT NULL UNIQUE,
    id_role INT NOT NULL,
    nom_utilisateur VARCHAR(80) NOT NULL UNIQUE,
    mot_de_passe_hash VARCHAR(255) NOT NULL,
    statut ENUM('ACTIF','INACTIF') NOT NULL DEFAULT 'ACTIF',
    FOREIGN KEY (id_employe) REFERENCES EMPLOYE(id_employe)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_role) REFERENCES ROLE_UTILISATEUR(id_role)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 8. VENTE
CREATE TABLE VENTE (
    id_vente INT AUTO_INCREMENT PRIMARY KEY,
    id_client INT NOT NULL,
    id_employe INT NOT NULL,
    date_vente DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    montant_total DECIMAL(12,2) NOT NULL,
    CHECK (montant_total >= 0),
    FOREIGN KEY (id_client) REFERENCES CLIENT(id_client)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_employe) REFERENCES EMPLOYE(id_employe)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 9. LIGNE_VENTE
CREATE TABLE LIGNE_VENTE (
    id_ligne_vente INT AUTO_INCREMENT PRIMARY KEY,
    id_vente INT NOT NULL,
    id_produit INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(12,2) NOT NULL,
    UNIQUE (id_vente, id_produit),
    CHECK (quantite > 0),
    CHECK (prix_unitaire >= 0),
    FOREIGN KEY (id_vente) REFERENCES VENTE(id_vente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_produit) REFERENCES PRODUIT(id_produit)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 10. FACTURE
CREATE TABLE FACTURE (
    id_facture INT AUTO_INCREMENT PRIMARY KEY,
    id_vente INT NOT NULL UNIQUE,
    numero_facture VARCHAR(50) NOT NULL UNIQUE,
    date_facture DATE NOT NULL,
    montant_total DECIMAL(12,2) NOT NULL,
    statut ENUM('NON_PAYEE','PARTIELLEMENT_PAYEE','PAYEE') NOT NULL,
    CHECK (montant_total >= 0),
    FOREIGN KEY (id_vente) REFERENCES VENTE(id_vente)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 11. PAIEMENT
CREATE TABLE PAIEMENT (
    id_paiement INT AUTO_INCREMENT PRIMARY KEY,
    id_facture INT NOT NULL,
    date_paiement DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    montant DECIMAL(12,2) NOT NULL,
    mode_paiement VARCHAR(40) NOT NULL,
    reference_paiement VARCHAR(100),
    CHECK (montant > 0),
    FOREIGN KEY (id_facture) REFERENCES FACTURE(id_facture)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 12. COMMANDE_FOURNISSEUR
CREATE TABLE COMMANDE_FOURNISSEUR (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    id_fournisseur INT NOT NULL,
    id_employe INT NOT NULL,
    date_commande DATE NOT NULL,
    statut VARCHAR(30) NOT NULL,
    montant_total DECIMAL(12,2) NOT NULL,
    CHECK (montant_total >= 0),
    FOREIGN KEY (id_fournisseur) REFERENCES FOURNISSEUR(id_fournisseur)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_employe) REFERENCES EMPLOYE(id_employe)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 13. LIGNE_COMMANDE
CREATE TABLE LIGNE_COMMANDE (
    id_ligne_commande INT AUTO_INCREMENT PRIMARY KEY,
    id_commande INT NOT NULL,
    id_produit INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(12,2) NOT NULL,
    UNIQUE (id_commande, id_produit),
    CHECK (quantite > 0),
    CHECK (prix_unitaire >= 0),
    FOREIGN KEY (id_commande) REFERENCES COMMANDE_FOURNISSEUR(id_commande)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_produit) REFERENCES PRODUIT(id_produit)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 14. MOUVEMENT_STOCK
CREATE TABLE MOUVEMENT_STOCK (
    id_mouvement INT AUTO_INCREMENT PRIMARY KEY,
    id_produit INT NOT NULL,
    id_employe INT NOT NULL,
    date_mouvement DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    type_mouvement ENUM('ENTREE','SORTIE','AJUSTEMENT') NOT NULL,
    quantite INT NOT NULL,
    motif VARCHAR(255),
    CHECK (quantite > 0),
    FOREIGN KEY (id_produit) REFERENCES PRODUIT(id_produit)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_employe) REFERENCES EMPLOYE(id_employe)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

