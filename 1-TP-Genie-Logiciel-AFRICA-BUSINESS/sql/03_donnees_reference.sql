-- =====================================================================
-- AFRICA BUSINESS SARL — Jeu de données de référence (fictif)
-- Services, employés, comptes, clients, catégories, produits, fournisseurs
-- =====================================================================
USE africa_business;

INSERT INTO service (code_service, libelle, responsabilites) VALUES
 ('DG',   'Direction Générale',      'Supervise l''entreprise'),
 ('COM',  'Commercial',              'Gestion des clients et des ventes'),
 ('ACH',  'Achats',                  'Approvisionnement en marchandises'),
 ('MAG',  'Magasin',                 'Gestion des produits et des stocks'),
 ('CPT',  'Comptabilité',            'Gestion des paiements et des recettes'),
 ('RH',   'Ressources humaines',     'Gestion des employés');

INSERT INTO employe (matricule, nom, prenoms, adresse, telephone, email, fonction, date_embauche, id_service) VALUES
 ('AB-001', 'HOUNKPATIN', 'Romuald Sèna',      'Cotonou, Haie Vive',      '+229 0197000101', 'dg@africabusiness.bj',          'Directeur général',             '2018-03-01', 1),
 ('AB-002', 'AGBOSSOU',   'Mireille Ayaba',    'Cotonou, Fidjrossè',      '+229 0197000102', 'm.agbossou@africabusiness.bj',  'Responsable commerciale',       '2019-01-15', 2),
 ('AB-003', 'DOSSOU-YOVO','Fabrice Koffi',     'Abomey-Calavi, Godomey',  '+229 0197000103', 'f.dossou@africabusiness.bj',    'Commercial',                    '2021-06-01', 2),
 ('AB-004', 'SOGLO',      'Nadège Houéfa',     'Cotonou, Akpakpa',        '+229 0197000104', 'n.soglo@africabusiness.bj',     'Commerciale',                   '2022-09-12', 2),
 ('AB-005', 'ADJOVI',     'Serge Mahougnon',   'Porto-Novo, Ouando',      '+229 0197000105', 's.adjovi@africabusiness.bj',    'Responsable des achats',        '2019-05-20', 3),
 ('AB-006', 'KPOSSOU',    'Éric Dossa',        'Cotonou, Agla',           '+229 0197000106', 'e.kpossou@africabusiness.bj',   'Magasinier',                    '2020-02-03', 4),
 ('AB-007', 'TOSSOU',     'Clarisse Afiavi',   'Cotonou, Cadjèhoun',      '+229 0197000107', 'c.tossou@africabusiness.bj',    'Comptable',                     '2019-11-04', 5),
 ('AB-008', 'GBAGUIDI',   'Aurore Sika',       'Abomey-Calavi, Zogbadjè', '+229 0197000108', 'a.gbaguidi@africabusiness.bj',  'Responsable RH',                '2020-07-01', 6),
 ('AB-009', 'ZINSOU',     'Landry Codjo',      'Cotonou, Gbégamey',       '+229 0197000109', 'l.zinsou@africabusiness.bj',    'Administrateur système et BD',  '2023-01-09', 1);

-- Comptes applicatifs : mot de passe jamais stocké en clair (SHA-256 + sel aléatoire)
INSERT INTO compte_utilisateur (login, sel, mot_de_passe_hash, role, id_employe)
SELECT x.login, x.sel, SHA2(CONCAT(x.sel, x.mdp), 256), x.role, x.id_employe
  FROM (SELECT 'r.hounkpatin' login, MD5(RAND()) sel, 'Dg#Africa2026!'  mdp, 'DIRECTEUR'      role, 1 id_employe UNION ALL
        SELECT 'm.agbossou',  MD5(RAND()), 'Com#Mireille26!', 'COMMERCIAL',     2 UNION ALL
        SELECT 'f.dossou',    MD5(RAND()), 'Com#Fabrice26!',  'COMMERCIAL',     3 UNION ALL
        SELECT 'n.soglo',     MD5(RAND()), 'Com#Nadege26!',   'COMMERCIAL',     4 UNION ALL
        SELECT 's.adjovi',    MD5(RAND()), 'Ach#Serge2026!',  'ACHETEUR',       5 UNION ALL
        SELECT 'e.kpossou',   MD5(RAND()), 'Mag#Eric2026!',   'MAGASINIER',     6 UNION ALL
        SELECT 'c.tossou',    MD5(RAND()), 'Cpt#Clarisse26!', 'COMPTABLE',      7 UNION ALL
        SELECT 'a.gbaguidi',  MD5(RAND()), 'Rh#Aurore2026!',  'RH',             8 UNION ALL
        SELECT 'l.zinsou',    MD5(RAND()), 'Adm#Landry2026!', 'ADMINISTRATEUR', 9) x;

