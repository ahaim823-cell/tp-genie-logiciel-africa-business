-- =====================================================================
-- AFRICA BUSINESS SARL — Logique métier dans la base
-- Procédures stockées (transactions), déclencheurs (règles de gestion),
-- vues (états de gestion et sécurité par colonne)
-- =====================================================================
USE africa_business;

DELIMITER $$

-- ---------------------------------------------------------------------
-- Numérotation continue : VTE-2026-00001, FAC-2026-00001, CMD-2026-00001
-- Le verrou FOR UPDATE empêche deux employés d'obtenir le même numéro.
-- ---------------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_prochain_numero $$
CREATE PROCEDURE sp_prochain_numero(IN p_code CHAR(3), IN p_date DATETIME, OUT p_numero VARCHAR(20))
BEGIN
  DECLARE v_annee SMALLINT DEFAULT YEAR(p_date);
  DECLARE v_num INT UNSIGNED;
  INSERT IGNORE INTO sequence_document (code_document, annee, dernier_numero) VALUES (p_code, v_annee, 0);
  SELECT dernier_numero + 1 INTO v_num FROM sequence_document
   WHERE code_document = p_code AND annee = v_annee FOR UPDATE;
  UPDATE sequence_document SET dernier_numero = v_num
   WHERE code_document = p_code AND annee = v_annee;
  SET p_numero = CONCAT(p_code, '-', v_annee, '-', LPAD(v_num, 5, '0'));
END $$

-- ---------------------------------------------------------------------
-- GESTIONNAIRE DE COMPTE : authentification applicative
-- Mot de passe comparé sous forme d'empreinte salée ; compte bloqué au 3e échec
-- ---------------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_connexion $$
CREATE PROCEDURE sp_connexion(IN p_login VARCHAR(30), IN p_mot_de_passe VARCHAR(100),
                              OUT p_id_employe INT UNSIGNED, OUT p_role VARCHAR(20))
BEGIN
  DECLARE v_id INT UNSIGNED;
  DECLARE v_actif BOOLEAN;
  DECLARE v_ok BOOLEAN;
  SET p_id_employe = NULL, p_role = NULL;
  SELECT id_compte, actif, SHA2(CONCAT(sel, p_mot_de_passe), 256) = mot_de_passe_hash
    INTO v_id, v_actif, v_ok
    FROM compte_utilisateur WHERE login = p_login;
  IF v_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Identifiant ou mot de passe incorrect';
  ELSEIF NOT v_actif THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Compte bloqué : contacter l''administrateur';
  ELSEIF v_ok THEN
    UPDATE compte_utilisateur SET echecs_connexion = 0, derniere_connexion = NOW() WHERE id_compte = v_id;
    SELECT id_employe, role INTO p_id_employe, p_role FROM compte_utilisateur WHERE id_compte = v_id;
  ELSE
    UPDATE compte_utilisateur SET echecs_connexion = echecs_connexion + 1,
                                  actif = (echecs_connexion < 3)  -- évalué après l incrément (ordre gauche-droite)
     WHERE id_compte = v_id;
  END IF;
END $$

-- ---------------------------------------------------------------------
-- CYCLE DES VENTES
-- ---------------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_creer_vente $$
CREATE PROCEDURE sp_creer_vente(IN p_id_client INT UNSIGNED, IN p_id_employe INT UNSIGNED,
                                IN p_date DATETIME, OUT p_id_vente INT UNSIGNED)
BEGIN
  DECLARE v_numero VARCHAR(20);
  DECLARE v_date DATETIME DEFAULT COALESCE(p_date, NOW());
  IF NOT EXISTS (SELECT 1 FROM client WHERE id_client = p_id_client) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Client inconnu : rechercher ou créer le client';
  END IF;
  CALL sp_prochain_numero('VTE', v_date, v_numero);
  INSERT INTO vente (numero, date_vente, statut, id_client, id_employe)
  VALUES (v_numero, v_date, 'EN_COURS', p_id_client, p_id_employe);
  SET p_id_vente = LAST_INSERT_ID();
END $$

-- Ajout d'un produit au panier : le dispositif vérifie la quantité et le stock
DROP PROCEDURE IF EXISTS sp_ajouter_ligne_vente $$
CREATE PROCEDURE sp_ajouter_ligne_vente(IN p_id_vente INT UNSIGNED, IN p_id_produit INT UNSIGNED,
                                        IN p_quantite INT UNSIGNED, IN p_remise DECIMAL(5,2))
