# Tracer les diagrammes UML dans Lucidchart (code Mermaid)

Chaque fichier `.mmd` du dossier `mermaid/` est le code d'une figure du PDF. Il contient les mêmes
éléments, relations, textes, gardes et multiplicités que la figure. Lucid place lui-même les
formes : la disposition peut donc différer légèrement de celle du PDF, mais le contenu est identique.

| Fichier | Figure du PDF | Nom du document Lucid | Clé dans `liens.json` |
|---|---|---|---|
| `1_cas_utilisation.mmd` | Figure 2, cas d'utilisation | `TP GL AFRICA BUSINESS — 1. Cas d'utilisation` | `cas_utilisation` |
| `2_classes.mmd` | Figure 3, classes | `TP GL AFRICA BUSINESS — 2. Classes` | `classes` |
| `3_sequence.mmd` | Figure 4, séquence | `TP GL AFRICA BUSINESS — 3. Séquence` | `sequence` |
| `4a_activite_approvisionnement.mmd` | Figure 5, activité | `TP GL AFRICA BUSINESS — 4a. Activité approvisionnement` | `activite_approvisionnement` |
| `4b_activite_paiement.mmd` | Figure 6, activité | `TP GL AFRICA BUSINESS — 4b. Activité paiement` | `activite_paiement` |
| `4c_activite_commande.mmd` | Figure 7, activité | `TP GL AFRICA BUSINESS — 4c. Activité commande` | `activite_commande` |
| `5_composants.mmd` | Figure 8, composants | `TP GL AFRICA BUSINESS — 5. Composants` | `composants` |

## Méthode (la même pour les 7)

1. Dans Lucidchart, ouvrir un document vierge et le renommer comme dans le tableau.
2. Menu **Insérer → Diagramme à partir de code** (anglais : *Insert → Diagram as code*), puis choisir **Mermaid**.
3. Effacer l'exemple, coller tout le contenu du fichier `.mmd`, puis cliquer sur **Insérer**.
4. **Partager → Copier le lien** et envoyer le lien.

## Après

Les liens vont dans `liens.json` sous la clé du tableau. `python build.py` les affiche sous chaque
figure. Un lien absent n'est pas affiché, et la construction le signale.
