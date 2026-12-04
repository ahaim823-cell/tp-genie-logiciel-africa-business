# TP Génie Logiciel — Dispositif de gestion intégré d'AFRICA BUSINESS SARL

**Auteur :** Aimé Césaire Charlemagne AHOTONHOU — GMM 2ᵉ année, ENSGMM (UNSTIM)
**Enseignant :** Dr CAPO CHICHI Gilbert Médard Coffi — Année académique 2026-2027

## Contenu du dépôt

| Élément | Emplacement |
|---|---|
| Rapport complet (PDF) | [`TP_Genie_Logiciel_AFRICA_BUSINESS_SARL.pdf`](TP_Genie_Logiciel_AFRICA_BUSINESS_SARL.pdf) |
| Diagrammes (SVG, identiques aux figures du rapport) | [`diagrammes/`](diagrammes) — contexte, cas d'utilisation, classes, séquence, 3 activités, composants, déploiement, MCD, MPD |
| Diagrammes UML dans Lucidchart | liens sous chaque figure du rapport ; codes Mermaid dans [`lucid/mermaid/`](lucid/mermaid) |
| Scripts SQL (MySQL 8.0) | [`sql/`](sql) — à exécuter dans l'ordre 01 → 08 |
| Résultats réels d'exécution | [`resultats/`](resultats) — 10 requêtes, 4 états, contrôles, tests de sécurité, restauration |
| Sauvegarde de la base | [`sauvegarde/`](sauvegarde) — sauvegarde complète du 4 décembre 2026 |

## Ce que contient le travail

1. **Analyse des besoins (Livrable 1)** : problèmes et conséquences, acteurs, informations, opérations, rapports, règles de gestion, diagramme de contexte.
2. **Modélisation UML** : cas d'utilisation, classes, séquence, 3 diagrammes d'activité.
3. **Architecture (Livrable 2)** : diagramme de composants, diagramme de déploiement, équipements et budget.
4. **Base de données** : MCD, MLD (3FN), MPD ; 17 tables, 11 procédures, 8 déclencheurs, 6 vues ; CRUD et 10 requêtes de gestion.
5. **Administration** : rôles et comptes, privilèges, sécurisation, sauvegarde et restauration vérifiée.

Résultats vérifiés : 10/10 contrôles de cohérence, 24/24 tests de sécurité (dont l'approbation des commandes de plus de 2 000 000 FCFA, réservée au Directeur général), 17/17 tables identiques après restauration.

## Reproduire la base

```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_logique_metier.sql
mysql -u root -p < sql/03_donnees_reference.sql
mysql -u root -p < sql/04_operations.sql
mysql -u root -p < sql/05_scenario_sequence.sql
mysql -u root -p < sql/06_requetes_gestion.sql
mysql -u root -p < sql/07_administration.sql
mysql -u root -p < sql/08_crud_demonstration.sql
```

> Données fictives. Les mots de passe des comptes figurant dans `sql/07_administration.sql` sont des valeurs de démonstration, à changer au déploiement.
