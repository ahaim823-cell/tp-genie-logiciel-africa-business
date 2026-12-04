-- =====================================================================
-- AFRICA BUSINESS SARL — Trois mois d'activité (01/09/2026 – 03/12/2026)
-- Fichier généré par scripts/generer_operations.py (graine 2026) : ne pas modifier à la main.
-- Chaque opération passe par une procédure stockée : contrôles de stock, numérotation,
-- facturation et statut des factures sont appliqués par la base elle-même.
-- =====================================================================
USE africa_business;
-- Inventaire d'ouverture au 31/08/2026 (constitue le stock initial, tracé)
UPDATE produit SET quantite_stock = 12 WHERE id_produit = 1;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 12, 12, 'Inventaire d''ouverture', 1, 6);
UPDATE produit SET quantite_stock = 6 WHERE id_produit = 2;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 6, 6, 'Inventaire d''ouverture', 2, 6);
UPDATE produit SET quantite_stock = 7 WHERE id_produit = 3;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 7, 7, 'Inventaire d''ouverture', 3, 6);
UPDATE produit SET quantite_stock = 8 WHERE id_produit = 4;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 8, 8, 'Inventaire d''ouverture', 4, 6);
UPDATE produit SET quantite_stock = 70 WHERE id_produit = 5;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 70, 70, 'Inventaire d''ouverture', 5, 6);
UPDATE produit SET quantite_stock = 45 WHERE id_produit = 6;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 45, 45, 'Inventaire d''ouverture', 6, 6);
UPDATE produit SET quantite_stock = 45 WHERE id_produit = 7;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 45, 45, 'Inventaire d''ouverture', 7, 6);
UPDATE produit SET quantite_stock = 10 WHERE id_produit = 8;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 10, 10, 'Inventaire d''ouverture', 8, 6);
UPDATE produit SET quantite_stock = 15 WHERE id_produit = 9;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 15, 15, 'Inventaire d''ouverture', 9, 6);
UPDATE produit SET quantite_stock = 18 WHERE id_produit = 10;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 18, 18, 'Inventaire d''ouverture', 10, 6);
UPDATE produit SET quantite_stock = 6 WHERE id_produit = 11;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 6, 6, 'Inventaire d''ouverture', 11, 6);
UPDATE produit SET quantite_stock = 6 WHERE id_produit = 12;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 6, 6, 'Inventaire d''ouverture', 12, 6);
UPDATE produit SET quantite_stock = 20 WHERE id_produit = 13;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 20, 20, 'Inventaire d''ouverture', 13, 6);
UPDATE produit SET quantite_stock = 20 WHERE id_produit = 14;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 20, 20, 'Inventaire d''ouverture', 14, 6);
UPDATE produit SET quantite_stock = 8 WHERE id_produit = 15;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 8, 8, 'Inventaire d''ouverture', 15, 6);
UPDATE produit SET quantite_stock = 4 WHERE id_produit = 16;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 4, 4, 'Inventaire d''ouverture', 16, 6);
UPDATE produit SET quantite_stock = 3 WHERE id_produit = 17;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 3, 3, 'Inventaire d''ouverture', 17, 6);
UPDATE produit SET quantite_stock = 60 WHERE id_produit = 18;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 60, 60, 'Inventaire d''ouverture', 18, 6);
UPDATE produit SET quantite_stock = 12 WHERE id_produit = 19;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 12, 12, 'Inventaire d''ouverture', 19, 6);
UPDATE produit SET quantite_stock = 8 WHERE id_produit = 20;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 8, 8, 'Inventaire d''ouverture', 20, 6);
UPDATE produit SET quantite_stock = 30 WHERE id_produit = 21;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 30, 30, 'Inventaire d''ouverture', 21, 6);
UPDATE produit SET quantite_stock = 150 WHERE id_produit = 22;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 150, 150, 'Inventaire d''ouverture', 22, 6);
UPDATE produit SET quantite_stock = 25 WHERE id_produit = 23;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 25, 25, 'Inventaire d''ouverture', 23, 6);
UPDATE produit SET quantite_stock = 5 WHERE id_produit = 24;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 5, 5, 'Inventaire d''ouverture', 24, 6);
UPDATE produit SET quantite_stock = 2 WHERE id_produit = 25;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 2, 2, 'Inventaire d''ouverture', 25, 6);
UPDATE produit SET quantite_stock = 2 WHERE id_produit = 26;
INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif, id_produit, id_employe) VALUES ('2026-08-31 17:00:00', 'AJUSTEMENT', 2, 2, 'Inventaire d''ouverture', 26, 6);

