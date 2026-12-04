-- =====================================================================
-- AFRICA BUSINESS SARL — Modèle physique de données (MPD)
-- SGBD : MySQL 8.0 (moteur InnoDB, jeu de caractères utf8mb4)
-- Auteur : Aimé Césaire Charlemagne AHOTONHOU — ENSGMM / UNSTIM
-- Exécution : mysql -u root -p < 01_schema.sql
-- =====================================================================

DROP DATABASE IF EXISTS africa_business;
CREATE DATABASE africa_business
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE africa_business;

-- ---------------------------------------------------------------------
-- 1. Organisation interne : services, employés, comptes applicatifs
-- ---------------------------------------------------------------------
CREATE TABLE service (
  id_service       SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code_service     VARCHAR(10)  NOT NULL,
  libelle          VARCHAR(60)  NOT NULL,
  responsabilites  VARCHAR(150) NOT NULL,
  CONSTRAINT uq_service_code UNIQUE (code_service)
) ENGINE=InnoDB COMMENT='RG1 : six services de l''entreprise';

CREATE TABLE employe (
  id_employe     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  matricule      VARCHAR(12)  NOT NULL,
  nom            VARCHAR(50)  NOT NULL,
  prenoms        VARCHAR(80)  NOT NULL,
  adresse        VARCHAR(120) NOT NULL,
  telephone      VARCHAR(20)  NOT NULL,
  email          VARCHAR(100) NULL,
  fonction       VARCHAR(60)  NOT NULL,
  date_embauche  DATE         NOT NULL,
  actif          BOOLEAN      NOT NULL DEFAULT TRUE,
  id_service     SMALLINT UNSIGNED NOT NULL,
  CONSTRAINT uq_employe_matricule UNIQUE (matricule),
  CONSTRAINT uq_employe_telephone UNIQUE (telephone),
  CONSTRAINT fk_employe_service FOREIGN KEY (id_service)
    REFERENCES service (id_service) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='RG2 : un employé appartient à un et un seul service';

CREATE TABLE compte_utilisateur (
  id_compte           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  login               VARCHAR(30)  NOT NULL,
  mot_de_passe_hash   CHAR(64)     NOT NULL COMMENT 'SHA-256 salé, jamais en clair',
  sel                 CHAR(32)     NOT NULL,
  role                ENUM('DIRECTEUR','COMMERCIAL','ACHETEUR','MAGASINIER',
                           'COMPTABLE','RH','ADMINISTRATEUR') NOT NULL,
  actif               BOOLEAN      NOT NULL DEFAULT TRUE,
  echecs_connexion    TINYINT UNSIGNED NOT NULL DEFAULT 0,
  derniere_connexion  DATETIME     NULL,
  id_employe          INT UNSIGNED NOT NULL,
  CONSTRAINT uq_compte_login   UNIQUE (login),
  CONSTRAINT uq_compte_employe UNIQUE (id_employe),
  CONSTRAINT fk_compte_employe FOREIGN KEY (id_employe)
    REFERENCES employe (id_employe) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='RG3 : un employé possède au plus un compte applicatif';

-- ---------------------------------------------------------------------
-- 2. Référentiels commerciaux : clients, catégories, produits, fournisseurs
-- ---------------------------------------------------------------------
CREATE TABLE client (
  id_client      INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code_client    VARCHAR(12)  NOT NULL,
  type_client    ENUM('PARTICULIER','ENTREPRISE') NOT NULL,
  nom            VARCHAR(100) NOT NULL COMMENT 'Nom ou raison sociale',
  prenoms        VARCHAR(80)  NULL,
  telephone      VARCHAR(20)  NOT NULL,
  email          VARCHAR(100) NULL,
  adresse        VARCHAR(120) NULL,
  ifu            CHAR(13)     NULL COMMENT 'Identifiant fiscal unique (entreprises)',
  date_creation  DATE         NOT NULL,
  CONSTRAINT uq_client_code      UNIQUE (code_client),
  CONSTRAINT uq_client_telephone UNIQUE (telephone),
  CONSTRAINT uq_client_ifu       UNIQUE (ifu)
) ENGINE=InnoDB COMMENT='RG4 : le téléphone identifie un client de façon unique (évite les doublons)';

CREATE TABLE categorie (
  id_categorie  SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  libelle       VARCHAR(60) NOT NULL,
  CONSTRAINT uq_categorie_libelle UNIQUE (libelle)
) ENGINE=InnoDB;

CREATE TABLE produit (
  id_produit      INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  reference       VARCHAR(20)   NOT NULL,
  designation     VARCHAR(120)  NOT NULL,
  prix_achat      DECIMAL(12,2) NOT NULL,
  prix_vente      DECIMAL(12,2) NOT NULL,
  quantite_stock  INT UNSIGNED  NOT NULL DEFAULT 0,
  seuil_alerte    INT UNSIGNED  NOT NULL DEFAULT 5,
  actif           BOOLEAN       NOT NULL DEFAULT TRUE,
  id_categorie    SMALLINT UNSIGNED NOT NULL,
  CONSTRAINT uq_produit_reference UNIQUE (reference),
  CONSTRAINT ck_produit_prix CHECK (prix_achat > 0 AND prix_vente >= prix_achat),
  CONSTRAINT fk_produit_categorie FOREIGN KEY (id_categorie)
    REFERENCES categorie (id_categorie) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='RG5 : stock jamais négatif (UNSIGNED) ; RG6 : prix de vente >= prix d''achat';

CREATE TABLE fournisseur (
  id_fournisseur  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  raison_sociale  VARCHAR(100) NOT NULL,
  contact         VARCHAR(80)  NOT NULL,
  telephone       VARCHAR(20)  NOT NULL,
  email           VARCHAR(100) NULL,
  adresse         VARCHAR(120) NOT NULL,
  pays            VARCHAR(40)  NOT NULL DEFAULT 'Bénin',
  CONSTRAINT uq_fournisseur_raison UNIQUE (raison_sociale)
) ENGINE=InnoDB;

-- Association « proposer » (FOURNISSEUR 0,n — 1,n PRODUIT)
CREATE TABLE fournir (
  id_fournisseur      INT UNSIGNED NOT NULL,
  id_produit          INT UNSIGNED NOT NULL,
  prix_fournisseur    DECIMAL(12,2) NOT NULL,
  delai_livraison_j   TINYINT UNSIGNED NOT NULL DEFAULT 7,
  PRIMARY KEY (id_fournisseur, id_produit),
  CONSTRAINT fk_fournir_fournisseur FOREIGN KEY (id_fournisseur)
    REFERENCES fournisseur (id_fournisseur) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_fournir_produit FOREIGN KEY (id_produit)
    REFERENCES produit (id_produit) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 3. Cycle des achats : commande fournisseur, lignes, réception
-- ---------------------------------------------------------------------
CREATE TABLE commande_fournisseur (
  id_commande     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero          VARCHAR(20) NOT NULL,
  date_commande   DATE        NOT NULL,
  date_prevue     DATE        NULL,
  statut          ENUM('BROUILLON','APPROUVEE','ENVOYEE','PARTIELLEMENT_RECUE','RECUE','ANNULEE')
                  NOT NULL DEFAULT 'BROUILLON',
  id_fournisseur  INT UNSIGNED NOT NULL,
  id_employe      INT UNSIGNED NOT NULL COMMENT 'Agent des achats émetteur',
  CONSTRAINT uq_commande_numero UNIQUE (numero),
  CONSTRAINT fk_commande_fournisseur FOREIGN KEY (id_fournisseur)
    REFERENCES fournisseur (id_fournisseur) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_commande_employe FOREIGN KEY (id_employe)
    REFERENCES employe (id_employe) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE ligne_commande (
  id_commande         INT UNSIGNED NOT NULL,
  id_produit          INT UNSIGNED NOT NULL,
  quantite_commandee  INT UNSIGNED NOT NULL,
  quantite_recue      INT UNSIGNED NOT NULL DEFAULT 0,
  prix_unitaire       DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (id_commande, id_produit),
  CONSTRAINT ck_ligne_commande_qte CHECK (quantite_commandee > 0 AND quantite_recue <= quantite_commandee),
  CONSTRAINT fk_lc_commande FOREIGN KEY (id_commande)
    REFERENCES commande_fournisseur (id_commande) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_lc_produit FOREIGN KEY (id_produit)
    REFERENCES produit (id_produit) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='Composition : une ligne n''existe pas sans sa commande';

-- ---------------------------------------------------------------------
-- 4. Cycle des ventes : vente, lignes, facture, paiement
-- ---------------------------------------------------------------------
CREATE TABLE vente (
  id_vente    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero      VARCHAR(20) NOT NULL,
  date_vente  DATETIME    NOT NULL,
  statut      ENUM('EN_COURS','VALIDEE','ANNULEE') NOT NULL DEFAULT 'EN_COURS',
  id_client   INT UNSIGNED NOT NULL,
  id_employe  INT UNSIGNED NOT NULL COMMENT 'Commercial ayant réalisé la vente',
  CONSTRAINT uq_vente_numero UNIQUE (numero),
  CONSTRAINT fk_vente_client FOREIGN KEY (id_client)
    REFERENCES client (id_client) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_vente_employe FOREIGN KEY (id_employe)
    REFERENCES employe (id_employe) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE ligne_vente (
  id_vente       INT UNSIGNED NOT NULL,
  id_produit     INT UNSIGNED NOT NULL,
  quantite       INT UNSIGNED NOT NULL,
  prix_unitaire  DECIMAL(12,2) NOT NULL COMMENT 'Prix figé au moment de la vente',
  taux_remise    DECIMAL(5,2)  NOT NULL DEFAULT 0,
  PRIMARY KEY (id_vente, id_produit),
  CONSTRAINT ck_ligne_vente CHECK (quantite > 0 AND taux_remise BETWEEN 0 AND 30),
  CONSTRAINT fk_lv_vente FOREIGN KEY (id_vente)
    REFERENCES vente (id_vente) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_lv_produit FOREIGN KEY (id_produit)
    REFERENCES produit (id_produit) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='RG7 : une vente concerne un ou plusieurs produits';

CREATE TABLE facture (
  id_facture     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero         VARCHAR(20)   NOT NULL,
  date_facture   DATETIME      NOT NULL,
  date_echeance  DATE          NOT NULL,
  montant_ht     DECIMAL(14,2) NOT NULL,
  taux_tva       DECIMAL(5,2)  NOT NULL DEFAULT 18.00,
  montant_tva    DECIMAL(14,2) NOT NULL,
  montant_ttc    DECIMAL(14,2) NOT NULL,
  statut         ENUM('IMPAYEE','PARTIELLEMENT_PAYEE','PAYEE','ANNULEE') NOT NULL DEFAULT 'IMPAYEE',
  id_vente       INT UNSIGNED  NOT NULL,
  CONSTRAINT uq_facture_numero UNIQUE (numero),
  CONSTRAINT uq_facture_vente  UNIQUE (id_vente),
  CONSTRAINT ck_facture_montants CHECK (montant_ttc = montant_ht + montant_tva),
  CONSTRAINT fk_facture_vente FOREIGN KEY (id_vente)
    REFERENCES vente (id_vente) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='RG8 : une vente validée donne lieu à une et une seule facture';

CREATE TABLE paiement (
  id_paiement    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  date_paiement  DATETIME      NOT NULL,
  montant        DECIMAL(14,2) NOT NULL,
  mode_paiement  ENUM('ESPECES','MOBILE_MONEY','CHEQUE','VIREMENT','CARTE') NOT NULL,
  reference      VARCHAR(40)   NULL COMMENT 'N° de transaction, de chèque…',
  id_facture     INT UNSIGNED  NOT NULL,
  id_employe     INT UNSIGNED  NOT NULL COMMENT 'Comptable ayant encaissé',
  CONSTRAINT ck_paiement_montant CHECK (montant > 0),
  CONSTRAINT fk_paiement_facture FOREIGN KEY (id_facture)
    REFERENCES facture (id_facture) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_paiement_employe FOREIGN KEY (id_employe)
    REFERENCES employe (id_employe) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='RG9 : une facture peut être réglée en plusieurs paiements';

-- ---------------------------------------------------------------------
-- 5. Traçabilité : mouvements de stock et journal d'audit
-- ---------------------------------------------------------------------
CREATE TABLE mouvement_stock (
  id_mouvement    BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  date_mouvement  DATETIME NOT NULL,
  type_mouvement  ENUM('ENTREE','SORTIE','AJUSTEMENT') NOT NULL,
  quantite        INT      NOT NULL COMMENT 'Positive en entrée, négative en sortie',
  stock_apres     INT UNSIGNED NOT NULL,
  motif           VARCHAR(120) NOT NULL,
  id_produit      INT UNSIGNED NOT NULL,
  id_employe      INT UNSIGNED NOT NULL,
  id_vente        INT UNSIGNED NULL,
  id_commande     INT UNSIGNED NULL,
  CONSTRAINT fk_ms_produit  FOREIGN KEY (id_produit)  REFERENCES produit (id_produit),
  CONSTRAINT fk_ms_employe  FOREIGN KEY (id_employe)  REFERENCES employe (id_employe),
  CONSTRAINT fk_ms_vente    FOREIGN KEY (id_vente)    REFERENCES vente (id_vente),
  CONSTRAINT fk_ms_commande FOREIGN KEY (id_commande) REFERENCES commande_fournisseur (id_commande)
) ENGINE=InnoDB COMMENT='RG10 : toute variation de stock est tracée';

CREATE TABLE journal_audit (
  id_journal    BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  date_action   DATETIME(3)  NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  utilisateur   VARCHAR(80)  NOT NULL,
  action        ENUM('INSERT','UPDATE','DELETE') NOT NULL,
  table_cible   VARCHAR(40)  NOT NULL,
  id_cible      VARCHAR(40)  NOT NULL,
  detail        VARCHAR(255) NULL
) ENGINE=InnoDB COMMENT='Qui a fait quoi, quand (sécurité et non-répudiation)';

-- Numérotation continue des pièces (factures, ventes, commandes) : sans trou ni doublon
CREATE TABLE sequence_document (
  code_document   CHAR(3)  NOT NULL,
  annee           SMALLINT NOT NULL,
  dernier_numero  INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (code_document, annee)
) ENGINE=InnoDB COMMENT='RG11 : les factures sont numérotées sans rupture par année';

-- ---------------------------------------------------------------------
-- 6. Index secondaires (accélèrent les états de gestion)
-- ---------------------------------------------------------------------
CREATE INDEX ix_vente_date        ON vente (date_vente);
CREATE INDEX ix_vente_statut_date ON vente (statut, date_vente);
CREATE INDEX ix_paiement_date     ON paiement (date_paiement);
CREATE INDEX ix_facture_statut    ON facture (statut);
CREATE INDEX ix_client_nom        ON client (nom);
CREATE INDEX ix_produit_designation ON produit (designation);
CREATE INDEX ix_ms_produit_date   ON mouvement_stock (id_produit, date_mouvement);
