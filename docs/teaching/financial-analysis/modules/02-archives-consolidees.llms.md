# 1 Introduction

Durée : **100 min** (dont 25 min de théorie) \| Équipes : **3–5 étudiants** \| XP : **+150**

## 1.1 Objectifs et mission

- Comprendre les différences entre comptes individuels et comptes consolidés.
- Réaliser les retraitements de consolidation de base : élimination de la participation, élimination des opérations intragroupe (ventes et stock, créances/dettes), calcul des intérêts minoritaires.
- Construire un bilan et un compte de résultat consolidés simples.

**Mission.** StratFin Corp envisage d’intégrer ses filiales **PHOENIX SA** (80% détenue) et **ORION SARL** (60% détenue). Vous recevez les comptes individuels (au 31/12/N) de la maison mère **STRATFIN HOLDING** et des deux filiales. Votre mission : **produire le tableau de consolidation** (bilans et CR consolidés) en appliquant les éliminations intragroupe et en calculant les intérêts minoritaires.

## 1.2 Prérequis et lectures préalables

- Maîtriser la lecture des états financiers individuels (Quête 1).
- Connaître les notions de filiale, pourcentage de détention et d’intégration, et le principe des éliminations intragroupe.
- Lecture préalable : [`banque-france.qmd`](../../../teaching/financial-analysis/modules/banque-france.llms.md), étape 2 de la méthode Banque de France (retraitement des comptes avant analyse).
- Données du fil rouge : [comptes consolidés du Groupe AUBÉPINE](../../../teaching/financial-analysis/donnees/index.llms.md) (données fictives, normes françaises).

## 1.3 Déroulé de la séance et répartition du temps

| Phase | Durée |
|:---|---:|
| Théorie en direct (cf. plan ci-dessous) | 25 min |
| Exemple guidé (prêt intragroupe + participation) | 10 min |
| Atelier d’équipe : éliminations, minoritaires, états consolidés | 40 min |
| Rédaction de la note et de la synthèse PDF | 5 min |
| Restitutions orales (4 min par équipe, 5 équipes max.) | 20 min |
| **Total** | **100 min** |

### 1.3.1 Plan de la théorie en direct (25 min)

| Minutes | Contenu |
|:---|:---|
| 0–5 | Comptes individuels vs consolidés ; périmètre et intégration globale |
| 5–13 | Élimination de la participation, écart d’acquisition |
| 13–20 | Opérations intragroupe : ventes/stock, créances/dettes |
| 20–25 | Intérêts minoritaires et lecture du bilan consolidé |

> **NOTE:**
>
> - **Intégration globale** : on additionne ligne à ligne 100% des comptes de la filiale, puis on isole la part des tiers.
> - **Intérêts minoritaires** : part des capitaux propres (et du résultat) de la filiale qui appartient aux actionnaires extérieurs au groupe.
> - **Écart d’acquisition** : différence entre le prix payé pour les titres et la quote-part du groupe dans les capitaux propres de la filiale.
> - **Élimination intragroupe** : suppression des opérations entre sociétés du groupe, pour ne présenter que les opérations avec les tiers.

