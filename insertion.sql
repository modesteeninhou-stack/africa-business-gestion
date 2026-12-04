
USE africa_business;

-- Insertion des données dans les tables

-- 1. SERVICES
INSERT INTO SERVICE (id_service, libelle_service) VALUES
(1, 'Direction générale'),
(2, 'Commercial'),
(3, 'Achats'),
(4, 'Magasin'),
(5, 'Comptabilité'),
(6, 'Ressources humaines');

-- 2. CLIENTS
INSERT INTO CLIENT (id_client, nom, prenom, telephone, email, adresse) VALUES
(1, 'ADJOVI', 'Paul', '97000001', 'paul@gmail.com', 'Cotonou'),
(2, 'HOUNKPATIN', 'Marie', '97000002', 'marie@gmail.com', 'Porto-Novo'),
(3, 'DOSSOU', 'Jean', '97000003', 'jean@gmail.com', 'Abomey-Calavi'),
(4, 'AGOSSOU', 'Alice', '97000004', 'alice@gmail.com', 'Ouidah');

-- 3. ROLES
INSERT INTO ROLE_UTILISATEUR (id_role, libelle_role, description) VALUES
(1, 'ADMINISTRATEUR', 'Administration du système'),
(2, 'COMMERCIAL', 'Gestion des ventes et clients'),
(3, 'MAGASINIER', 'Gestion des produits et stocks'),
(4, 'COMPTABLE', 'Gestion des factures et paiements'),
(5, 'ACHETEUR', 'Gestion des fournisseurs et commandes');

-- 4. FOURNISSEURS
INSERT INTO FOURNISSEUR
(id_fournisseur, raison_sociale, telephone, email, adresse) VALUES
(1, 'TECH DISTRIBUTION', '95000001', 'tech@fournisseur.com', 'Cotonou'),
(2, 'INFORMATIQUE PLUS', '95000002', 'info@fournisseur.com', 'Porto-Novo'),
(3, 'BUREAUTIQUE SERVICES', '95000003', 'bureau@fournisseur.com', 'Parakou');

-- 5. PRODUITS
INSERT INTO PRODUIT
(id_produit, reference, designation, description,
 prix_vente, quantite_stock, seuil_alerte) VALUES
(1, 'ORD001', 'Ordinateur portable', 'Ordinateur professionnel', 350000, 15, 3),
(2, 'SOU001', 'Souris', 'Souris optique USB', 5000, 80, 10),
(3, 'CLA001', 'Clavier', 'Clavier USB', 10000, 40, 5),
(4, 'IMP001', 'Imprimante', 'Imprimante multifonction', 120000, 10, 2),
(5, 'ECR001', 'Écran', 'Écran informatique', 90000, 12, 2),
(6, 'ROU001', 'Routeur', 'Routeur réseau', 45000, 8, 2);

-- 6. EMPLOYES
INSERT INTO EMPLOYE
(id_employe, id_service, nom, prenom, telephone, email, fonction) VALUES
(1, 2, 'KOUASSI', 'David', '96000001', 'david@africa.com', 'Commercial'),
(2, 2, 'MENSAH', 'Pauline', '96000002', 'pauline@africa.com', 'Commerciale'),
(3, 3, 'TCHIBOZO', 'Marc', '96000003', 'marc@africa.com', 'Acheteur'),
(4, 4, 'GBAGUIDI', 'Luc', '96000004', 'luc@africa.com', 'Magasinier'),
(5, 5, 'HOUNSA', 'Estelle', '96000005', 'estelle@africa.com', 'Comptable');

-- 7. COMPTES UTILISATEURS
-- Les valeurs sont des exemples de hash fictifs pour les tests.
INSERT INTO COMPTE_UTILISATEUR
(id_compte, id_employe, id_role, nom_utilisateur,
 mot_de_passe_hash, statut) VALUES
(1, 1, 2, 'david', 'HASH_TEST_001', 'ACTIF'),
(2, 2, 2, 'pauline', 'HASH_TEST_002', 'ACTIF'),
(3, 3, 5, 'marc', 'HASH_TEST_003', 'ACTIF'),
(4, 4, 3, 'luc', 'HASH_TEST_004', 'ACTIF'),
(5, 5, 4, 'estelle', 'HASH_TEST_005', 'ACTIF');

