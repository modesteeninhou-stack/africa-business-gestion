-- Création des utilisateurs et attribution des droits d'accès à la base de données africa_business
USE africa_business;

-- 1. ADMINISTRATEUR
CREATE USER IF NOT EXISTS 'admin_africa'@'localhost'
IDENTIFIED BY 'Admin@Africa2026!';

GRANT ALL PRIVILEGES ON africa_business.*
TO 'admin_africa'@'localhost';

-- 2. COMMERCIAL
CREATE USER IF NOT EXISTS 'commercial'@'localhost'
IDENTIFIED BY 'Commercial@2026!';

GRANT SELECT ON africa_business.CLIENT
TO 'commercial'@'localhost';

GRANT SELECT ON africa_business.PRODUIT
TO 'commercial'@'localhost';

GRANT SELECT, INSERT ON africa_business.VENTE
TO 'commercial'@'localhost';

GRANT SELECT, INSERT ON africa_business.LIGNE_VENTE
TO 'commercial'@'localhost';

GRANT SELECT, INSERT ON africa_business.FACTURE
TO 'commercial'@'localhost';

-- 3. MAGASINIER
CREATE USER IF NOT EXISTS 'magasinier'@'localhost'
IDENTIFIED BY 'Magasin@2026!';

GRANT SELECT ON africa_business.PRODUIT
TO 'magasinier'@'localhost';

GRANT UPDATE (quantite_stock)
ON africa_business.PRODUIT
TO 'magasinier'@'localhost';

GRANT SELECT, INSERT ON africa_business.MOUVEMENT_STOCK
TO 'magasinier'@'localhost';

-- 4. COMPTABLE
CREATE USER IF NOT EXISTS 'comptable'@'localhost'
IDENTIFIED BY 'Comptable@2026!';

GRANT SELECT ON africa_business.FACTURE
TO 'comptable'@'localhost';

GRANT SELECT, INSERT ON africa_business.PAIEMENT
TO 'comptable'@'localhost';

GRANT SELECT ON africa_business.VENTE
TO 'comptable'@'localhost';

-- 5. ACHETEUR
CREATE USER IF NOT EXISTS 'acheteur'@'localhost'
IDENTIFIED BY 'Acheteur@2026!';

GRANT SELECT ON africa_business.FOURNISSEUR
TO 'acheteur'@'localhost';

GRANT SELECT ON africa_business.PRODUIT
TO 'acheteur'@'localhost';

GRANT SELECT, INSERT ON africa_business.COMMANDE_FOURNISSEUR
TO 'acheteur'@'localhost';

GRANT SELECT, INSERT ON africa_business.LIGNE_COMMANDE
TO 'acheteur'@'localhost';

-- Vérification des droits
SHOW GRANTS FOR 'admin_africa'@'localhost';
SHOW GRANTS FOR 'commercial'@'localhost';
SHOW GRANTS FOR 'magasinier'@'localhost';
SHOW GRANTS FOR 'comptable'@'localhost';
SHOW GRANTS FOR 'acheteur'@'localhost';


-- Vérifier les droits d'accès
-- L'utilisateur "commercial" peut exécuter les requêtes suivantes :
SELECT * FROM CLIENT;
SELECT * FROM PRODUIT;

-- Cette requete en revanche ne doit pas fonctionner pour l'utilisateur "commercial" car il n'a pas les droits de suppression sur la table CLIENT.
DELETE FROM CLIENT WHERE id_client = 1;

-- Pour sauvegarder la base de données africa_business, vous pouvez utiliser la commande suivante dans le terminal ou l'invite de commandes :
--mysqldump -u root -p africa_business > sauvegarde_africa_business.sql


-- Restaurer la base de données africa_business à partir d'une sauvegarde, vous pouvez utiliser la commande suivante dans le terminal ou l'invite de commandes après avoir créé la base de données africa_business_test :
CREATE DATABASE africa_business_test;
-- mysql -u root -p africa_business_test < sauvegarde_africa_business.sql


USE africa_business_test;

SHOW TABLES;

SELECT COUNT(*) AS nombre_clients FROM CLIENT;
SELECT COUNT(*) AS nombre_produits FROM PRODUIT;
SELECT COUNT(*) AS nombre_ventes FROM VENTE;