BEGIN
  DECLARE v_stock INT UNSIGNED;
  DECLARE v_deja INT UNSIGNED DEFAULT 0;
  DECLARE v_prix DECIMAL(12,2);
  DECLARE v_msg VARCHAR(128);
  IF p_quantite IS NULL OR p_quantite = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantité invalide : elle doit être supérieure à 0';
  END IF;
  IF (SELECT statut FROM vente WHERE id_vente = p_id_vente) <> 'EN_COURS' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente déjà validée ou annulée';
  END IF;
  SELECT quantite_stock, prix_vente INTO v_stock, v_prix
    FROM produit WHERE id_produit = p_id_produit AND actif;
  IF v_prix IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produit inconnu ou retiré du catalogue';
  END IF;
  SELECT COALESCE(SUM(quantite), 0) INTO v_deja
    FROM ligne_vente WHERE id_vente = p_id_vente AND id_produit = p_id_produit;
  IF v_deja + p_quantite > v_stock THEN
    SET v_msg = CONCAT('Stock insuffisant : ', v_stock, ' disponible(s), ', v_deja + p_quantite, ' demandé(s)');
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
  END IF;
  INSERT INTO ligne_vente (id_vente, id_produit, quantite, prix_unitaire, taux_remise)
  VALUES (p_id_vente, p_id_produit, p_quantite, v_prix, COALESCE(p_remise, 0))
  ON DUPLICATE KEY UPDATE quantite = quantite + VALUES(quantite);
END $$

-- Validation : transaction atomique (stock + mouvements + facture) ; tout ou rien
DROP PROCEDURE IF EXISTS sp_valider_vente $$
CREATE PROCEDURE sp_valider_vente(IN p_id_vente INT UNSIGNED, OUT p_id_facture INT UNSIGNED)
BEGIN
  DECLARE v_fin BOOLEAN DEFAULT FALSE;
  DECLARE v_prod INT UNSIGNED;
  DECLARE v_qte INT UNSIGNED;
  DECLARE v_stock INT UNSIGNED;
  DECLARE v_emp INT UNSIGNED;
  DECLARE v_date DATETIME;
  DECLARE v_ht DECIMAL(14,2);
  DECLARE v_tva DECIMAL(14,2);
  DECLARE v_num VARCHAR(20);
  DECLARE v_msg VARCHAR(128);
  DECLARE c_lignes CURSOR FOR
    SELECT id_produit, quantite FROM ligne_vente WHERE id_vente = p_id_vente ORDER BY id_produit;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = TRUE;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;
  SELECT id_employe, date_vente INTO v_emp, v_date FROM vente
   WHERE id_vente = p_id_vente AND statut = 'EN_COURS' FOR UPDATE;
  IF v_emp IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente introuvable ou déjà traitée';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM ligne_vente WHERE id_vente = p_id_vente) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente vide : sélectionner au moins un produit';
  END IF;

  OPEN c_lignes;
  boucle: LOOP
    FETCH c_lignes INTO v_prod, v_qte;
    IF v_fin THEN LEAVE boucle; END IF;
    -- Verrou ligne : deux ventes simultanées ne peuvent pas vendre le même dernier article
    SELECT quantite_stock INTO v_stock FROM produit WHERE id_produit = v_prod FOR UPDATE;
    IF v_stock < v_qte THEN
      SET v_msg = CONCAT('Stock insuffisant pour le produit ', v_prod, ' (', v_stock, ' disponible(s))');
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
    UPDATE produit SET quantite_stock = quantite_stock - v_qte WHERE id_produit = v_prod;
    INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif,
                                 id_produit, id_employe, id_vente)
    VALUES (v_date, 'SORTIE', -v_qte, v_stock - v_qte, 'Vente', v_prod, v_emp, p_id_vente);
  END LOOP;
  CLOSE c_lignes;

  UPDATE vente SET statut = 'VALIDEE' WHERE id_vente = p_id_vente;

  SELECT ROUND(SUM(quantite * prix_unitaire * (1 - taux_remise / 100)), 0) INTO v_ht
    FROM ligne_vente WHERE id_vente = p_id_vente;
  SET v_tva = ROUND(v_ht * 0.18, 0);
  CALL sp_prochain_numero('FAC', v_date, v_num);
  INSERT INTO facture (numero, date_facture, date_echeance, montant_ht, taux_tva, montant_tva,
                       montant_ttc, statut, id_vente)
  VALUES (v_num, v_date, DATE_ADD(DATE(v_date), INTERVAL 30 DAY), v_ht, 18.00, v_tva,
          v_ht + v_tva, 'IMPAYEE', p_id_vente);
  SET p_id_facture = LAST_INSERT_ID();
  COMMIT;