-- 8. VENTES
INSERT INTO VENTE
(id_vente, id_client, id_employe, date_vente, montant_total) VALUES
(1, 1, 1, '2026-01-05 10:00:00', 725000),
(2, 1, 2, '2026-01-10 11:30:00', 140000),
(3, 1, 1, '2026-02-02 09:00:00', 355000),
(4, 2, 2, '2026-02-15 14:00:00', 40000),
(5, 2, 1, '2026-03-01 15:30:00', 130000),
(6, 3, 2, '2026-03-10 10:30:00', 105000);

-- 9. LIGNES DE VENTE
INSERT INTO LIGNE_VENTE
(id_ligne_vente, id_vente, id_produit, quantite, prix_unitaire) VALUES
(1, 1, 1, 2, 350000),
(2, 1, 2, 5, 5000),
(3, 2, 4, 1, 120000),
(4, 2, 3, 2, 10000),
(5, 3, 1, 1, 350000),
(6, 3, 2, 1, 5000),
(7, 4, 3, 3, 10000),
(8, 4, 2, 2, 5000),
(9, 5, 4, 1, 120000),
(10, 5, 3, 1, 10000),
(11, 6, 5, 1, 90000),
(12, 6, 2, 3, 5000);

-- 10. FACTURES
INSERT INTO FACTURE
(id_facture, id_vente, numero_facture, date_facture,
 montant_total, statut) VALUES
(1, 1, 'FAC-2026-001', '2026-01-05', 725000, 'PAYEE'),
(2, 2, 'FAC-2026-002', '2026-01-10', 140000, 'PARTIELLEMENT_PAYEE'),
(3, 3, 'FAC-2026-003', '2026-02-02', 355000, 'NON_PAYEE'),
(4, 4, 'FAC-2026-004', '2026-02-15', 40000, 'PAYEE'),
(5, 5, 'FAC-2026-005', '2026-03-01', 130000, 'PARTIELLEMENT_PAYEE'),
(6, 6, 'FAC-2026-006', '2026-03-10', 105000, 'NON_PAYEE');

-- 11. PAIEMENTS
INSERT INTO PAIEMENT
(id_paiement, id_facture, date_paiement, montant,
 mode_paiement, reference_paiement) VALUES
(1, 1, '2026-01-05 10:30:00', 725000, 'VIREMENT', 'PAY001'),
(2, 2, '2026-01-10 12:00:00', 80000, 'ESPECES', 'PAY002'),
(3, 4, '2026-02-15 14:30:00', 40000, 'MOBILE MONEY', 'PAY003'),
(4, 5, '2026-03-01 16:00:00', 50000, 'VIREMENT', 'PAY004');

-- 12. COMMANDES FOURNISSEURS
INSERT INTO COMMANDE_FOURNISSEUR
(id_commande, id_fournisseur, id_employe,
 date_commande, statut, montant_total) VALUES
(1, 1, 3, '2026-01-03', 'RECUE', 2000000),
(2, 2, 3, '2026-02-10', 'EN_COURS', 750000),
(3, 3, 3, '2026-03-05', 'RECUE', 500000);

-- 13. LIGNES DE COMMANDES
INSERT INTO LIGNE_COMMANDE
(id_ligne_commande, id_commande, id_produit,
 quantite, prix_unitaire) VALUES
(1, 1, 1, 5, 300000),
(2, 1, 2, 100, 3000),
(3, 2, 4, 5, 100000),
(4, 2, 3, 30, 7000),
(5, 3, 5, 5, 75000);

-- 14. MOUVEMENTS DE STOCK
INSERT INTO MOUVEMENT_STOCK
(id_mouvement, id_produit, id_employe, date_mouvement,
 type_mouvement, quantite, motif) VALUES
(1, 1, 4, '2026-01-03 09:00:00', 'ENTREE', 5, 'Réception commande fournisseur'),
(2, 2, 4, '2026-01-03 09:30:00', 'ENTREE', 100, 'Réception commande fournisseur'),
(3, 1, 4, '2026-01-05 10:15:00', 'SORTIE', 2, 'Vente numéro 1'),
(4, 2, 4, '2026-01-05 10:15:00', 'SORTIE', 5, 'Vente numéro 1'),
(5, 4, 4, '2026-02-15 14:15:00', 'SORTIE', 1, 'Vente numéro 4');


--1. INSERT : ajouter un enregistrement
INSERT INTO CLIENT
(nom, prenom, telephone, email, adresse)
VALUES
('AHOUANDJINOU', 'Pierre', '97000010',
 'pierre@gmail.com', 'Cotonou');

--2. UPDATE : modifier un enregistrement
UPDATE CLIENT
SET telephone = '97999999'
WHERE id_client = 1;

--3. DELETE : supprimer un enregistrement
DELETE FROM CLIENT
WHERE id_client = 5;

