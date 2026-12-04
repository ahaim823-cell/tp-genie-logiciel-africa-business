-- =====================================================================
-- AFRICA BUSINESS SARL — Insérer, modifier, supprimer, consulter (objectif 9)
-- Exécuté dans la base de TEST restaurée (africa_business_test) : la production n'est pas touchée.
-- =====================================================================
USE africa_business_test;

-- 1. INSÉRER un nouveau client
INSERT INTO client (code_client, type_client, nom, prenoms, telephone, email, adresse, date_creation)
VALUES ('CL-0016', 'PARTICULIER', 'AKAKPO', 'Sylvain', '+229 0161100016', 's.akakpo@mail.bj',
        'Cotonou, Fifadji', CURDATE());

-- 1 bis. Doublon refusé : le téléphone identifie le client de façon unique (RG4)
-- INSERT INTO client (code_client, type_client, nom, telephone, date_creation)
-- VALUES ('CL-0017', 'PARTICULIER', 'AKAKPO', '+229 0161100016', CURDATE());
--   -> ERROR 1062 (23000): Duplicate entry '+229 0161100016' for key 'client.uq_client_telephone'

-- 2. MODIFIER : le client change d'adresse ; le magasin relève le seuil d'alerte des souris
UPDATE client  SET adresse = 'Abomey-Calavi, Togba' WHERE code_client = 'CL-0016';
UPDATE produit SET seuil_alerte = 30 WHERE reference = 'PER-SOU-01';

-- 3. CONSULTER
SELECT code_client, CONCAT(nom, ' ', prenoms) AS client, telephone, adresse
  FROM client WHERE code_client = 'CL-0016';
SELECT reference, designation, quantite_stock, seuil_alerte FROM produit WHERE reference = 'PER-SOU-01';

-- 4. SUPPRIMER un client sans historique (autorisé), puis tenter de supprimer un client qui a acheté
DELETE FROM client WHERE code_client = 'CL-0016';
SELECT COUNT(*) AS client_cl0016_restant FROM client WHERE code_client = 'CL-0016';
-- DELETE FROM client WHERE code_client = 'CL-0001';
--   -> ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails
--      (intégrité référentielle : l'historique des ventes est protégé)