END $$

-- Annulation d'une vente non encore payée : remise en stock et facture annulée
DROP PROCEDURE IF EXISTS sp_annuler_vente $$
CREATE PROCEDURE sp_annuler_vente(IN p_id_vente INT UNSIGNED, IN p_id_employe INT UNSIGNED)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  IF EXISTS (SELECT 1 FROM paiement p JOIN facture f USING (id_facture) WHERE f.id_vente = p_id_vente) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente déjà réglée en partie : établir un avoir';
  END IF;
  IF (SELECT statut FROM vente WHERE id_vente = p_id_vente FOR UPDATE) = 'VALIDEE' THEN
    UPDATE produit p JOIN ligne_vente l USING (id_produit)
       SET p.quantite_stock = p.quantite_stock + l.quantite
     WHERE l.id_vente = p_id_vente;
    INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif,
                                 id_produit, id_employe, id_vente)
    SELECT NOW(), 'ENTREE', l.quantite, p.quantite_stock, 'Annulation de vente',
           l.id_produit, p_id_employe, p_id_vente
      FROM ligne_vente l JOIN produit p USING (id_produit) WHERE l.id_vente = p_id_vente;
    UPDATE facture SET statut = 'ANNULEE' WHERE id_vente = p_id_vente;
  END IF;
  UPDATE vente SET statut = 'ANNULEE' WHERE id_vente = p_id_vente;
  COMMIT;
END $$

-- ---------------------------------------------------------------------
-- COMPTABILITÉ : enregistrement d'un paiement (contrôles par déclencheurs)
-- ---------------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_enregistrer_paiement $$
CREATE PROCEDURE sp_enregistrer_paiement(IN p_id_facture INT UNSIGNED, IN p_montant DECIMAL(14,2),
    IN p_mode VARCHAR(20), IN p_reference VARCHAR(40), IN p_id_employe INT UNSIGNED, IN p_date DATETIME)
BEGIN
  INSERT INTO paiement (date_paiement, montant, mode_paiement, reference, id_facture, id_employe)
  VALUES (COALESCE(p_date, NOW()), p_montant, p_mode, p_reference, p_id_facture, p_id_employe);
END $$

-- ---------------------------------------------------------------------
-- CYCLE DES ACHATS : commande fournisseur puis réception (approvisionnement)
-- ---------------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_creer_commande $$
CREATE PROCEDURE sp_creer_commande(IN p_id_fournisseur INT UNSIGNED, IN p_id_employe INT UNSIGNED,
                                   IN p_date DATE, OUT p_id_commande INT UNSIGNED)
BEGIN
  DECLARE v_num VARCHAR(20);
  DECLARE v_delai TINYINT UNSIGNED;
  SELECT COALESCE(MAX(delai_livraison_j), 7) INTO v_delai FROM fournir WHERE id_fournisseur = p_id_fournisseur;
  CALL sp_prochain_numero('CMD', p_date, v_num);
  INSERT INTO commande_fournisseur (numero, date_commande, date_prevue, statut, id_fournisseur, id_employe)
  VALUES (v_num, p_date, DATE_ADD(p_date, INTERVAL v_delai DAY), 'BROUILLON', p_id_fournisseur, p_id_employe);
  SET p_id_commande = LAST_INSERT_ID();
END $$

DROP PROCEDURE IF EXISTS sp_ajouter_ligne_commande $$
CREATE PROCEDURE sp_ajouter_ligne_commande(IN p_id_commande INT UNSIGNED, IN p_id_produit INT UNSIGNED,
                                           IN p_quantite INT UNSIGNED)
BEGIN
  DECLARE v_prix DECIMAL(12,2);
  SELECT f.prix_fournisseur INTO v_prix
    FROM fournir f JOIN commande_fournisseur c USING (id_fournisseur)
   WHERE c.id_commande = p_id_commande AND f.id_produit = p_id_produit;
  IF v_prix IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce fournisseur ne propose pas ce produit';
  END IF;
  INSERT INTO ligne_commande (id_commande, id_produit, quantite_commandee, prix_unitaire)
  VALUES (p_id_commande, p_id_produit, p_quantite, v_prix)
  ON DUPLICATE KEY UPDATE quantite_commandee = quantite_commandee + VALUES(quantite_commandee);
