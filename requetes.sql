-- 1. Identifier le meilleur client selon le montant total de ses achats
SELECT
    C.id_client,
    C.nom,
    C.prenom,
    SUM(V.montant_total) AS total_achats
FROM CLIENT C
JOIN VENTE V ON C.id_client = V.id_client
GROUP BY C.id_client, C.nom, C.prenom
ORDER BY total_achats DESC
LIMIT 1;

-- 2. Afficher les cinq produits les plus vendus
SELECT
    P.id_produit,
    P.designation,
    SUM(LV.quantite) AS quantite_vendue
FROM PRODUIT P
JOIN LIGNE_VENTE LV
    ON P.id_produit = LV.id_produit
GROUP BY P.id_produit, P.designation
ORDER BY quantite_vendue DESC
LIMIT 5;

-- 3. Afficher la liste des fournisseurs
SELECT
    id_fournisseur,
    raison_sociale,
    telephone,
    email,
    adresse
FROM FOURNISSEUR
ORDER BY raison_sociale;

-- 4. Calculer le total des ventes par commercial
SELECT
    E.nom,
    E.prenom,
    SUM(V.montant_total) AS total_ventes
FROM EMPLOYE E
JOIN VENTE V ON E.id_employe = V.id_employe
GROUP BY E.id_employe, E.nom, E.prenom
ORDER BY total_ventes DESC;

-- 5. Afficher les factures impayées ou partiellement payées
SELECT
    F.numero_facture,
    F.montant_total,
    F.statut,
    COALESCE(SUM(P.montant), 0) AS montant_paye,
    F.montant_total - COALESCE(SUM(P.montant), 0)
        AS reste_a_payer
FROM FACTURE F
LEFT JOIN PAIEMENT P
    ON F.id_facture = P.id_facture
WHERE F.statut IN ('NON_PAYEE', 'PARTIELLEMENT_PAYEE')
GROUP BY
    F.id_facture,
    F.numero_facture,
    F.montant_total,
    F.statut
ORDER BY reste_a_payer DESC;

-- 6. Calculer le total des paiements reçus
SELECT
    SUM(montant) AS total_paiements_recus
FROM PAIEMENT;

-- 7. Afficher les ventes entre deux dates
SELECT
    V.id_vente,
    V.date_vente,
    C.nom,
    C.prenom,
    V.montant_total
FROM VENTE V
JOIN CLIENT C ON V.id_client = C.id_client
WHERE V.date_vente BETWEEN '2026-01-01'
                       AND '2026-03-31 23:59:59'
ORDER BY V.date_vente;

-- 8. Identifier les clients ayant effectué moins de trois achats
SELECT
    C.id_client,
    C.nom,
    C.prenom,
    COUNT(V.id_vente) AS nombre_achats
FROM CLIENT C
LEFT JOIN VENTE V ON C.id_client = V.id_client
GROUP BY C.id_client, C.nom, C.prenom
HAVING COUNT(V.id_vente) < 3
ORDER BY nombre_achats;

-- 9. Afficher les produits jamais vendus
SELECT
    P.id_produit,
    P.reference,
    P.designation
FROM PRODUIT P
LEFT JOIN LIGNE_VENTE LV
    ON P.id_produit = LV.id_produit
WHERE LV.id_produit IS NULL;

-- 10. Calculer le chiffre d'affaires par commercial
SELECT
    E.nom,
    E.prenom,
    SUM(V.montant_total) AS chiffre_affaires
FROM EMPLOYE E
JOIN VENTE V ON E.id_employe = V.id_employe
GROUP BY E.id_employe, E.nom, E.prenom
ORDER BY chiffre_affaires DESC;
