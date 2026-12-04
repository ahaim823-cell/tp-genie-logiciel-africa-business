-- =====================================================================
-- AFRICA BUSINESS SARL — Exécution du scénario du diagramme de séquence
-- « Un client se présente pour acheter 3 ordinateurs et des souris. »
-- Chaque bloc correspond à un message du diagramme de séquence (figure).
-- =====================================================================
USE africa_business;

-- (1) Le commercial se connecte : le gestionnaire de compte vérifie l'identifiant
CALL sp_connexion('f.dossou', 'Com#Fabrice26!', @id_commercial, @role);
SELECT '1. Connexion' AS etape, @id_commercial AS id_employe, @role AS role;

-- (2) Il recherche le client (par téléphone, identifiant unique)
SET @id_client = (SELECT id_client FROM client WHERE telephone = '+229 0161100003');
SELECT '2. Client trouvé' AS etape, id_client, code_client, nom FROM client WHERE id_client = @id_client;

-- (3) Il sélectionne les produits : le dispositif affiche prix et stock disponibles
SELECT '3. Avant la vente' AS etape, reference, designation, prix_vente, quantite_stock
  FROM v_catalogue_vente WHERE reference IN ('ORD-PORT-01', 'PER-SOU-01');

-- (4) Il saisit les quantités : le dispositif vérifie la quantité et le stock
CALL sp_creer_vente(@id_client, @id_commercial, '2026-12-04 10:15:00', @id_vente);
CALL sp_ajouter_ligne_vente(@id_vente, 1, 3, 0);   -- 3 ordinateurs portables HP ProBook
CALL sp_ajouter_ligne_vente(@id_vente, 5, 3, 0);   -- 3 souris optiques USB

-- (4 bis) Cas alternatif [stock insuffisant] : la demande est refusée, le panier reste intact
-- CALL sp_ajouter_ligne_vente(@id_vente, 1, 500, 0);
--   -> ERROR 1644 (45000): Stock insuffisant : ... disponible(s), 503 demandé(s)

-- (5) Il valide la vente : enregistrement, mise à jour du stock et génération de la facture (une transaction)
CALL sp_valider_vente(@id_vente, @id_facture);

-- (6) Résultats : stock mis à jour, facture générée, mouvements tracés
SELECT '6a. Après la vente' AS etape, reference, quantite_stock
  FROM produit WHERE reference IN ('ORD-PORT-01', 'PER-SOU-01');
SELECT '6b. Facture' AS etape, f.numero, v.numero AS vente, f.montant_ht, f.montant_tva, f.montant_ttc, f.statut
  FROM facture f JOIN vente v USING (id_vente) WHERE f.id_facture = @id_facture;
SELECT '6c. Lignes' AS etape, p.designation, l.quantite, l.prix_unitaire, l.quantite * l.prix_unitaire AS total_ht
  FROM ligne_vente l JOIN produit p USING (id_produit) WHERE l.id_vente = @id_vente;
SELECT '6d. Mouvements' AS etape, type_mouvement, quantite, stock_apres, motif
  FROM mouvement_stock WHERE id_vente = @id_vente;