END $$

-- H6 : une commande de plus de 2 000 000 FCFA doit être approuvée par le Directeur général
-- avant d'être envoyée. EXECUTE n'est accordé qu'au rôle r_direction (07_administration.sql) ;
-- le déclencheur trg_commande_bu empêche de contourner la procédure par un UPDATE direct.
DROP PROCEDURE IF EXISTS sp_approuver_commande $$
CREATE PROCEDURE sp_approuver_commande(IN p_id_commande INT UNSIGNED)
BEGIN
  DECLARE v_statut VARCHAR(30);
  DECLARE v_numero VARCHAR(20);
  DECLARE v_montant DECIMAL(14,2);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT statut, numero INTO v_statut, v_numero
    FROM commande_fournisseur WHERE id_commande = p_id_commande FOR UPDATE;
  IF v_statut IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Commande inconnue';
  END IF;
  IF v_statut <> 'BROUILLON' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Seule une commande en brouillon peut être approuvée';
  END IF;
  SELECT COALESCE(SUM(quantite_commandee * prix_unitaire), 0) INTO v_montant
    FROM ligne_commande WHERE id_commande = p_id_commande;
  IF v_montant <= 2000000 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Approbation inutile : montant inférieur ou égal à 2 000 000 FCFA (H6)';
  END IF;
  UPDATE commande_fournisseur SET statut = 'APPROUVEE' WHERE id_commande = p_id_commande;
  INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
  VALUES (USER(), 'UPDATE', 'commande_fournisseur', p_id_commande,
          CONCAT(v_numero, ' : BROUILLON -> APPROUVEE (', REPLACE(FORMAT(v_montant, 0), ',', ' '), ' FCFA, H6)'));
  COMMIT;
END $$

DROP PROCEDURE IF EXISTS sp_receptionner $$
CREATE PROCEDURE sp_receptionner(IN p_id_commande INT UNSIGNED, IN p_id_produit INT UNSIGNED,
                                 IN p_quantite INT UNSIGNED, IN p_id_employe INT UNSIGNED, IN p_date DATETIME)
BEGIN
  DECLARE v_reste INT;
  DECLARE v_stock INT UNSIGNED;
  DECLARE v_statut VARCHAR(30);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT statut INTO v_statut FROM commande_fournisseur WHERE id_commande = p_id_commande FOR UPDATE;
  IF v_statut NOT IN ('ENVOYEE', 'PARTIELLEMENT_RECUE') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Commande non envoyée, déjà reçue ou annulée';
  END IF;
  SELECT quantite_commandee - quantite_recue INTO v_reste FROM ligne_commande
   WHERE id_commande = p_id_commande AND id_produit = p_id_produit FOR UPDATE;
  IF v_reste IS NULL OR p_quantite > v_reste THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantité reçue supérieure à la quantité commandée';
  END IF;
  UPDATE ligne_commande SET quantite_recue = quantite_recue + p_quantite
   WHERE id_commande = p_id_commande AND id_produit = p_id_produit;
  UPDATE produit SET quantite_stock = quantite_stock + p_quantite WHERE id_produit = p_id_produit;
  SELECT quantite_stock INTO v_stock FROM produit WHERE id_produit = p_id_produit;
  INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif,
                               id_produit, id_employe, id_commande)
  VALUES (COALESCE(p_date, NOW()), 'ENTREE', p_quantite, v_stock, 'Réception commande fournisseur',
          p_id_produit, p_id_employe, p_id_commande);
  UPDATE commande_fournisseur
     SET statut = IF((SELECT SUM(quantite_commandee - quantite_recue) FROM ligne_commande
                       WHERE id_commande = p_id_commande) = 0, 'RECUE', 'PARTIELLEMENT_RECUE')
   WHERE id_commande = p_id_commande;
  COMMIT;
END $$

