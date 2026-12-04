-- =====================================================================
-- AFRICA BUSINESS SARL — Administration et sécurisation de la base (§ 1.3.5)
-- À exécuter par l'administrateur (root) après 01 à 04.
-- Principe : moindre privilège. Chaque acteur reçoit un RÔLE (droits du service) ;
-- chaque employé reçoit un COMPTE personnel (traçabilité nominative).
-- NB : les mots de passe ci-dessous sont des valeurs de démonstration à changer au déploiement.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Politique de mots de passe (composant officiel MySQL 8)
-- ---------------------------------------------------------------------
INSTALL COMPONENT 'file://component_validate_password';   -- (une seule fois)
SET PERSIST validate_password.policy = 'MEDIUM';           -- majuscule, minuscule, chiffre, symbole
SET PERSIST validate_password.length = 12;                 -- 12 caractères minimum
SET PERSIST validate_password.check_user_name = ON;        -- mot de passe différent de l'identifiant
SET PERSIST default_password_lifetime = 90;                -- expiration globale à 90 jours

-- Nettoyage : comptes anonymes et base de test livrée par défaut
DELETE FROM mysql.user WHERE user = '';
DROP DATABASE IF EXISTS test;
FLUSH PRIVILEGES;

-- ---------------------------------------------------------------------
-- 2. Rôles : un par acteur métier
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS r_direction, r_commercial, r_achats, r_magasin, r_comptabilite, r_rh,
                    r_admin_bd, r_sauvegarde;
CREATE ROLE r_direction, r_commercial, r_achats, r_magasin, r_comptabilite, r_rh,
            r_admin_bd, r_sauvegarde;

-- Direction générale : lecture seule de tout (supervision), aucune écriture directe ;
-- seule action : approuver une commande > 2 000 000 FCFA (H6), uniquement par procédure
GRANT SELECT, SHOW VIEW ON africa_business.* TO r_direction;
GRANT EXECUTE ON PROCEDURE africa_business.sp_approuver_commande TO r_direction;

-- Commercial : clients, ventes ; catalogue SANS prix d'achat ; écritures uniquement via procédures
GRANT SELECT, INSERT, UPDATE ON africa_business.client TO r_commercial;
GRANT SELECT ON africa_business.v_catalogue_vente TO r_commercial;
GRANT SELECT (id_produit, reference, designation, prix_vente, quantite_stock, id_categorie, actif)
      ON africa_business.produit TO r_commercial;
GRANT SELECT ON africa_business.categorie   TO r_commercial;
GRANT SELECT ON africa_business.vente       TO r_commercial;
GRANT SELECT ON africa_business.ligne_vente TO r_commercial;
GRANT SELECT ON africa_business.facture     TO r_commercial;
GRANT EXECUTE ON PROCEDURE africa_business.sp_connexion           TO r_commercial;
GRANT EXECUTE ON PROCEDURE africa_business.sp_creer_vente         TO r_commercial;
GRANT EXECUTE ON PROCEDURE africa_business.sp_ajouter_ligne_vente TO r_commercial;
GRANT EXECUTE ON PROCEDURE africa_business.sp_valider_vente       TO r_commercial;
GRANT EXECUTE ON PROCEDURE africa_business.sp_annuler_vente       TO r_commercial;

-- Achats : fournisseurs et commandes fournisseurs
GRANT SELECT, INSERT, UPDATE ON africa_business.fournisseur          TO r_achats;
GRANT SELECT, INSERT, UPDATE ON africa_business.fournir              TO r_achats;
GRANT SELECT, UPDATE         ON africa_business.commande_fournisseur TO r_achats;
GRANT SELECT                 ON africa_business.ligne_commande       TO r_achats;
GRANT SELECT ON africa_business.produit      TO r_achats;
GRANT SELECT ON africa_business.v_etat_stock TO r_achats;
GRANT EXECUTE ON PROCEDURE africa_business.sp_creer_commande         TO r_achats;
GRANT EXECUTE ON PROCEDURE africa_business.sp_ajouter_ligne_commande TO r_achats;

-- Magasin : produits, stock, réceptions (le stock ne bouge que par procédure, donc tracé)
GRANT SELECT, INSERT ON africa_business.produit TO r_magasin;
GRANT UPDATE (designation, seuil_alerte, actif, id_categorie) ON africa_business.produit TO r_magasin;
GRANT SELECT, INSERT ON africa_business.categorie       TO r_magasin;
GRANT SELECT ON africa_business.mouvement_stock      TO r_magasin;
GRANT SELECT ON africa_business.v_etat_stock         TO r_magasin;
GRANT SELECT ON africa_business.commande_fournisseur TO r_magasin;
GRANT SELECT ON africa_business.ligne_commande       TO r_magasin;
GRANT EXECUTE ON PROCEDURE africa_business.sp_receptionner TO r_magasin;

-- Comptabilité : factures, paiements, états financiers
GRANT SELECT ON africa_business.facture                 TO r_comptabilite;
GRANT SELECT ON africa_business.paiement                TO r_comptabilite;
GRANT SELECT ON africa_business.vente                   TO r_comptabilite;
GRANT SELECT ON africa_business.client                  TO r_comptabilite;
GRANT SELECT ON africa_business.v_facture_solde         TO r_comptabilite;
GRANT SELECT ON africa_business.v_recettes_journalieres TO r_comptabilite;
GRANT SELECT ON africa_business.v_recettes_mensuelles   TO r_comptabilite;
GRANT SELECT ON africa_business.v_situation_financiere  TO r_comptabilite;
GRANT EXECUTE ON PROCEDURE africa_business.sp_enregistrer_paiement TO r_comptabilite;