INSERT INTO client (code_client, type_client, nom, prenoms, telephone, email, adresse, ifu, date_creation) VALUES
 ('CL-0001', 'ENTREPRISE',  'Cabinet d''expertise comptable Lokossa Conseil', NULL, '+229 0161100001', 'contact@lokossaconseil.bj', 'Cotonou, Ganhi',          '3201800012345', '2024-02-10'),
 ('CL-0002', 'ENTREPRISE',  'Cyber Espace Zogbo',            NULL,            '+229 0161100002', 'cyberzogbo@mail.bj',      'Cotonou, Zogbo',          '3201900023456', '2024-03-05'),
 ('CL-0003', 'ENTREPRISE',  'Complexe scolaire Les Étoiles de Calavi', NULL,  '+229 0161100003', 'etoiles.calavi@mail.bj',  'Abomey-Calavi, Tankpè',   '3202000034567', '2024-05-18'),
 ('CL-0004', 'ENTREPRISE',  'ONG Mains Unies pour le Développement', NULL,    '+229 0161100004', 'mainsunies@ong.bj',       'Porto-Novo, Avakpa',      '3202100045678', '2024-06-01'),
 ('CL-0005', 'ENTREPRISE',  'Hôtel La Lagune Bleue',         NULL,            '+229 0161100005', 'reservation@lagunebleue.bj','Grand-Popo, Avlékété',   '3202200056789', '2024-09-23'),
 ('CL-0006', 'ENTREPRISE',  'Clinique Médicale Saint-Gabriel de Bohicon', NULL,'+229 0161100006', 'clinique.sg@mail.bj',     'Bohicon, Sodohomè',       '3202300067890', '2025-01-14'),
 ('CL-0007', 'ENTREPRISE',  'Imprimerie Graphik Plus',       NULL,            '+229 0161100007', 'graphikplus@mail.bj',     'Cotonou, Dantokpa',       '3202300078901', '2025-04-02'),
 ('CL-0008', 'PARTICULIER', 'AHOUANSOU',  'Ghislain',                         '+229 0161100008', 'g.ahouansou@mail.bj',     'Cotonou, Vèdoko',         NULL,            '2025-02-20'),
 ('CL-0009', 'PARTICULIER', 'DJIDONOU',   'Rachelle',                         '+229 0161100009', NULL,                      'Abomey-Calavi, Arconville', NULL,          '2025-03-11'),
 ('CL-0010', 'PARTICULIER', 'HOUNSOU',    'Prudence',                         '+229 0161100010', 'p.hounsou@mail.bj',       'Cotonou, Sainte-Rita',    NULL,            '2025-05-30'),
 ('CL-0011', 'PARTICULIER', 'KOUTON',     'Bertin',                           '+229 0161100011', NULL,                      'Ouidah, Tové',            NULL,            '2025-07-07'),
 ('CL-0012', 'PARTICULIER', 'MÈDÉGAN',    'Josiane',                          '+229 0161100012', 'j.medegan@mail.bj',       'Cotonou, Menontin',       NULL,            '2025-08-19'),
 ('CL-0013', 'PARTICULIER', 'ASSOGBA',    'Fortuné',                          '+229 0161100013', NULL,                      'Porto-Novo, Djassin',     NULL,            '2025-10-02'),
 ('CL-0014', 'ENTREPRISE',  'Mairie annexe de Godomey (service technique)', NULL, '+229 0161100014', 'st.godomey@mail.bj', 'Abomey-Calavi, Godomey',  '3202500089012', '2026-01-12'),
 ('CL-0015', 'PARTICULIER', 'TCHIBOZO',   'Arnaud',                           '+229 0161100015', 'a.tchibozo@mail.bj',      'Cotonou, Cocotomey',      NULL,            '2026-06-25');

INSERT INTO categorie (libelle) VALUES
 ('Ordinateurs'), ('Périphériques'), ('Impression'), ('Réseau'), ('Stockage'),
 ('Énergie'), ('Fournitures de bureau'), ('Mobilier de bureau');

