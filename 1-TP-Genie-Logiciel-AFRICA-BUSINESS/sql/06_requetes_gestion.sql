-- =====================================================================
-- AFRICA BUSINESS SARL — Requêtes SQL des états de gestion (§ 1.3.4)
-- Convention : seules les ventes VALIDEES comptent (une vente annulée n'est pas une vente).
-- Chaque requête commence par une ligne « -- @Qn » lue par scripts/executer_requetes.py.
-- =====================================================================
USE africa_business;
SET @debut = '2026-10-01', @fin = '2026-10-31';   -- paramètres de la requête Q8

-- @Q1 Les 5 produits les plus vendus (en quantité, puis en chiffre d'affaires)
SELECT p.reference, p.designation,
       SUM(l.quantite)                                                      AS quantite_vendue,
       ROUND(SUM(l.quantite * l.prix_unitaire * (1 - l.taux_remise / 100))) AS ca_ht
  FROM ligne_vente l
  JOIN vente v   ON v.id_vente = l.id_vente AND v.statut = 'VALIDEE'
  JOIN produit p ON p.id_produit = l.id_produit
 GROUP BY p.id_produit, p.reference, p.designation
 ORDER BY quantite_vendue DESC, ca_ht DESC
 LIMIT 5;

-- @Q2 Les clients ayant effectué moins de 3 achats (y compris ceux qui n'ont jamais acheté)
SELECT c.code_client, CONCAT(c.nom, COALESCE(CONCAT(' ', c.prenoms), '')) AS client,
       c.type_client, COUNT(v.id_vente) AS nombre_achats
  FROM client c
  LEFT JOIN vente v ON v.id_client = c.id_client AND v.statut = 'VALIDEE'
 GROUP BY c.id_client, c.code_client, c.nom, c.prenoms, c.type_client
HAVING COUNT(v.id_vente) < 3
 ORDER BY nombre_achats, client;

-- @Q3 Le montant total des ventes par commercial (montant TTC facturé au client)
SELECT e.matricule, CONCAT(e.nom, ' ', e.prenoms) AS commercial,
       COUNT(DISTINCT v.id_vente) AS nombre_ventes,
       SUM(f.montant_ttc)        AS montant_total_ttc,
       ROUND(AVG(f.montant_ttc)) AS panier_moyen_ttc
  FROM employe e
  JOIN vente v   ON v.id_employe = e.id_employe AND v.statut = 'VALIDEE'
  JOIN facture f ON f.id_vente = v.id_vente
 GROUP BY e.id_employe, e.matricule, e.nom, e.prenoms
 ORDER BY montant_total_ttc DESC;

-- @Q4 Les fournisseurs de l'entreprise (avec leur activité)
SELECT f.raison_sociale, f.contact, f.telephone, f.pays,
       (SELECT COUNT(*) FROM fournir fo WHERE fo.id_fournisseur = f.id_fournisseur) AS produits_proposes,
       COUNT(DISTINCT c.id_commande)                                               AS commandes,
       COALESCE(SUM(lc.quantite_commandee * lc.prix_unitaire), 0)                  AS montant_commande
  FROM fournisseur f
  LEFT JOIN commande_fournisseur c ON c.id_fournisseur = f.id_fournisseur AND c.statut <> 'ANNULEE'
  LEFT JOIN ligne_commande lc      ON lc.id_commande = c.id_commande
 GROUP BY f.id_fournisseur, f.raison_sociale, f.contact, f.telephone, f.pays
 ORDER BY montant_commande DESC, f.raison_sociale;

-- @Q5 Les produits qui n'ont jamais été vendus
SELECT p.reference, p.designation, p.quantite_stock,
       p.quantite_stock * p.prix_achat AS capital_immobilise
  FROM produit p
 WHERE NOT EXISTS (SELECT 1 FROM ligne_vente l
                     JOIN vente v ON v.id_vente = l.id_vente
                    WHERE l.id_produit = p.id_produit AND v.statut = 'VALIDEE')
 ORDER BY capital_immobilise DESC;

-- @Q6 Les factures impayées ou partiellement payées (les plus anciennes d'abord)
SELECT s.numero AS facture, DATE(s.date_facture) AS date_facture, c.nom AS client,
       s.montant_ttc, s.montant_paye, s.reste_du, s.statut, s.jours_retard
  FROM v_facture_solde s
  JOIN client c ON c.id_client = s.id_client
 WHERE s.statut IN ('IMPAYEE', 'PARTIELLEMENT_PAYEE')
 ORDER BY s.date_facture;

-- @Q7 Le montant total des paiements reçus (détail par mode et total général)
SELECT COALESCE(mode_paiement, 'TOTAL GÉNÉRAL') AS mode_paiement,
       COUNT(*) AS nombre, SUM(montant) AS montant_recu
  FROM paiement
 GROUP BY mode_paiement WITH ROLLUP;

-- @Q8 Les ventes réalisées entre deux dates (@debut et @fin inclus)
SELECT v.numero AS vente, DATE_FORMAT(v.date_vente, '%d/%m/%Y %H:%i') AS date_vente,
       c.nom AS client, CONCAT(e.nom, ' ', LEFT(e.prenoms, 1), '.') AS commercial,
       f.montant_ttc, f.statut AS statut_facture
  FROM vente v
  JOIN client  c ON c.id_client = v.id_client
  JOIN employe e ON e.id_employe = v.id_employe
  JOIN facture f ON f.id_vente = v.id_vente
 WHERE v.statut = 'VALIDEE'
   AND v.date_vente >= @debut AND v.date_vente < @fin + INTERVAL 1 DAY
 ORDER BY v.date_vente;

-- @Q9 Le meilleur client selon le montant total de ses achats (ex aequo inclus)
WITH achats AS (
  SELECT c.code_client, c.nom AS client, COUNT(*) AS nombre_achats, SUM(f.montant_ttc) AS total_achats_ttc,
         RANK() OVER (ORDER BY SUM(f.montant_ttc) DESC) AS rang
    FROM client c
    JOIN vente v   ON v.id_client = c.id_client AND v.statut = 'VALIDEE'
    JOIN facture f ON f.id_vente = v.id_vente
   GROUP BY c.id_client, c.code_client, c.nom)
SELECT code_client, client, nombre_achats, total_achats_ttc FROM achats WHERE rang = 1;

-- @Q10 Le chiffre d'affaires de chaque commercial (HT, part du total, rang, encaissé)
WITH ca AS (
  SELECT e.id_employe, CONCAT(e.nom, ' ', e.prenoms) AS commercial,
         SUM(f.montant_ht) AS chiffre_affaires_ht,
         SUM(s.montant_paye) AS encaisse_ttc
    FROM employe e
    JOIN vente v ON v.id_employe = e.id_employe AND v.statut = 'VALIDEE'
    JOIN facture f ON f.id_vente = v.id_vente
    JOIN v_facture_solde s ON s.id_facture = f.id_facture
   GROUP BY e.id_employe, e.nom, e.prenoms)
SELECT RANK() OVER (ORDER BY chiffre_affaires_ht DESC) AS rang, commercial, chiffre_affaires_ht,
       ROUND(100 * chiffre_affaires_ht / SUM(chiffre_affaires_ht) OVER (), 1) AS part_pct,
       encaisse_ttc
  FROM ca ORDER BY rang;

-- ---------------------------------------------------------------------
-- États complémentaires demandés par le contexte (recettes, stock, situation financière)
-- ---------------------------------------------------------------------
-- @E1 Recettes mensuelles (encaissements)
SELECT mois, nb_paiements, recette FROM v_recettes_mensuelles ORDER BY mois;

-- @E2 Recettes journalières de la dernière semaine
SELECT jour, nb_paiements, recette FROM v_recettes_journalieres
 WHERE jour >= '2026-11-27' ORDER BY jour;

-- @E3 Produits à réapprovisionner (stock au seuil d'alerte ou en rupture)
SELECT reference, designation, quantite_stock, seuil_alerte, alerte
  FROM v_etat_stock WHERE alerte <> 'OK' ORDER BY quantite_stock;

-- @E4 Situation financière actualisée (tableau de bord de la Direction)
SELECT * FROM v_situation_financiere;
