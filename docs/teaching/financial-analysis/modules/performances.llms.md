## 1 Pré-lecture

Cette page sert de pré-lecture pour les quêtes Q3 et Q4. Temps de lecture : environ 10 à 15 minutes. Budget indicatif : au plus 45 minutes de pré-lecture par soirée, toutes pages confondues.

Les exemples et exercices de cette page s’appuient sur les comptes consolidés fictifs du [Groupe AUBÉPINE](../../../teaching/financial-analysis/donnees/index.llms.md), fil rouge du cours.

## 2 Objectifs de cette étape

Évaluer la performance récurrente du groupe en ajustant les composantes du résultat : notion de résultat net récurrent (analyse statique des performances). Examiner les tendances de fond ou structurelles pour anticiper son évolution (analyse dynamique des performances).

## 3 L’indicateur clés de la performance

Conserver que les produits et les charges « récurrents ». Des éléments du résultat exceptionnel peuvent avoir un caractère de récurrence (plus-values de cession, charges de restructuration…). À l’inverse, des éléments figurant en exploitation ou dans le résultat financier peuvent être non récurrents (dotation aux provisions, dépréciation de titres…).

La dotation aux amortissements (ou la reprise) des écarts d’acquisition et tout élément à caractère exceptionnel sont systématiquement écartés. L’impôt effectif applicable au groupe est pris en compte.

> Approximation du calcul : RNR = RCAI net de la charge d’impôt (3/4 \* RCAI)

### 3.1 Examen des tendances

Examen du profil du groupe :

- Groupe à forte croissance = gestion des BFR ?
- Groupe opérant sur un marché mature = maîtrise des coûts ?
- Groupe en perte de vitesse = capacité d’adaptation ?
- Analyse au regard du point mort (couverture des charges fixes), décisions prises (restructuration en cours)…
- Examen de l’origine de la variation de l’activité (analyse de l’impact de la variation du périmètre, du taux de change et de la croissance organique)
- Comparaison avec les principaux concurrents

### 3.2 Pourquoi le RNR est indépendant du mode de financement

Le RNR est retenu quel que soit le mode de financement de l’actif (crédit-bail ou dette financière classique), car les deux produisent des effets comptables différents qui rendraient toute comparaison biaisée :

- En cas de **dette financière**, les charges d’intérêts apparaissent dans le résultat financier et viennent diminuer le RCAI.
- En cas de **crédit-bail**, le bien est comptabilisé à l’actif et la dette au passif (normes IFRS 16) ; la charge se décompose en dotation aux amortissements (résultat d’exploitation) et en charge d’intérêts (résultat financier). Sous les normes françaises, la redevance de crédit-bail est intégralement en charges d’exploitation, sans impact financier.

Le RCAI capture donc différemment la même réalité économique selon le montage retenu. Partir du RCAI (avant résultat exceptionnel) et lui appliquer le taux d’imposition effectif permet de **neutraliser ces distorsions** et de comparer des groupes ayant des structures de financement différentes.

> **TIP:**
>
> Le taux d’imposition effectif est approximé à 25 % (taux de l’impôt sur les sociétés en France), d’où le coefficient \\\frac{3}{4}\\ :
>
> \\\text{RNR} \approx \text{RCAI} \times \left(1 - 25\\\right) = \text{RCAI} \times \frac{3}{4}\\

## 4 Analyse statique des performances

L’analyse statique consiste à photographier les marges à une date donnée et à les décomposer pour identifier les leviers de création de valeur.

### 4.1 Principaux taux de marge