-- Stock initial à 0 : il est constitué par l'inventaire d'ouverture (traçé dans mouvement_stock)
INSERT INTO produit (reference, designation, prix_achat, prix_vente, seuil_alerte, id_categorie) VALUES
 ('ORD-PORT-01', 'Ordinateur portable HP ProBook 450 (Core i5, 8 Go, SSD 512 Go)',   395000, 485000, 4, 1),
 ('ORD-PORT-02', 'Ordinateur portable Lenovo ThinkPad E14 (Core i7, 16 Go)',         560000, 690000, 3, 1),
 ('ORD-BUR-01',  'Ordinateur de bureau Dell OptiPlex (Core i5) avec écran 22"',      420000, 520000, 3, 1),
 ('ORD-TAB-01',  'Tablette Samsung Galaxy Tab A9 64 Go',                             115000, 149000, 3, 1),
 ('PER-SOU-01',  'Souris optique USB Logitech B100',                                   2800,   5000, 20, 2),
 ('PER-SOU-02',  'Souris sans fil Logitech M185',                                      6500,  10500, 15, 2),
 ('PER-CLA-01',  'Clavier USB AZERTY Logitech K120',                                   5500,   9000, 15, 2),
 ('PER-ECR-01',  'Écran 24" Full HD Samsung',                                          78000,  99000, 4, 2),
 ('PER-WEB-01',  'Webcam HD 1080p avec micro',                                         14000,  22000, 5, 2),
 ('PER-CAS-01',  'Casque micro USB pour visioconférence',                              9500,  15000, 5, 2),
 ('IMP-LAS-01',  'Imprimante laser HP LaserJet M111w',                                 82000, 105000, 3, 3),
 ('IMP-MFP-01',  'Imprimante multifonction Epson EcoTank L3250',                      118000, 149000, 3, 3),
 ('IMP-TON-01',  'Toner HP 150A noir',                                                 26000,  36000, 8, 3),
 ('IMP-ENC-01',  'Lot 4 bouteilles d''encre Epson 103',                                 14500,  21000, 8, 3),
 ('RES-ROU-01',  'Routeur Wi-Fi 6 TP-Link Archer AX23',                                38000,  52000, 3, 4),
 ('RES-SWI-01',  'Switch 16 ports Gigabit',                                            42000,  58000, 2, 4),
 ('RES-CAB-01',  'Câble réseau RJ45 Cat6 (rouleau 305 m)',                             48000,  65000, 2, 4),
 ('STO-CLE-01',  'Clé USB 64 Go SanDisk',                                               3800,   6500, 25, 5),
 ('STO-DD-01',   'Disque dur externe 1 To Seagate',                                    32000,  45000, 5, 5),
 ('ENE-OND-01',  'Onduleur 1200 VA APC',                                               68000,  89000, 3, 6),
 ('ENE-MUL-01',  'Multiprise parafoudre 6 prises',                                      6000,  10000, 10, 6),
 ('FOU-RAM-01',  'Rame de papier A4 80 g (500 feuilles)',                               2700,   3800, 50, 7),
 ('FOU-CLA-01',  'Classeur à levier (lot de 10)',                                       9000,  13500, 10, 7),
 ('MOB-FAU-01',  'Fauteuil de bureau ergonomique',                                     72000,  98000, 2, 8),
 ('MOB-BUR-01',  'Bureau d''angle 160 cm',                                             115000, 155000, 1, 8),
 ('PER-PRO-01',  'Vidéoprojecteur Epson EB-E01',                                      265000, 330000, 1, 2);

INSERT INTO fournisseur (raison_sociale, contact, telephone, email, adresse, pays) VALUES
 ('Bénin Informatique Distribution',   'M. Christian AKPO',    '+229 0162200001', 'commandes@bid.bj',          'Cotonou, Zone industrielle', 'Bénin'),
 ('Lagos Tech Wholesale Ltd',          'Mrs Funmi ADEYEMI',    '+234 8030000002', 'sales@lagostechws.ng',      'Lagos, Ikeja Computer Village', 'Nigeria'),
 ('Office Pro Afrique de l''Ouest',    'Mme Awa DIALLO',       '+221 770000003',  'contact@officepro-ao.sn',   'Dakar, Plateau',             'Sénégal'),
 ('Papeterie Centrale du Golfe',       'M. Pascal HOUNGBO',    '+229 0162200004', 'ventes@papeteriegolfe.bj',  'Cotonou, Missèbo',           'Bénin'),
 ('ÉnergieSûre Togo',                  'M. Kodjo AMEGAH',      '+228 90000005',   'info@energiesure.tg',       'Lomé, Bè',                   'Togo'),
 ('Mobilier Moderne SARL',             'Mme Edwige ALLADAYE',  '+229 0162200006', 'mobiliermoderne@mail.bj',   'Porto-Novo, Tokpota',        'Bénin');

-- Qui propose quoi (prix fournisseur, délai)
INSERT INTO fournir (id_fournisseur, id_produit, prix_fournisseur, delai_livraison_j)
SELECT 1, id_produit, prix_achat, 5 FROM produit WHERE id_categorie IN (1,2,4,5) UNION ALL
SELECT 2, id_produit, ROUND(prix_achat * 0.96, -2), 12 FROM produit WHERE id_categorie IN (1,2) UNION ALL
SELECT 3, id_produit, prix_achat, 15 FROM produit WHERE id_categorie IN (3,7) UNION ALL
SELECT 4, id_produit, ROUND(prix_achat * 0.98, -2), 3 FROM produit WHERE id_categorie = 7 UNION ALL
SELECT 5, id_produit, prix_achat, 10 FROM produit WHERE id_categorie = 6 UNION ALL
SELECT 6, id_produit, prix_achat, 7 FROM produit WHERE id_categorie = 8;