-- ---------------------------------------------------------------------
-- DÉCLENCHEURS
-- ---------------------------------------------------------------------
-- RG12 : un paiement ne peut ni dépasser le reste dû, ni porter sur une facture annulée
DROP TRIGGER IF EXISTS trg_paiement_bi $$
CREATE TRIGGER trg_paiement_bi BEFORE INSERT ON paiement FOR EACH ROW
BEGIN
  DECLARE v_ttc DECIMAL(14,2);
  DECLARE v_paye DECIMAL(14,2);
  DECLARE v_statut VARCHAR(30);
  DECLARE v_msg VARCHAR(128);
  SELECT montant_ttc, statut INTO v_ttc, v_statut FROM facture WHERE id_facture = NEW.id_facture;
  IF v_statut = 'ANNULEE' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Paiement refusé : facture annulée';
  END IF;
  SELECT COALESCE(SUM(montant), 0) INTO v_paye FROM paiement WHERE id_facture = NEW.id_facture;
  IF v_paye + NEW.montant > v_ttc THEN
    SET v_msg = CONCAT('Paiement refusé : reste dû = ', v_ttc - v_paye, ' FCFA');
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
  END IF;
END $$

-- RG13 : le statut de la facture suit automatiquement les paiements
DROP TRIGGER IF EXISTS trg_paiement_ai $$
CREATE TRIGGER trg_paiement_ai AFTER INSERT ON paiement FOR EACH ROW
BEGIN
  UPDATE facture f
     SET f.statut = IF((SELECT SUM(montant) FROM paiement WHERE id_facture = NEW.id_facture) >= f.montant_ttc,
                       'PAYEE', 'PARTIELLEMENT_PAYEE')
   WHERE f.id_facture = NEW.id_facture;
  INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
  VALUES (USER(), 'INSERT', 'paiement', NEW.id_paiement,
          CONCAT(NEW.montant, ' FCFA sur facture ', NEW.id_facture, ' (', NEW.mode_paiement, ')'));
END $$

-- Un paiement enregistré ne se modifie ni ne se supprime : on passe une écriture de correction
DROP TRIGGER IF EXISTS trg_paiement_bu $$
CREATE TRIGGER trg_paiement_bu BEFORE UPDATE ON paiement FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Paiement non modifiable : passer une écriture de correction';
END $$
DROP TRIGGER IF EXISTS trg_paiement_bd $$
CREATE TRIGGER trg_paiement_bd BEFORE DELETE ON paiement FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Paiement non supprimable : passer une écriture de correction';
END $$

-- Audit des changements de prix et des suppressions sensibles
DROP TRIGGER IF EXISTS trg_produit_au $$
CREATE TRIGGER trg_produit_au AFTER UPDATE ON produit FOR EACH ROW
BEGIN
  IF NEW.prix_vente <> OLD.prix_vente OR NEW.prix_achat <> OLD.prix_achat THEN
    INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
    VALUES (USER(), 'UPDATE', 'produit', NEW.id_produit,
            CONCAT('Prix achat ', OLD.prix_achat, ' -> ', NEW.prix_achat,
                   ' ; prix vente ', OLD.prix_vente, ' -> ', NEW.prix_vente));
  END IF;
END $$

-- H6 : pas d'envoi direct d'une commande > 2 000 000 FCFA ; seul un compte de la Direction
-- (rôle r_direction, via sp_approuver_commande) ou l'administrateur root peut approuver.
DROP TRIGGER IF EXISTS trg_commande_bu $$
CREATE TRIGGER trg_commande_bu BEFORE UPDATE ON commande_fournisseur FOR EACH ROW
BEGIN
  IF NEW.statut = 'APPROUVEE' AND OLD.statut <> 'APPROUVEE'
     AND USER() NOT LIKE 'root@%'
     AND NOT EXISTS (SELECT 1 FROM mysql.role_edges
                      WHERE FROM_USER = 'r_direction' AND CONCAT(TO_USER, '@', TO_HOST) = USER()) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Approbation réservée à la Direction générale (H6)';
  END IF;
  IF OLD.statut = 'BROUILLON' AND NEW.statut = 'ENVOYEE'
     AND (SELECT COALESCE(SUM(quantite_commandee * prix_unitaire), 0) FROM ligne_commande
           WHERE id_commande = NEW.id_commande) > 2000000 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Commande > 2 000 000 FCFA : approbation du DG requise (H6)';
  END IF;
END $$

DROP TRIGGER IF EXISTS trg_client_ad $$
CREATE TRIGGER trg_client_ad AFTER DELETE ON client FOR EACH ROW
BEGIN
  INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
  VALUES (USER(), 'DELETE', 'client', OLD.id_client, CONCAT(OLD.code_client, ' ', OLD.nom));