-- Ressources humaines : employés et services (pas les comptes ni les mots de passe)
GRANT SELECT, INSERT, UPDATE ON africa_business.employe TO r_rh;
GRANT SELECT ON africa_business.service TO r_rh;

-- Administrateur de la base : tous les droits sur la base, délégation possible
GRANT ALL PRIVILEGES ON africa_business.*      TO r_admin_bd WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON africa_business_test.* TO r_admin_bd;
GRANT CREATE USER, RELOAD, PROCESS, SHOW DATABASES, CREATE ROLE, DROP ROLE ON *.* TO r_admin_bd;

-- Compte technique de sauvegarde : lecture seule + verrous nécessaires à mysqldump
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, LOCK TABLES ON africa_business.* TO r_sauvegarde;
GRANT PROCESS, RELOAD, SHOW_ROUTINE ON *.* TO r_sauvegarde;

-- ---------------------------------------------------------------------
-- 3. Comptes nominatifs sécurisés
--    - mot de passe robuste (vérifié par validate_password), expiration 90 jours ;
--    - historique : 5 derniers mots de passe interdits, pas de réutilisation avant 365 jours ;
--    - verrouillage 1 jour après 3 échecs de connexion consécutifs ;
--    - nombre de connexions simultanées limité ;
--    - connexion chiffrée obligatoire (REQUIRE SSL / TLS) ;
--    - accès limité à l'hôte (localhost ici ; '192.168.10.%' sur le réseau de l'entreprise).
-- ---------------------------------------------------------------------
DROP USER IF EXISTS 'dg_hounkpatin'@'localhost', 'com_agbossou'@'localhost', 'com_dossou'@'localhost',
                    'com_soglo'@'localhost', 'ach_adjovi'@'localhost', 'mag_kpossou'@'localhost',
                    'cpt_tossou'@'localhost', 'rh_gbaguidi'@'localhost', 'adm_zinsou'@'localhost',
                    'svc_sauvegarde'@'localhost';

CREATE USER 'dg_hounkpatin'@'localhost' IDENTIFIED BY 'Dg#Africa-2026!'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'com_agbossou'@'localhost' IDENTIFIED BY 'Ventes#Mireille-26'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'com_dossou'@'localhost' IDENTIFIED BY 'Ventes#Fabrice-26'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'com_soglo'@'localhost' IDENTIFIED BY 'Ventes#Nadege-26'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'ach_adjovi'@'localhost' IDENTIFIED BY 'Achats#Serge-2026'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'mag_kpossou'@'localhost' IDENTIFIED BY 'Stock#Eric-2026!'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'cpt_tossou'@'localhost' IDENTIFIED BY 'Compta#Clarisse-26'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'rh_gbaguidi'@'localhost' IDENTIFIED BY 'Rh#Aurore-2026!'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 3
  PASSWORD EXPIRE INTERVAL 90 DAY PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
CREATE USER 'adm_zinsou'@'localhost' IDENTIFIED BY 'Admin#Landry-2026!'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 5
  PASSWORD EXPIRE INTERVAL 60 DAY PASSWORD HISTORY 10 PASSWORD REUSE INTERVAL 365 DAY
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 2;
CREATE USER 'svc_sauvegarde'@'localhost' IDENTIFIED BY 'Backup#Africa-2026!'
  REQUIRE SSL WITH MAX_USER_CONNECTIONS 1
  PASSWORD EXPIRE NEVER FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;

-- Attribution des rôles et activation par défaut à la connexion
GRANT r_direction    TO 'dg_hounkpatin'@'localhost';
GRANT r_commercial   TO 'com_agbossou'@'localhost', 'com_dossou'@'localhost', 'com_soglo'@'localhost';
GRANT r_achats       TO 'ach_adjovi'@'localhost';
GRANT r_magasin      TO 'mag_kpossou'@'localhost';
GRANT r_comptabilite TO 'cpt_tossou'@'localhost';
GRANT r_rh           TO 'rh_gbaguidi'@'localhost';
GRANT r_admin_bd     TO 'adm_zinsou'@'localhost';
GRANT r_sauvegarde   TO 'svc_sauvegarde'@'localhost';
SET DEFAULT ROLE ALL TO 'dg_hounkpatin'@'localhost', 'com_agbossou'@'localhost', 'com_dossou'@'localhost',
                        'com_soglo'@'localhost', 'ach_adjovi'@'localhost', 'mag_kpossou'@'localhost',
                        'cpt_tossou'@'localhost', 'rh_gbaguidi'@'localhost', 'adm_zinsou'@'localhost',
                        'svc_sauvegarde'@'localhost';

-- ---------------------------------------------------------------------
-- 4. Contrôle : qui a quoi
-- ---------------------------------------------------------------------
SELECT user AS compte, host, account_locked AS verrouille, password_lifetime AS expiration_j,
       JSON_EXTRACT(user_attributes, '$.Password_locking.failed_login_attempts') AS echecs_max
  FROM mysql.user
 WHERE user IN ('dg_hounkpatin','com_agbossou','com_dossou','com_soglo','ach_adjovi','mag_kpossou',
                'cpt_tossou','rh_gbaguidi','adm_zinsou','svc_sauvegarde')
 ORDER BY user;