| Indicateur | Formule | Ce qu’il mesure |
|----|----|----|
| Taux de marge brute | \\\frac{\text{Marge brute}}{\text{CA}}\\ | Efficacité de la production / politique d’achat |
| Taux d’EBE (EBITDA) | \\\frac{\text{EBE}}{\text{CA}}\\ | Performance opérationnelle avant investissement |
| Taux d’EBIT | \\\frac{\text{Résultat d'exploitation}}{\text{CA}}\\ | Performance après amortissements |
| Taux de RNR | \\\frac{\text{RNR}}{\text{CA}}\\ | Rentabilité nette récurrente |

### 4.2 Décomposition du résultat (exemple schématique)

    Chiffre d'affaires                        100 %
      − Coût des ventes                       − xx %
      = Marge brute                             xx %
      − Charges opérationnelles               − xx %
      = EBE (EBITDA)                            xx %
      − Dotations aux amortissements          − xx %
      = EBIT (Résultat d'exploitation)          xx %
      ± Résultat financier                    ± xx %
      = RCAI                                    xx %
      × 3/4 (IS à 25 %)
      = RNR                                     xx %

Un taux d’EBE supérieur à 15 % est généralement associé à un secteur à forte intensité capitalistique ou à un modèle économique différencié. En deçà de 5 %, la rentabilité est fragile face aux aléas conjoncturels.

## 5 Analyse dynamique des performances

L’analyse dynamique examine l’évolution des performances dans le temps et en identifie les moteurs.

### 5.1 Examen du profil du groupe

- **Groupe à forte croissance** : la priorité est la maîtrise du besoin en fonds de roulement (BFR), qui peut s’emballer avec le chiffre d’affaires.
- **Groupe sur marché mature** : la création de valeur passe par la maîtrise des coûts et l’optimisation des actifs.
- **Groupe en perte de vitesse** : évaluer la capacité d’adaptation (restructurations, cessions d’actifs, repositionnement stratégique).
- Analyse au regard du **point mort** (couverture des charges fixes) et des décisions déjà engagées (restructurations en cours).
- Comparaison avec les principaux concurrents (benchmarking sectoriel).

### 5.2 Décomposition de la variation du chiffre d’affaires

La croissance affichée peut résulter de trois effets distincts qu’il convient de distinguer :

\\\Delta \text{CA} = \underbrace{\Delta \text{CA}\_{\text{organique}}}\_{\text{croissance interne}} + \underbrace{\Delta \text{CA}\_{\text{périmètre}}}\_{\text{acquisitions / cessions}} + \underbrace{\Delta \text{CA}\_{\text{change}}}\_{\text{effets devises}}\\

- **Croissance organique** : reflet de la dynamique commerciale réelle, à privilégier dans l’analyse.
- **Variation de périmètre** : impact des acquisitions ou cessions réalisées dans l’année — à examiner séparément car non récurrent.
- **Effet de change** : variation mécanique liée à l’évolution des cours de change, sans lien avec la performance opérationnelle.

Seule la croissance organique reflète la performance commerciale intrinsèque du groupe. Les variations de périmètre et les effets de change peuvent masquer ou amplifier artificiellement la progression du chiffre d’affaires.

### 5.3 Analyse du point mort

Le point mort (seuil de rentabilité) est le niveau de chiffre d’affaires à partir duquel le groupe couvre l’ensemble de ses charges fixes :

\\\text{Point mort} = \frac{\text{Charges fixes}}{\text{Taux de marge sur coûts variables}}\\

Un groupe dont le point mort représente 80 % du CA est très sensible aux retournements conjoncturels. À l’inverse, un groupe avec un point mort à 50 % dispose d’une marge de sécurité confortable.

## 6 Capacité d’autofinancement récurrente (CAF_(r))

### 6.1 Définition

La capacité d’autofinancement récurrente mesure les flux de trésorerie générés par l’activité opérationnelle courante, indépendamment des éléments exceptionnels :

\\\text{CAF}\_r = \text{RNR} + \text{Dotations nettes aux amortissements et provisions}\\

Soit en développant :

\\\text{CAF}\_r = \text{RCAI} \times \frac{3}{4} + \text{Dotations nettes}\\

Les dotations aux amortissements sont des charges **non décaissées** : elles diminuent le résultat mais ne sortent pas de trésorerie. La CAF_(r) reconstitue donc le flux réel disponible pour rembourser les dettes, investir ou distribuer des dividendes.

### 6.2 Capacité de remboursement

Le ratio d’endettement rapporté à la CAF_(r) indique combien d’années il faudrait au groupe pour rembourser sa dette nette en conservant son rythme d’autofinancement :

\\\text{Capacité de remboursement} = \frac{\text{Endettement financier net}}{\text{CAF}\_r}\\

**Seuils de référence :**

- \\\< 2\\ ans : endettement très maîtrisé
- \\2\\ à \\3\\ ans : situation saine
- \\3\\ à \\4\\ ans : vigilance recommandée
- \\\> 4\\ ans : risque financier élevé ; au-delà de 5 ans, la situation peut devenir critique

## 7 Tableau de synthèse des indicateurs clés

| Indicateur | Formule | Interprétation |
|----|----|----|
| Taux de marge brute | \\\frac{\text{Marge brute}}{\text{CA}}\\ | Efficacité commerciale et politique d’achat |
| Taux d’EBE (EBITDA) | \\\frac{\text{EBE}}{\text{CA}}\\ | Performance opérationnelle avant investissement |
| Taux d’EBIT | \\\frac{\text{EBIT}}{\text{CA}}\\ | Performance après amortissements |
| RNR | \\\text{RCAI} \times \frac{3}{4}\\ | Résultat net récurrent, indépendant du financement |
| CAF_(r) | \\\text{RNR} + \text{dotations nettes}\\ | Flux d’autofinancement récurrent |
| Capacité de remboursement | \\\frac{\text{Dette nette}}{\text{CAF}\_r}\\ | \\\< 3\\ ans = situation saine |

## Citation

BibTeX citation:

``` quarto-appendix-bibtex
@online{gilles,
  author = {Gilles, Guillaume},
  url = {https://ggilles.dev/teaching/financial-analysis/modules/performances.html},
  langid = {en}
}
```

For attribution, please cite this work as:

Gilles, Guillaume. n.d. <https://ggilles.dev/teaching/financial-analysis/modules/performances.html>.