> **TIP:**
>
> \\\text{Écart d'acquisition} = \text{Prix des titres} - \\\\\text{détention} \times \text{Capitaux propres de la filiale}\\
>
> \\\text{Intérêts minoritaires} = (1 - \\\\\text{détention}) \times \text{Capitaux propres de la filiale}\\
>
> La première formule mesure ce que le groupe a payé *en plus* de la valeur comptable de sa part : c’est l’actif incorporel qui remplace les titres. La seconde isole la part des tiers dans la filiale : sans elle, le groupe afficherait 100% des capitaux propres alors qu’il n’en possède qu’une fraction.

## 1.4 Exemple guidé : un mini-groupe (10 min)

HOLD détient 80% de FILIA (capital 100, acquis à sa valeur comptable) et lui a prêté **50**. Montants en k€.

| HOLD — Actif        |         | HOLD — Passif |         |
|:--------------------|--------:|:--------------|--------:|
| Immobilisations     |     200 | Capital       |     300 |
| Participation FILIA |      80 | Dettes        |     100 |
| Prêt à FILIA        |      50 |               |         |
| Disponibilités      |      70 |               |         |
| **Total**           | **400** | **Total**     | **400** |

| FILIA — Actif   |         | FILIA — Passif    |         |
|:----------------|--------:|:------------------|--------:|
| Immobilisations |     120 | Capital           |     100 |
| Disponibilités  |      80 | Dette envers HOLD |      50 |
|                 |         | Autres dettes     |      50 |
| **Total**       | **200** | **Total**         | **200** |

**Étape 1 — Agrégation.** On additionne : actif \\= 320 + 80 + 50 + 150 = 600\\ ; passif \\= 400 + 150 + 50 = 600\\.

**Étape 2 — Élimination de la participation.** Les titres (80) sont éliminés contre 80% du capital de FILIA ; les 20% restants (20) deviennent des intérêts minoritaires. L’écart d’acquisition est nul (\\80 - 80\\ \times 100 = 0\\).

**Étape 3 — Élimination du prêt.** La créance de HOLD (50) et la dette de FILIA (50) s’annulent : le groupe ne se doit rien à lui-même.

**Bilan consolidé** : Immobilisations 320 + Disponibilités 150 \\=\\ **470** ; Capital 300 + Intérêts minoritaires 20 + Dettes 150 \\=\\ **470**. Le bilan reste équilibré.

## 1.5 Dérivation : pourquoi les éliminations préservent l’équilibre

> **CAUTION:**
>
> Une écriture d’élimination débite et crédite le **même montant**. Le bilan agrégé vérifie \\A = D + K\\ (actif = dettes + capitaux propres). Montrons que chaque écriture conserve cette égalité.
>
> **Cas du prêt intragroupe de 50.**
>
> 1.  Chez HOLD, le prêt s’écrit : débit *Créance* 50, crédit *Disponibilités*
>     50. Chez FILIA : débit *Disponibilités* 50, crédit *Dette* 50.
> 2.  Après agrégation, les disponibilités se compensent ; il reste *Créance* \\+50\\ à l’actif et *Dette* \\+50\\ au passif : \\A\\ et \\D\\ augmentent de 50, l’égalité tient.
> 3.  Écriture d’élimination : débit *Dette* 50, crédit *Créance* 50. Le passif baisse de 50 et l’actif baisse de 50 : \\(A - 50) = (D - 50) + K\\. L’égalité tient toujours.
>
> **Cas de la marge sur stock** (vente de 100 de HOLD à FILIA, coût 80, dont la moitié reste en stock : marge latente de 10).
>
> 1.  Le stock figure chez FILIA à 100 alors qu’il vaut 80 pour le groupe : la marge de 10 est un profit non réalisé.
> 2.  Élimination : débit *Résultat (réserves)* 10, crédit *Stock* 10.
> 3.  L’actif baisse de 10 et les capitaux propres baissent de 10 : \\(A - 10) = D + (K - 10)\\. L’égalité tient.
>
> **Généralisation.** Si \\\sum \text{débits} = \sum \text{crédits}\\, la variation d’un côté du bilan est compensée de l’autre. Le total de l’écriture est nul, donc \\A - D - K\\ reste égal à 0. C’est pourquoi un bilan consolidé qui ne s’équilibre pas révèle toujours une écriture oubliée ou unilatérale (par exemple une dette non comptabilisée par l’une des sociétés).

## 1.6 Atelier d’équipe (40 min)

### 1.6.1 Données (comptes individuels simplifiés) — montants en k€

#### STRATFIN HOLDING (maison mère)

**Bilan au 31/12/N**

|                          Poste |   Montant |
|-------------------------------:|----------:|
|         Immobilisations nettes |     2 000 |
| Participations — PHOENIX (80%) |     1 200 |
|   Participations — ORION (60%) |       600 |
|                         Stocks |       300 |
|               Créances clients |       450 |
|                 Disponibilités |       150 |
|                **Total Actif** | **4 700** |

|                Poste |   Montant |
|---------------------:|----------:|
|       Capital social |     1 000 |
| Réserves et résultat |     1 200 |
|             Emprunts |     1 500 |
|  Dettes fournisseurs |       500 |
|     **Total Passif** | **4 200** |

Le total réel du passif devrait être égal à 4 700 : il y a une ligne « Résultat de l’exercice » à reclasser. Considérez que la marge est capitalisée dans les réserves pour la consolidation (soit des réserves et résultat de **1 700**).

#### PHOENIX SA (filiale A — 80% détenue)

**Bilan au 31/12/N**

|                  Poste |   Montant |
|-----------------------:|----------:|
| Immobilisations nettes |       900 |
|                 Stocks |       200 |
|       Créances clients |       300 |
|         Disponibilités |       100 |
|        **Total Actif** | **1 500** |

|               Poste |   Montant |
|--------------------:|----------:|
|      Capital social |       500 |
|            Réserves |       200 |
|        Résultat net |       100 |
|            Emprunts |       400 |
| Dettes fournisseurs |       300 |
|    **Total Passif** | **1 500** |

**Compte de résultat (Exercice N)**

|                       Poste | Montant |
|----------------------------:|--------:|
|          Chiffre d’affaires |   1 200 |
|             Coût des ventes |    -800 |
| **Résultat d’exploitation** |     400 |
|         Charges financières |     -50 |
|            **Résultat net** |     350 |

#### ORION SARL (filiale B — 60% détenue)

**Bilan au 31/12/N**

|                  Poste | Montant |
|-----------------------:|--------:|
| Immobilisations nettes |     400 |
|                 Stocks |     150 |
|       Créances clients |     180 |
|         Disponibilités |      70 |
|        **Total Actif** | **800** |

|               Poste | Montant |
|--------------------:|--------:|
|      Capital social |     300 |
|            Réserves |     100 |
|        Résultat net |      50 |
|            Emprunts |     200 |
| Dettes fournisseurs |     150 |
|    **Total Passif** | **800** |

**Compte de résultat (Exercice N)**

|                       Poste | Montant |
|----------------------------:|--------:|
|          Chiffre d’affaires |     600 |
|             Coût des ventes |    -420 |
| **Résultat d’exploitation** |     180 |
|         Charges financières |     -20 |
|            **Résultat net** |     160 |

### 1.6.2 Informations intragroupe à éliminer

- **Ventes intragroupe** : STRATFIN a vendu pour **100 k€** de biens à PHOENIX (inclus dans le CA de PHOENIX). À la clôture, PHOENIX a un stock lié à cette opération de **30 k€**.
- **Créances/dettes intragroupe** : STRATFIN a une créance sur ORION de **50 k€** (classée dans créances clients) ; ORION n’a pas comptabilisé la dette correspondante, anomalie à détecter.
- **Dividendes** : voir la section « Extension (hors séance) ».

### 1.6.3 Conventions et hypothèses de travail

- Les titres ont été acquis à la valeur comptable des capitaux propres actuels (pas de réserves postérieures à l’acquisition).
- Les capitaux propres des filiales sont ceux du bilan (capital + réserves
  - résultat net du bilan). La part des minoritaires dans le résultat de l’exercice se calcule sur le résultat net du compte de résultat.
- Marge de STRATFIN sur la vente intragroupe : **20 % du prix de vente**.
- Contrepartie de la dette ORION oubliée : trésorerie reçue et non enregistrée (disponibilités d’ORION \\+50\\).

**Exercise 1 (Participations, écarts d’acquisition et minoritaires)** Pour PHOENIX et ORION, calculez l’écart d’acquisition et les intérêts minoritaires au bilan, puis la part des minoritaires dans le résultat de l’exercice.

Solution

|  | PHOENIX (80%) | ORION (60%) |
|:---|---:|---:|
| Capitaux propres | \\500+200+100 = 800\\ | \\300+100+50 = 450\\ |
| Quote-part du groupe | \\640\\ | \\270\\ |
| Prix des titres | 1 200 | 600 |
| **Écart d’acquisition** | \\1\\200-640 = 560\\ | \\600-270 = 330\\ |
| **Minoritaires (bilan)** | \\20\\ \times 800 = 160\\ | \\40\\ \times 450 = 180\\ |
| **Minoritaires (résultat)** | \\20\\ \times 350 = 70\\ | \\40\\ \times 160 = 64\\ |

Total : écart d’acquisition **890**, minoritaires au bilan **340**, part des minoritaires dans le résultat **134**.

**Exercise 2 (Éliminations des opérations intragroupe)** Passez les écritures d’élimination pour la vente intragroupe (CA, coût des ventes, marge dans le stock) et pour la créance/dette STRATFIN–ORION, en corrigeant l’anomalie d’ORION.

Solution

1.  **Vente intragroupe** : débit *Chiffre d’affaires* 100, crédit *Coût des ventes* 100 (le groupe n’a rien vendu à un tiers).
2.  **Marge latente en stock** : \\30 \times 20\\ = 6\\. Débit *Réserves consolidées* 6, crédit *Stock* 6 (vente de STRATFIN vers sa filiale : la marge est entièrement imputée au groupe, les minoritaires ne sont pas touchés).
3.  **Correction ORION** : débit *Disponibilités* 50, crédit *Dettes fournisseurs* 50 (sinon l’élimination serait unilatérale).
4.  **Élimination créance/dette** : débit *Dettes fournisseurs* 50, crédit *Créances clients* 50.

Chaque écriture est équilibrée (cf. dérivation).

**Exercise 3 (Bilan et compte de résultat consolidés)** Construisez le bilan consolidé au 31/12/N et le compte de résultat consolidé (CA, coût des ventes, résultat d’exploitation, résultat net, part du groupe). Le compte de résultat propre de STRATFIN n’est pas fourni : consolidez les deux filiales.

Solution

**Bilan consolidé (k€).** Les titres (1 800) sont éliminés contre les capitaux propres de filiales (910 pour la part du groupe + 890 d’écart).

| Actif | Montant | Passif | Montant |
|:---|---:|:---|---:|
| Immobilisations nettes | \\2\\000+900+400 = 3\\300\\ | Capital | 1 000 |
| Écart d’acquisition | 890 | Réserves consolidées | \\1\\700-6 = 1\\694\\ |
| Stocks | \\650-6 = 644\\ | Intérêts minoritaires | 340 |
| Créances clients | \\930-50 = 880\\ | Emprunts | \\1\\500+400+200 = 2\\100\\ |
| Disponibilités | \\320+50 = 370\\ | Dettes fournisseurs | \\950+50-50 = 950\\ |
| **Total** | **6 084** | **Total** | **6 084** |

**Compte de résultat consolidé (filiales).**

| Poste                       |                     Montant |
|:----------------------------|----------------------------:|
| Chiffre d’affaires          | \\1\\200+600-100 = 1\\700\\ |
| Coût des ventes             | \\-1\\220+100-6 = -1\\126\\ |
| **Résultat d’exploitation** |                     **574** |
| Charges financières         |                     \\-70\\ |
| **Résultat net**            |                     **504** |
| dont minoritaires           |                         134 |
| dont part du groupe         |                         370 |

Contrôle : \\400+180-6 = 574\\. L’élimination de la créance/dette réduit les créances (donc le BFR affiché) et laisse l’endettement financier inchangé.

> **WARNING:**
>
> Éliminer la créance d’un côté sans corriger la dette manquante de l’autre : le bilan consolidé ne s’équilibre plus. Vérifiez toujours que chaque élimination touche les **deux** sociétés.

## 1.7 Livrables, format et évaluation

**Travaux à rendre**

1.  **Tableau de consolidation (feuille de travail)** : élimination des participations, ventes et stock intragroupe, créance/dette (y compris correction d’ORION), calcul des intérêts minoritaires.
2.  **Bilan consolidé** au 31/12/N (actif / passif), en k€.
3.  **Compte de résultat consolidé**, en k€.
4.  **Courte note (10 lignes max)** sur les principaux points d’attention et l’impact des éliminations sur les ratios (liquidité, endettement).

**Format**

- **Fichier Excel** (ou tableur) avec la feuille de travail + bilans et CR consolidés (obligatoire).
- **Synthèse PDF** (1 page max).
- **Présentation orale** : 4 minutes par équipe (créneau de 20 min).

**Critères d’évaluation**

- Exactitude des éliminations et tableaux : **50%**
- Calcul des intérêts minoritaires : **15%**
- Cohérence du bilan et CR consolidés : **20%**
- Qualité de la synthèse et présentation : **15%**

## 1.8 XP

Quête réussie : **+150 XP**. Bonne consolidation — que les Archives dévoilent leurs secrets !

## 1.9 À couper en premier si le temps manque

1.  Réduire les restitutions orales à 3 minutes par équipe.
2.  Remplacer la note de 10 lignes par 3 points d’attention dans la synthèse.
3.  Fournir l’exemple guidé en lecture seule (économie de 5 minutes).

## 1.10 Extension (hors séance)

Élément déplacé hors du temps de séance (non central pour la consolidation de base) : l’**élimination des dividendes intragroupe**.

PHOENIX a versé **40 k€** de dividendes à STRATFIN au cours de l’exercice ; ORION a versé **20 k€**.

**Exercise 4 (Élimination des dividendes intragroupe)** Éliminez les dividendes reçus par STRATFIN (produit chez la mère, baisse des réserves chez les filiales) et calculez la part de dividendes versée aux minoritaires de chaque filiale.

Solution

Produit de dividendes de STRATFIN : \\40+20 = 60\\. Écriture : débit *Produits de participations* 60, crédit *Réserves* 60 (les dividendes sont des transferts internes, ils ne sont pas un résultat du groupe). Aux minoritaires : \\20\\ \times 40 = 8\\ pour PHOENIX et \\40\\ \times 20 = 8\\ pour ORION, soit 16 versés à l’extérieur du groupe, qui restent dans le périmètre des sorties de trésorerie consolidées.

> **IMPORTANT:**
>
> Ajouter une démo interactive (Shinylive) : l’étudiant saisit les pourcentages de détention et les opérations intragroupe, et voit le bilan consolidé et les minoritaires se recalculer.

## Citation

BibTeX citation:

``` quarto-appendix-bibtex
@online{gilles2025,
  author = {Gilles, Guillaume},
  title = {Les {Archives} {Consolidées}},
  date = {2025-12-01},
  url = {https://ggilles.dev/teaching/financial-analysis/modules/02-archives-consolidees.html},
  langid = {en},
  abstract = {Atelier collaboratif : reconstituer la consolidation à
    partir des comptes individuels de la maison mère et de deux
    filiales. Mise en pratique des éliminations intragroupe et calcul
    des intérêts minoritaires.}
}
```

For attribution, please cite this work as:

Gilles, Guillaume. 2025. “Les Archives Consolidées.” December 1. <https://ggilles.dev/teaching/financial-analysis/modules/02-archives-consolidees.html>.