END $$

DROP TRIGGER IF EXISTS trg_vente_au $$
CREATE TRIGGER trg_vente_au AFTER UPDATE ON vente FOR EACH ROW
BEGIN
  IF NEW.statut <> OLD.statut THEN
    INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
    VALUES (USER(), 'UPDATE', 'vente', NEW.id_vente, CONCAT(NEW.numero, ' : ', OLD.statut, ' -> ', NEW.statut));
  END IF;
END $$

DELIMITER ;

-- ---------------------------------------------------------------------
-- VUES : états de gestion et vues de sécurité
-- ---------------------------------------------------------------------
-- Solde de chaque facture (base des requêtes sur les impayés)
CREATE OR REPLACE VIEW v_facture_solde AS
SELECT f.id_facture, f.numero, f.date_facture, f.date_echeance, v.id_vente, v.id_client,
       v.id_employe, f.montant_ttc,
       COALESCE(SUM(p.montant), 0)                 AS montant_paye,
       f.montant_ttc - COALESCE(SUM(p.montant), 0) AS reste_du,
       f.statut,
       GREATEST(DATEDIFF(CURDATE(), f.date_echeance), 0) AS jours_retard
  FROM facture f
  JOIN vente v ON v.id_vente = f.id_vente
  LEFT JOIN paiement p ON p.id_facture = f.id_facture
 GROUP BY f.id_facture;

-- État du stock en temps réel avec alerte de réapprovisionnement
CREATE OR REPLACE VIEW v_etat_stock AS
SELECT p.id_produit, p.reference, p.designation, c.libelle AS categorie,
       p.quantite_stock, p.seuil_alerte,
       p.quantite_stock * p.prix_achat AS valeur_stock_achat,
       CASE WHEN p.quantite_stock = 0 THEN 'RUPTURE'
            WHEN p.quantite_stock <= p.seuil_alerte THEN 'A_COMMANDER'
            ELSE 'OK' END AS alerte
  FROM produit p JOIN categorie c USING (id_categorie)
 WHERE p.actif;

-- Recettes journalières et mensuelles (encaissements réels)
CREATE OR REPLACE VIEW v_recettes_journalieres AS
SELECT DATE(date_paiement) AS jour, COUNT(*) AS nb_paiements, SUM(montant) AS recette
  FROM paiement GROUP BY DATE(date_paiement);

CREATE OR REPLACE VIEW v_recettes_mensuelles AS
SELECT DATE_FORMAT(date_paiement, '%Y-%m') AS mois, COUNT(*) AS nb_paiements, SUM(montant) AS recette
  FROM paiement GROUP BY DATE_FORMAT(date_paiement, '%Y-%m');

-- Situation financière actualisée (tableau de bord de la Direction)
CREATE OR REPLACE VIEW v_situation_financiere AS
SELECT
  (SELECT COALESCE(SUM(montant_ht), 0)  FROM facture WHERE statut <> 'ANNULEE') AS chiffre_affaires_ht,
  (SELECT COALESCE(SUM(montant_ttc), 0) FROM facture WHERE statut <> 'ANNULEE') AS total_facture_ttc,
  (SELECT COALESCE(SUM(montant), 0)     FROM paiement)                         AS total_encaisse,
  (SELECT COALESCE(SUM(reste_du), 0)    FROM v_facture_solde WHERE statut <> 'ANNULEE') AS creances_clients,
  (SELECT ROUND(COALESCE(SUM(l.quantite * (l.prix_unitaire * (1 - l.taux_remise / 100) - p.prix_achat)), 0), 0)
     FROM ligne_vente l JOIN vente v USING (id_vente) JOIN produit p USING (id_produit)
    WHERE v.statut = 'VALIDEE')                                                 AS marge_brute,
  (SELECT COALESCE(SUM(valeur_stock_achat), 0) FROM v_etat_stock)              AS valeur_stock;

-- Vue de sécurité : le commercial voit le catalogue sans le prix d'achat (marge confidentielle)
CREATE OR REPLACE VIEW v_catalogue_vente AS
SELECT p.id_produit, p.reference, p.designation, c.libelle AS categorie, p.prix_vente, p.quantite_stock
  FROM produit p JOIN categorie c USING (id_categorie)
 WHERE p.actif;