-- Vente 1
CALL sp_creer_vente(12, 2, '2026-09-03 15:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 18, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 19, 1, 0);
CALL sp_valider_vente(@v, @f1);

-- Vente 2
CALL sp_creer_vente(6, 2, '2026-09-05 09:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 22, 7, 0);
CALL sp_valider_vente(@v, @f2);

CALL sp_enregistrer_paiement(@f2, 15700.0, 'VIREMENT', 'VIR-0020', 7, '2026-09-05 11:55:00');

-- Vente 3
CALL sp_creer_vente(8, 2, '2026-09-09 15:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 14, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 1, 1, 0);
CALL sp_valider_vente(@v, @f3);

-- Vente 4
CALL sp_creer_vente(7, 3, '2026-09-10 15:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 24, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 19, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 5, 6, 0);
CALL sp_valider_vente(@v, @f4);

CALL sp_enregistrer_paiement(@f4, 186400.0, 'MOBILE_MONEY', 'MOB-0040', 7, '2026-09-10 17:55:00');

-- Vente 5
CALL sp_creer_vente(6, 3, '2026-09-11 16:20:00', @v);
CALL sp_ajouter_ligne_vente(@v, 7, 3, 0);
CALL sp_ajouter_ligne_vente(@v, 9, 2, 0);
CALL sp_valider_vente(@v, @f5);

CALL sp_enregistrer_paiement(@f1, 43100.0, 'MOBILE_MONEY', 'MOB-0010', 7, '2026-09-11 18:12:00');

CALL sp_enregistrer_paiement(@f5, 33500.0, 'CARTE', 'CAR-0050', 7, '2026-09-11 19:20:00');

CALL sp_enregistrer_paiement(@f3, 298500.0, 'MOBILE_MONEY', 'MOB-0030', 7, '2026-09-12 18:55:00');

-- Vente 6
CALL sp_creer_vente(4, 3, '2026-09-13 16:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 13, 2, 5);
CALL sp_ajouter_ligne_vente(@v, 8, 3, 5);
CALL sp_ajouter_ligne_vente(@v, 22, 10, 5);
CALL sp_ajouter_ligne_vente(@v, 3, 1, 5);
CALL sp_valider_vente(@v, @f6);

-- Vente 7
CALL sp_creer_vente(5, 3, '2026-09-14 12:41:00', @v);
CALL sp_ajouter_ligne_vente(@v, 24, 1, 0);
CALL sp_valider_vente(@v, @f7);

CALL sp_enregistrer_paiement(@f7, 57800.0, 'VIREMENT', 'VIR-0070', 7, '2026-09-14 13:41:00');

CALL sp_enregistrer_paiement(@f1, 43040.0, 'VIREMENT', 'VIR-0011', 7, '2026-09-14 19:12:00');

-- Commande fournisseur n° 1
CALL sp_creer_commande(1, 5, DATE('2026-09-15 09:00:00'), @cmd1);
CALL sp_ajouter_ligne_commande(@cmd1, 1, 10);
CALL sp_ajouter_ligne_commande(@cmd1, 5, 50);
CALL sp_ajouter_ligne_commande(@cmd1, 18, 40);
CALL sp_ajouter_ligne_commande(@cmd1, 8, 6);
CALL sp_approuver_commande(@cmd1);  -- montant > 2 000 000 FCFA : approbation du DG (H6)
UPDATE commande_fournisseur SET statut = 'ENVOYEE' WHERE id_commande = @cmd1;

CALL sp_enregistrer_paiement(@f4, 186480.0, 'CHEQUE', 'CHE-0041', 7, '2026-09-16 18:55:00');

CALL sp_enregistrer_paiement(@f3, 298580.0, 'MOBILE_MONEY', 'MOB-0031', 7, '2026-09-18 18:55:00');

CALL sp_enregistrer_paiement(@f2, 15688.0, 'MOBILE_MONEY', 'MOB-0021', 7, '2026-09-19 14:55:00');

-- Réception de la commande n° 1 par le magasinier
CALL sp_receptionner(@cmd1, 1, 10, 6, '2026-09-20 10:00:00');
CALL sp_receptionner(@cmd1, 5, 50, 6, '2026-09-20 10:00:00');
CALL sp_receptionner(@cmd1, 18, 40, 6, '2026-09-20 10:00:00');
CALL sp_receptionner(@cmd1, 8, 6, 6, '2026-09-20 10:00:00');

CALL sp_enregistrer_paiement(@f7, 57840.0, 'ESPECES', NULL, 7, '2026-09-20 15:41:00');

-- Vente 8
CALL sp_creer_vente(14, 2, '2026-09-21 16:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 7, 6, 0);
CALL sp_valider_vente(@v, @f8);

-- Vente 9
CALL sp_creer_vente(8, 3, '2026-09-24 15:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 6, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 2, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_valider_vente(@v, @f9);

CALL sp_enregistrer_paiement(@f9, 257000.0, 'MOBILE_MONEY', 'MOB-0090', 7, '2026-09-24 17:34:00');

CALL sp_enregistrer_paiement(@f6, 1039167, 'MOBILE_MONEY', 'MOB-0060', 7, '2026-09-24 19:34:00');

-- Commande fournisseur n° 2
CALL sp_creer_commande(3, 5, DATE('2026-10-01 09:00:00'), @cmd2);
CALL sp_ajouter_ligne_commande(@cmd2, 13, 15);
CALL sp_ajouter_ligne_commande(@cmd2, 14, 15);
CALL sp_ajouter_ligne_commande(@cmd2, 22, 100);
UPDATE commande_fournisseur SET statut = 'ENVOYEE' WHERE id_commande = @cmd2;

-- Vente 10
CALL sp_creer_vente(2, 2, '2026-10-04 14:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 22, 14, 0);
CALL sp_valider_vente(@v, @f10);

CALL sp_enregistrer_paiement(@f10, 31400.0, 'VIREMENT', 'VIR-0100', 7, '2026-10-04 17:12:00');

-- Vente 11
CALL sp_creer_vente(7, 2, '2026-10-07 08:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 15, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 24, 2, 0);
CALL sp_valider_vente(@v, @f11);

CALL sp_enregistrer_paiement(@f11, 177000.0, 'MOBILE_MONEY', 'MOB-0110', 7, '2026-10-07 10:05:00');

-- Vente 12
CALL sp_creer_vente(5, 2, '2026-10-07 12:20:00', @v);
CALL sp_ajouter_ligne_vente(@v, 19, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 9, 2, 0);
CALL sp_valider_vente(@v, @f12);

CALL sp_enregistrer_paiement(@f12, 158120, 'CHEQUE', 'CHE-0120', 7, '2026-10-07 14:20:00');

-- Vente 13
CALL sp_creer_vente(1, 3, '2026-10-09 10:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 5, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 12, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 13, 4, 0);
CALL sp_valider_vente(@v, @f13);

-- Vente annulée le jour même (erreur de saisie)
CALL sp_creer_vente(8, 3, '2026-10-09 11:30:00', @va);
CALL sp_ajouter_ligne_vente(@va, 6, 1, 0);
CALL sp_valider_vente(@va, @fa);
CALL sp_annuler_vente(@va, 3);

-- Vente 14
CALL sp_creer_vente(11, 4, '2026-10-09 17:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 6, 2, 0);
CALL sp_valider_vente(@v, @f14);

-- Vente 15
CALL sp_creer_vente(5, 3, '2026-10-10 13:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 5);
CALL sp_ajouter_ligne_vente(@v, 2, 2, 5);
CALL sp_ajouter_ligne_vente(@v, 12, 1, 5);
CALL sp_valider_vente(@v, @f15);

-- Vente 16
CALL sp_creer_vente(1, 2, '2026-10-10 16:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 7, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 5, 5, 0);
CALL sp_valider_vente(@v, @f16);

CALL sp_enregistrer_paiement(@f10, 31376.0, 'ESPECES', NULL, 7, '2026-10-10 17:12:00');

CALL sp_enregistrer_paiement(@f16, 86140, 'VIREMENT', 'VIR-0160', 7, '2026-10-10 17:34:00');

CALL sp_enregistrer_paiement(@f13, 107300.0, 'ESPECES', NULL, 7, '2026-10-13 10:55:00');

-- Vente 17
CALL sp_creer_vente(13, 3, '2026-10-13 12:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 1, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 14, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 6, 2, 0);
CALL sp_valider_vente(@v, @f17);

CALL sp_enregistrer_paiement(@f15, 1730824, 'ESPECES', NULL, 7, '2026-10-13 13:12:00');

CALL sp_enregistrer_paiement(@f17, 258700.0, 'CHEQUE', 'CHE-0170', 7, '2026-10-13 14:55:00');

CALL sp_enregistrer_paiement(@f14, 21200.0, 'CARTE', 'CAR-0140', 7, '2026-10-13 18:34:00');

-- Réception de la commande n° 2 par le magasinier
CALL sp_receptionner(@cmd2, 13, 15, 6, '2026-10-14 11:00:00');
CALL sp_receptionner(@cmd2, 14, 15, 6, '2026-10-14 11:00:00');
CALL sp_receptionner(@cmd2, 22, 100, 6, '2026-10-14 11:00:00');

-- Vente 18
CALL sp_creer_vente(5, 2, '2026-10-14 15:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 16, 1, 0);
CALL sp_valider_vente(@v, @f18);

-- Vente 19
CALL sp_creer_vente(3, 2, '2026-10-14 16:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 8, 2, 5);
CALL sp_ajouter_ligne_vente(@v, 1, 4, 5);
CALL sp_ajouter_ligne_vente(@v, 23, 1, 5);
CALL sp_valider_vente(@v, @f19);

CALL sp_enregistrer_paiement(@f18, 68440, 'ESPECES', NULL, 7, '2026-10-14 17:34:00');

CALL sp_enregistrer_paiement(@f19, 723500.0, 'MOBILE_MONEY', 'MOB-0190', 7, '2026-10-14 18:34:00');

-- Vente 20
CALL sp_creer_vente(3, 3, '2026-10-16 08:20:00', @v);
CALL sp_ajouter_ligne_vente(@v, 1, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 16, 1, 0);
CALL sp_valider_vente(@v, @f20);

CALL sp_enregistrer_paiement(@f20, 256300.0, 'CHEQUE', 'CHE-0200', 7, '2026-10-16 10:20:00');

-- Vente 21
CALL sp_creer_vente(4, 2, '2026-10-16 14:41:00', @v);
CALL sp_ajouter_ligne_vente(@v, 19, 2, 5);
CALL sp_ajouter_ligne_vente(@v, 3, 3, 5);
CALL sp_valider_vente(@v, @f21);

CALL sp_enregistrer_paiement(@f21, 739900.0, 'VIREMENT', 'VIR-0210', 7, '2026-10-16 14:41:00');

-- Vente 22
CALL sp_creer_vente(9, 2, '2026-10-17 13:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 19, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 4, 1, 0);
CALL sp_valider_vente(@v, @f22);

-- Vente 23
CALL sp_creer_vente(3, 2, '2026-10-18 09:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 3, 2, 5);
CALL sp_ajouter_ligne_vente(@v, 23, 3, 5);
CALL sp_ajouter_ligne_vente(@v, 1, 3, 5);
CALL sp_valider_vente(@v, @f23);

-- Vente 24
CALL sp_creer_vente(7, 2, '2026-10-18 15:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 16, 1, 0);
CALL sp_valider_vente(@v, @f24);

-- Vente 25
CALL sp_creer_vente(10, 2, '2026-10-18 16:20:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_valider_vente(@v, @f25);

CALL sp_enregistrer_paiement(@f14, 21280.0, 'CHEQUE', 'CHE-0141', 7, '2026-10-18 18:34:00');

-- Vente 26
CALL sp_creer_vente(6, 3, '2026-10-19 14:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 5, 3, 0);
CALL sp_valider_vente(@v, @f26);

CALL sp_enregistrer_paiement(@f26, 8800.0, 'MOBILE_MONEY', 'MOB-0260', 7, '2026-10-19 17:55:00');

-- Commande fournisseur n° 3
CALL sp_creer_commande(2, 5, DATE('2026-10-20 09:00:00'), @cmd3);
CALL sp_ajouter_ligne_commande(@cmd3, 2, 5);
CALL sp_ajouter_ligne_commande(@cmd3, 3, 6);
CALL sp_ajouter_ligne_commande(@cmd3, 4, 6);
CALL sp_approuver_commande(@cmd3);  -- montant > 2 000 000 FCFA : approbation du DG (H6)
UPDATE commande_fournisseur SET statut = 'ENVOYEE' WHERE id_commande = @cmd3;

-- Vente 27
CALL sp_creer_vente(10, 3, '2026-10-21 15:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 1, 1, 0);
CALL sp_valider_vente(@v, @f27);

CALL sp_enregistrer_paiement(@f25, 8800.0, 'CHEQUE', 'CHE-0250', 7, '2026-10-21 18:20:00');

-- Vente 28
CALL sp_creer_vente(14, 2, '2026-10-22 12:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 1, 3, 0);
CALL sp_ajouter_ligne_vente(@v, 23, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 7, 5, 0);
CALL sp_valider_vente(@v, @f28);

-- Vente 29
CALL sp_creer_vente(1, 2, '2026-10-23 13:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 13, 4, 5);
CALL sp_ajouter_ligne_vente(@v, 7, 4, 5);
CALL sp_ajouter_ligne_vente(@v, 11, 1, 5);
CALL sp_ajouter_ligne_vente(@v, 1, 2, 5);
CALL sp_valider_vente(@v, @f29);

CALL sp_enregistrer_paiement(@f29, 703400.0, 'CHEQUE', 'CHE-0290', 7, '2026-10-23 16:05:00');

CALL sp_enregistrer_paiement(@f26, 8900.0, 'CHEQUE', 'CHE-0261', 7, '2026-10-23 20:55:00');

-- Vente 30
CALL sp_creer_vente(9, 4, '2026-10-24 11:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 12, 1, 0);
CALL sp_valider_vente(@v, @f30);

CALL sp_enregistrer_paiement(@f30, 96800.0, 'MOBILE_MONEY', 'MOB-0300', 7, '2026-10-24 12:55:00');

-- Vente 31
CALL sp_creer_vente(3, 2, '2026-10-25 14:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 2, 1, 5);
CALL sp_ajouter_ligne_vente(@v, 8, 3, 5);
CALL sp_valider_vente(@v, @f31);

-- Vente 32
CALL sp_creer_vente(15, 3, '2026-10-27 15:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 18, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 14, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_valider_vente(@v, @f32);

CALL sp_enregistrer_paiement(@f24, 34200.0, 'VIREMENT', 'VIR-0240', 7, '2026-10-28 17:12:00');

CALL sp_enregistrer_paiement(@f23, 1421100.0, 'VIREMENT', 'VIR-0230', 7, '2026-10-29 11:34:00');

CALL sp_enregistrer_paiement(@f32, 50150, 'CHEQUE', 'CHE-0320', 7, '2026-10-30 17:05:00');

CALL sp_enregistrer_paiement(@f25, 8900.0, 'CARTE', 'CAR-0251', 7, '2026-10-30 21:20:00');

-- Vente 33
CALL sp_creer_vente(2, 3, '2026-11-01 09:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 9, 3, 0);
CALL sp_ajouter_ligne_vente(@v, 7, 5, 0);
CALL sp_valider_vente(@v, @f33);

CALL sp_enregistrer_paiement(@f33, 39300.0, 'CARTE', 'CAR-0330', 7, '2026-11-01 10:05:00');

-- Réception de la commande n° 3 par le magasinier
CALL sp_receptionner(@cmd3, 2, 5, 6, '2026-11-02 15:00:00');
CALL sp_receptionner(@cmd3, 3, 3, 6, '2026-11-02 15:00:00');

CALL sp_enregistrer_paiement(@f29, 703455.0, 'MOBILE_MONEY', 'MOB-0291', 7, '2026-11-02 17:05:00');

CALL sp_enregistrer_paiement(@f24, 34240.0, 'MOBILE_MONEY', 'MOB-0241', 7, '2026-11-03 19:12:00');

CALL sp_enregistrer_paiement(@f28, 1801860, 'MOBILE_MONEY', 'MOB-0280', 7, '2026-11-04 15:34:00');

-- Vente 34
CALL sp_creer_vente(1, 2, '2026-11-04 15:41:00', @v);
CALL sp_ajouter_ligne_vente(@v, 13, 3, 0);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 15, 2, 0);
CALL sp_valider_vente(@v, @f34);

CALL sp_enregistrer_paiement(@f34, 267860, 'CHEQUE', 'CHE-0340', 7, '2026-11-04 18:41:00');

-- Vente 35
CALL sp_creer_vente(4, 4, '2026-11-05 16:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 21, 4, 0);
CALL sp_ajouter_ligne_vente(@v, 16, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 12, 2, 0);
CALL sp_valider_vente(@v, @f35);

CALL sp_enregistrer_paiement(@f30, 96720.0, 'CARTE', 'CAR-0301', 7, '2026-11-06 12:55:00');

-- Vente 36
CALL sp_creer_vente(8, 2, '2026-11-08 17:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 19, 1, 0);
CALL sp_valider_vente(@v, @f36);

-- Vente 37
CALL sp_creer_vente(8, 3, '2026-11-10 11:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 18, 3, 0);
CALL sp_valider_vente(@v, @f37);

CALL sp_enregistrer_paiement(@f36, 70800, 'CARTE', 'CAR-0360', 7, '2026-11-10 20:12:00');

CALL sp_enregistrer_paiement(@f37, 12200.0, 'VIREMENT', 'VIR-0370', 7, '2026-11-13 11:05:00');

-- Vente 38
CALL sp_creer_vente(14, 4, '2026-11-13 16:20:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_valider_vente(@v, @f38);

-- Vente 39
CALL sp_creer_vente(12, 4, '2026-11-13 17:05:00', @v);
CALL sp_ajouter_ligne_vente(@v, 2, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 18, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 1, 1, 0);
CALL sp_valider_vente(@v, @f39);

-- Vente 40
CALL sp_creer_vente(7, 3, '2026-11-14 13:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 8, 1, 0);
CALL sp_valider_vente(@v, @f40);

-- Vente 41
CALL sp_creer_vente(10, 3, '2026-11-17 08:20:00', @v);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 18, 1, 0);
CALL sp_valider_vente(@v, @f41);

CALL sp_enregistrer_paiement(@f41, 10100.0, 'CHEQUE', 'CHE-0410', 7, '2026-11-17 09:20:00');

CALL sp_enregistrer_paiement(@f40, 35000.0, 'MOBILE_MONEY', 'MOB-0400', 7, '2026-11-17 14:12:00');

-- Vente 42
CALL sp_creer_vente(12, 2, '2026-11-19 15:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 5, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 6, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 18, 2, 0);
CALL sp_valider_vente(@v, @f42);

-- Vente 43
CALL sp_creer_vente(12, 2, '2026-11-19 17:41:00', @v);
CALL sp_ajouter_ligne_vente(@v, 5, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 1, 1, 0);
CALL sp_valider_vente(@v, @f43);

-- Vente 44
CALL sp_creer_vente(4, 3, '2026-11-20 10:41:00', @v);
CALL sp_ajouter_ligne_vente(@v, 9, 1, 5);
CALL sp_ajouter_ligne_vente(@v, 1, 3, 5);
CALL sp_valider_vente(@v, @f44);

-- Vente 45
CALL sp_creer_vente(2, 2, '2026-11-21 11:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 1, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 5, 4, 0);
CALL sp_valider_vente(@v, @f45);

-- Vente 46
CALL sp_creer_vente(14, 4, '2026-11-21 17:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 12, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 10, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 7, 2, 0);
CALL sp_valider_vente(@v, @f46);

-- Vente 47
CALL sp_creer_vente(13, 3, '2026-11-23 17:55:00', @v);
CALL sp_ajouter_ligne_vente(@v, 4, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 2, 1, 0);
CALL sp_valider_vente(@v, @f47);

CALL sp_enregistrer_paiement(@f47, 495000.0, 'ESPECES', NULL, 7, '2026-11-23 20:55:00');

-- Vente 48
CALL sp_creer_vente(10, 4, '2026-11-24 16:20:00', @v);
CALL sp_ajouter_ligne_vente(@v, 4, 1, 0);
CALL sp_ajouter_ligne_vente(@v, 14, 1, 0);
CALL sp_valider_vente(@v, @f48);

-- Commande fournisseur n° 4
CALL sp_creer_commande(5, 5, DATE('2026-11-25 09:00:00'), @cmd4);
CALL sp_ajouter_ligne_commande(@cmd4, 20, 6);
CALL sp_ajouter_ligne_commande(@cmd4, 21, 20);
UPDATE commande_fournisseur SET statut = 'ENVOYEE' WHERE id_commande = @cmd4;

CALL sp_enregistrer_paiement(@f38, 17700, 'MOBILE_MONEY', 'MOB-0380', 7, '2026-11-25 18:20:00');

-- Commande fournisseur n° 5
CALL sp_creer_commande(1, 5, DATE('2026-11-26 09:00:00'), @cmd5);
CALL sp_ajouter_ligne_commande(@cmd5, 1, 10);
CALL sp_ajouter_ligne_commande(@cmd5, 19, 8);
CALL sp_ajouter_ligne_commande(@cmd5, 16, 3);
CALL sp_approuver_commande(@cmd5);  -- montant > 2 000 000 FCFA : approbation du DG (H6)
UPDATE commande_fournisseur SET statut = 'ENVOYEE' WHERE id_commande = @cmd5;

-- Vente 49
CALL sp_creer_vente(6, 4, '2026-11-27 09:34:00', @v);
CALL sp_ajouter_ligne_vente(@v, 2, 1, 5);
CALL sp_ajouter_ligne_vente(@v, 20, 2, 5);
CALL sp_ajouter_ligne_vente(@v, 8, 2, 5);
CALL sp_ajouter_ligne_vente(@v, 9, 2, 5);
CALL sp_valider_vente(@v, @f49);

CALL sp_enregistrer_paiement(@f49, 497700.0, 'VIREMENT', 'VIR-0490', 7, '2026-11-27 11:34:00');

CALL sp_enregistrer_paiement(@f39, 420600.0, 'VIREMENT', 'VIR-0390', 7, '2026-11-27 17:05:00');

CALL sp_enregistrer_paiement(@f46, 214760, 'ESPECES', NULL, 7, '2026-11-27 18:12:00');

-- Commande n° 6 : brouillon
CALL sp_creer_commande(6, 5, '2026-11-28', @cmd6);
CALL sp_ajouter_ligne_commande(@cmd6, 24, 4);
CALL sp_ajouter_ligne_commande(@cmd6, 25, 2);

-- Vente 50
CALL sp_creer_vente(2, 3, '2026-11-29 10:12:00', @v);
CALL sp_ajouter_ligne_vente(@v, 11, 2, 0);
CALL sp_ajouter_ligne_vente(@v, 19, 3, 0);
CALL sp_valider_vente(@v, @f50);

CALL sp_enregistrer_paiement(@f44, 662300.0, 'ESPECES', NULL, 7, '2026-11-29 13:41:00');

-- Réception de la commande n° 5 par le magasinier
CALL sp_receptionner(@cmd5, 1, 10, 6, '2026-12-01 10:00:00');
CALL sp_receptionner(@cmd5, 19, 8, 6, '2026-12-01 10:00:00');
CALL sp_receptionner(@cmd5, 16, 3, 6, '2026-12-01 10:00:00');

CALL sp_enregistrer_paiement(@f43, 584100, 'MOBILE_MONEY', 'MOB-0430', 7, '2026-12-01 18:41:00');

CALL sp_enregistrer_paiement(@f47, 495020.0, 'CARTE', 'CAR-0471', 7, '2026-12-02 21:55:00');
