> **IMPORTANT:**
>
> Avant d’écrire la moindre formule, tracez la ligne du temps : placez chaque flux (montant emprunté, échéance, frais, coupon, nominal) à sa date, avec son sens (reçu ou versé). Un emprunt, un taux actuariel ou un prix d’obligation ne sont que des flux datés que l’on ramène à une même date. La plupart des erreurs de la journée — frais oubliés, décalage d’une période, nominal omis — se voient immédiatement sur ce schéma.

## 1 Séquence 1 — Réactivation des acquis

> *Durée : 20 minutes*

### 1.1 Erreurs fréquentes issues de la Journée 1

> **WARNING:**
>
> 1.  **Confusion capitalisation / actualisation** : « capitaliser » va vers le futur (\\C_n = C_0(1+i)^n\\) ; « actualiser » revient au présent (\\V_0 = V_n / (1+i)^n\\).
> 2.  **Oubli de convertir le taux** : un tableau trimestriel avec un taux annuel exige la conversion en taux trimestriel équivalent.
> 3.  **Décalage d’une période** : vérifier si le premier versement est en début ou en fin de période avant d’appliquer les formules d’annuités.
> 4.  **Pourcentage non converti** : \\i = 5\\\\\\ → utiliser \\0{,}05\\, *pas* \\5\\.

### 1.2 Quiz de réactivation

Répondez sans calculatrice (ordre de grandeur suffisant) :

1.  Un capital de 10 000 € placé 3 ans à 4 % vaut environ combien ?
2.  Quelle est la valeur actuelle de 12 000 € reçus dans 2 ans au taux 6 % ?
3.  Taux mensuel équivalent à 6 % annuel (résultat approché) ?
4.  Valeur actuelle d’une perpétuité de 500 €/an au taux 5 % ?

> **CAUTION:**
>
> 1.  \\10\\000 \times (1{,}04)^3 \approx 11\\249\\ €
> 2.  \\12\\000 / (1{,}06)^2 \approx 10\\680\\ €
> 3.  \\(1{,}06)^{1/12} - 1 \approx 0{,}487\\\\\\ (≈ 0,5 %)
> 4.  \\500 / 0{,}05 = 10\\000\\ €

------------------------------------------------------------------------

## 2 Séquence 2 — Emprunt amortissable à annuités constantes

> *Durée : 1 heure*

> **NOTE:**
>
> Une PME de livraison emprunte **60 000 €** pour acheter un camion frigorifique. La banque propose un remboursement sur **3 ans** au taux de **5 % par an**, avec une **échéance identique chaque année** pour faciliter la gestion de trésorerie. La gérante se demande combien elle devra verser et, surtout, quelle part de chaque versement réduit réellement sa dette plutôt que de rémunérer la banque.
>
> **Quel montant la PME versera-t-elle chaque année, et combien d’intérêts paiera-t-elle au total ?**

### 2.1 Intuition économique

Lorsqu’une entreprise ou un particulier emprunte, chaque échéance remplit deux fonctions simultanées : **payer les intérêts** de la période et **rembourser une partie du capital**. Le tableau d’amortissement rend visible cette décomposition.

### 2.2 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

La banque calcule une échéance de **22 032,51 €** : c’est le seul montant constant qui ramène la dette exactement à zéro au bout de 3 ans (nous verrons plus bas d’où il vient). Suivons le prêt de la PME année par année, avec deux règles de bon sens :

- les intérêts de l’année = dette restant due en début d’année × 5 % ;
- ce qui reste de l’échéance après les intérêts rembourse la dette.

| Année | Dette début | Intérêts (× 5 %) | Remboursement de dette | Échéance  | Dette fin |
|-------|-------------|------------------|------------------------|-----------|-----------|
| 1     | 60 000,00   | 3 000,00         | 19 032,51              | 22 032,51 | 40 967,49 |
| 2     | 40 967,49   | 2 048,37         | 19 984,14              | 22 032,51 | 20 983,35 |
| 3     | 20 983,35   | 1 049,17         | 20 983,35              | 22 032,51 | 0,00      |

- Année 1 : \\60\\000 \times 0{,}05 = 3\\000\\ € d’intérêts, donc \\22\\032{,}51 - 3\\000 = 19\\032{,}51\\ € de dette remboursée.
- Année 2 : la dette n’est plus que de 40 967,49 €, les intérêts tombent à \\40\\967{,}49 \times 0{,}05 = 2\\048{,}37\\ €.
- Année 3 : le remboursement (20 983,35 €) solde exactement la dette.

**Réponse à la situation concrète :** la PME verse **22 032,51 € par an** et paie au total \\3\\000 + 2\\048{,}37 + 1\\049{,}17 = 6\\097{,}54\\ € d’intérêts. La part qui rémunère la banque fond chaque année (3 000 € → 1 049 €), tandis que la part qui réduit la dette grossit.

> **TIP:**
>
> Chaque ligne du tableau applique les mêmes trois gestes : intérêts = dette restante × taux, remboursement = échéance − intérêts, nouvelle dette = ancienne dette − remboursement. Et l’échéance est choisie pour que la dette tombe à zéro à la dernière année : autrement dit, les 60 000 € reçus aujourd’hui valent exactement la valeur actuelle des trois échéances futures. En remplaçant 60 000 € par \\C_0\\, 5 % par \\i\\ et 3 ans par \\n\\, on obtient la formule générale de l’annuité.

### 2.3 Représentation (ligne du temps)

``` mermaid
flowchart LR
    t0["t = 0<br/>C₀<br/>(montant emprunté)"]
    t1["t = 1<br/>A<br/>(annuité = Intérêts + Amortissement)"]
    t2["t = 2<br/>A"]
    tn["t = n<br/>A"]
    t0 --> t1
    t1 --> t2
    t2 -.-> tn
```

### 2.4 Formule de l’annuité constante

> **TIP:**
>
> Pour un emprunt \\C_0\\, taux périodique \\i\\, \\n\\ échéances :
>
> \\C_0 = A \cdot \frac{1 - (1+i)^{-n}}{i} \quad \Longrightarrow \quad A = C_0 \cdot \frac{i}{1 - (1+i)^{-n}}\\
>
> **Lecture :** \\A\\ est l’annuité *constante* qui rembourse exactement le capital \\C_0\\ en \\n\\ versements au taux \\i\\.

> **NOTE:**
>
> **Ce que calcule cette formule** : le montant identique à verser à chaque échéance pour rembourser exactement l’emprunt, intérêts compris.
>
> **Rôle de chaque paramètre** :
>
> - `A` : l’échéance constante payée à la fin de chaque période.
> - `C_0` : la somme empruntée et reçue aujourd’hui.
> - `i` : le taux d’intérêt par période, qui rémunère la banque.
> - `n` : le nombre d’échéances sur lequel le remboursement est étalé.
>
> **Ce que signifie le résultat** : `A` est la charge fixe que l’emprunteur doit inscrire chaque période dans son budget de trésorerie.
>
> **Intuition directionnelle** : si `n` augmente, l’échéance `A` baisse, mais le total des intérêts payés augmente.

> **CAUTION:**
>
> Le montant emprunté \\C_0\\ est la valeur actuelle de toutes les annuités :
>
> \\C_0 = A \cdot \frac{1-(1+i)^{-n}}{i}\\
>
> On isole \\A\\ :
>
> \\A = C_0 \cdot \frac{i}{1-(1+i)^{-n}}\\
>
> C’est l’inversion directe de la formule de valeur actuelle des annuités de fin de période.

### 2.5 Structure d’une échéance

À la période \\t\\ :

| Composante                   | Formule                 |
|------------------------------|-------------------------|
| Intérêts \\I_t\\             | \\CRD\_{t-1} \times i\\ |
| Amortissement \\Am_t\\       | \\A - I_t\\             |
| Capital restant dû \\CRD_t\\ | \\CRD\_{t-1} - Am_t\\   |

> **IMPORTANT:**
>
> Un emprunt de capital \\C_0\\ au taux périodique \\i\\ est dit **à annuités constantes** lorsqu’il est remboursé par \\n\\ versements égaux \\A\\ en fin de période, chacun se décomposant en intérêts \\I_t = CRD\_{t-1} \times i\\ et amortissement \\Am_t = A - I_t\\, avec \\CRD_0 = C_0\\ et \\CRD_n = 0\\. Le **tableau d’amortissement** présente, période par période, \\CRD\_{t-1}\\, \\I_t\\, \\Am_t\\, \\A\\ et \\CRD_t\\.

### 2.6 Exemple résolu — Tableau d’amortissement

> Emprunt de **100 000 €** sur **5 ans** au taux annuel de **4 %**, à annuités constantes.

**Calcul de l’annuité :**

\\A = 100\\000 \times \frac{0{,}04}{1-(1{,}04)^{-5}} = 100\\000 \times \frac{0{,}04}{0{,}17807} \approx 22\\463 \text{ €}\\

**Tableau d’amortissement :**

| Période | CRD début | Intérêts | Amortissement | Annuité | CRD fin |
|---------|-----------|----------|---------------|---------|---------|
| 1       | 100 000   | 4 000    | 18 463        | 22 463  | 81 537  |
| 2       | 81 537    | 3 261    | 19 202        | 22 463  | 62 335  |
| 3       | 62 335    | 2 493    | 19 970        | 22 463  | 42 365  |
| 4       | 42 365    | 1 695    | 20 768        | 22 463  | 21 597  |
| 5       | 21 597    | 864      | 21 599        | 22 463  | 0\*     |

\*Légère différence due aux arrondis (≈ −2 € par ajustement).

**Coût total des intérêts :** \\22\\463 \times 5 - 100\\000 = 12\\315\\ €

> **NOTE:**
>
> - En **début d’emprunt** : les intérêts sont élevés (base = capital total) ; l’amortissement est faible.
> - En **fin d’emprunt** : les intérêts diminuent (CRD réduit) ; l’amortissement représente la quasi-totalité de l’annuité.
> - L’annuité reste *constante*, mais sa composition change chaque année.
> - **Si la durée change, le coût change** : étalé sur 4 ans au lieu de 3, le prêt de 60 000 € à 5 % allège l’annuité (16 920,71 € au lieu de 22 032,51 €) mais porte les intérêts totaux de 6 097,54 € à 7 682,84 €.

> **WARNING:**
>
> **L’intuition piège** : « L’échéance est constante, donc chaque année je rembourse la même part de capital et je paie les mêmes intérêts. »
>
> **Pourquoi c’est faux** : les intérêts sont calculés sur le capital restant dû, qui diminue à chaque échéance ; la part d’intérêts baisse donc chaque année, et la part d’amortissement augmente d’autant.
>
> **Le bon raisonnement** : construire le tableau ligne par ligne — intérêts = capital restant dû × taux, amortissement = annuité − intérêts, nouveau capital restant dû = ancien − amortissement.
>
> **Astuce mémo** : l’annuité est fixe, mais sa composition bascule des intérêts vers le capital.

------------------------------------------------------------------------

## 3 Séquence 3 — Autres modalités de remboursement

> *Durée : 45 minutes*

> **NOTE:**
>
> Pour le même prêt de **60 000 €** sur **3 ans** à **5 %**, le banquier de la PME propose finalement trois formules : des échéances identiques chaque année, un remboursement du capital par tiers (**20 000 € par an**) plus les intérêts, ou le paiement des seuls intérêts pendant 3 ans avec le capital remboursé en une fois à la fin. Or la première année, la trésorerie de la PME est tendue car le camion doit d’abord trouver ses clients.
>
> **Quelle formule choisir quand la première année est la plus difficile, et quel en est le prix ?**

### 3.1 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

Plaçons côte à côte ce que la PME décaisse chaque année avec les trois formules (intérêts = dette restant due en début d’année × 5 %) :

| Année | Échéances identiques | Capital par tiers + intérêts | Intérêts seuls, capital à la fin |
|----|----|----|----|
| 1 | 22 032,51 | 20 000 + 3 000 = **23 000** | **3 000** |
| 2 | 22 032,51 | 20 000 + 2 000 = 22 000 | 3 000 |
| 3 | 22 032,51 | 20 000 + 1 000 = 21 000 | 60 000 + 3 000 = **63 000** |
| **Total versé** | 66 097,54 | 66 000 | 69 000 |
| **dont intérêts** | 6 097,54 | 6 000 | 9 000 |

Deux constats sautent aux yeux :

- La première année, la formule « intérêts seuls » ne coûte que 3 000 €, contre environ 22 000 à 23 000 € pour les deux autres.
- En contrepartie, elle exige 63 000 € d’un coup en année 3 et fait payer 9 000 € d’intérêts, car la PME garde les 60 000 € pendant 3 ans entiers.

Pourtant, si l’on actualise chaque colonne à 5 %, on retrouve **exactement 60 000 €** dans les trois cas : par exemple \\\frac{3\\000}{1{,}05} + \frac{3\\000}{1{,}05^2} + \frac{63\\000}{1{,}05^3} = 60\\000\\ €. Au même taux, les trois formules ont le même coût actuariel.

**Réponse à la situation concrète :** l’emprunt **in fine** soulage le plus la première année (3 000 € au lieu de 22 033 € ou 23 000 €). Son « prix » n’est pas un taux plus élevé, mais un **risque de refinancement** concentré sur l’année 3, où la PME devra trouver 63 000 €.

> **TIP:**
>
> Dans les trois colonnes, les intérêts suivent la même règle : dette restante × taux. Seul change le **rythme de remboursement du capital** : par tranches qui grossissent (échéances identiques), par tranches égales (capital par tiers) ou en une seule fois (in fine). Plus le capital est remboursé tard, plus la dette reste élevée longtemps, et plus le total des intérêts grimpe. En remplaçant 60 000 € par \\C_0\\, 3 ans par \\n\\ et 5 % par \\i\\, on obtient les formules de chaque modalité.

### 3.2 A. Amortissement constant

> **TIP:**
>
> \\Am = \frac{C_0}{n} \quad \text{(identique à chaque période)}\\
>
> L’annuité est **décroissante** :
>
> \\A_t = Am + I_t = \frac{C_0}{n} + CRD\_{t-1} \times i\\
>
> **Lecture :** le capital est remboursé à parts égales ; les intérêts baissent car le CRD diminue régulièrement. Les premières échéances sont plus élevées qu’avec des annuités constantes.

> **NOTE:**
>
> **Ce que calcule cette formule** : la part de capital remboursée chaque période, toujours la même, et l’échéance totale qui en découle.
>
> **Rôle de chaque paramètre** :
>
> - `Am` : la tranche de capital remboursée à chaque période.
> - `C_0` : la somme empruntée au départ.
> - `n` : le nombre de périodes de remboursement.
> - `A_t` : l’échéance totale payée à la période `t`.
> - `I_t` : les intérêts de la période `t`.
> - `CRD_{t-1}` : la dette restant due au début de la période `t`.
> - `i` : le taux d’intérêt par période.
>
> **Ce que signifie le résultat** : l’emprunteur paie beaucoup au début puis de moins en moins, car les intérêts fondent avec la dette.
>
> **Intuition directionnelle** : si `n` augmente, la tranche `Am` diminue et la première échéance `A_1` aussi, mais la dette reste plus longtemps et coûte plus d’intérêts.

### 3.3 B. Emprunt in fine

Le capital est remboursé **intégralement** à la dernière échéance.

Pendant la durée de l’emprunt (\\t \< n\\) :

\\I_t = C_0 \times i \quad \text{(intérêts sur le capital total)}\\

À la dernière période (\\t = n\\) :

\\Flux_n = C_0 \times i + C_0 = C_0 \times (1 + i)\\

> **WARNING:**
>
> L’emprunteur doit être certain de disposer de \\C_0\\ à l’échéance (souvent via une épargne parallèle ou une cession d’actif). Le risque de refinancement est concentré sur la dernière période.

### 3.4 C. Différé d’amortissement

**Différé partiel** : pendant la période de différé, l’emprunteur paie les intérêts mais n’amortit pas le capital.

**Différé total** : aucun flux pendant la période de différé ; les intérêts sont capitalisés et s’ajoutent au capital. À la fin du différé, le nouveau capital à rembourser est \\C_0 (1+i)^d\\ où \\d\\ est la durée du différé.

> **IMPORTANT:**
>
> La **modalité de remboursement** d’un emprunt \\C_0\\ au taux \\i\\ sur \\n\\ périodes est la règle qui fixe les amortissements \\Am_t\\, avec \\\sum\_{t=1}^{n} Am_t = C_0\\ ; l’échéance vaut toujours \\Am_t + CRD\_{t-1} \times i\\. Annuités constantes : \\A\\ fixe ; amortissement constant : \\Am_t = C_0/n\\ ; in fine : \\Am_t = 0\\ pour \\t \< n\\ et \\Am_n = C_0\\ ; différé : \\Am_t = 0\\ pendant les \\d\\ premières périodes.

### 3.5 Exemple résolu — Amortissement constant et in fine

> Emprunt de **90 000 €** sur **3 ans** au taux annuel de **4 %**.

**Amortissement constant :** \\Am = 90\\000 / 3 = 30\\000\\ € par an.

| Période | CRD début | Intérêts | Amortissement | Échéance |
|---------|-----------|----------|---------------|----------|
| 1       | 90 000    | 3 600    | 30 000        | 33 600   |
| 2       | 60 000    | 2 400    | 30 000        | 32 400   |
| 3       | 30 000    | 1 200    | 30 000        | 31 200   |

Intérêts totaux : \\3\\600 + 2\\400 + 1\\200 = 7\\200\\ €.

**In fine :** \\I_t = 90\\000 \times 0{,}04 = 3\\600\\ € en années 1 et 2, puis \\Flux_3 = 90\\000 \times 1{,}04 = 93\\600\\ €. Intérêts totaux : \\3 \times 3\\600 = 10\\800\\ €.

(À titre de comparaison, l’annuité constante serait d’environ 32 431 €, soit environ 7 294 € d’intérêts.)

### 3.6 Comparaison des modalités

| Modalité | Avantage principal | Inconvénient principal |
|----|----|----|
| Annuités constantes | Stabilité budgétaire | Coût d’intérêt significatif en début |
| Amortissement constant | Coût total généralement inférieur | Échéances initiales plus élevées |
| In fine | Faibles sorties de trésorerie pendant la durée | Risque élevé à l’échéance |
| Différé | Soulage la trésorerie initiale | Augmente souvent le coût total |

> **NOTE:**
>
> Le choix d’une modalité est d’abord une décision de **gestion de trésorerie** : il s’agit d’aligner les sorties de cash sur la capacité de l’entreprise à les financer. Les écarts d’intérêts en euros reflètent surtout la durée pendant laquelle le capital reste à disposition. **Si le capital est remboursé plus tard, les intérêts totaux augmentent et le risque de refinancement aussi**, alors que le coût actuariel reste égal au taux du prêt.

> **WARNING:**
>
> **L’intuition piège** : « L’emprunt in fine fait payer 9 000 € d’intérêts contre 6 000 € pour l’amortissement constant : il est donc toujours le plus mauvais choix. »
>
> **Pourquoi c’est faux** : au même taux, les trois modalités ont exactement le même coût actuariel ; l’in fine paie plus d’intérêts uniquement parce que l’entreprise garde le capital plus longtemps à sa disposition.
>
> **Le bon raisonnement** : choisir la modalité selon le profil de trésorerie et le risque de refinancement, et comparer des coûts actualisés plutôt que des totaux d’intérêts en euros courants.
>
> **Astuce mémo** : plus d’intérêts payés ne veut pas dire plus cher — cela peut vouloir dire plus longtemps emprunté.

------------------------------------------------------------------------

## 4 Séquence 4 — Coût réel du crédit et taux actuariel

> *Durée : 55 minutes*

> **NOTE:**
>
> Une entreprise doit emprunter **50 000 €** sur **4 ans**, remboursés par échéances annuelles constantes. La banque A affiche un taux de **4,0 %** mais prélève **1 500 € de frais de dossier** dès le déblocage des fonds. La banque B affiche **4,5 %** sans aucun frais. Le directeur financier penche spontanément pour A, « puisque son taux est plus bas ». Mais avec A, l’entreprise ne reçoit en réalité que 48 500 €, tout en remboursant comme si elle en avait reçu 50 000.
>
> **Laquelle des deux offres est réellement la moins chère ?**

### 4.1 A. Limite du taux nominal

Le taux nominal ne suffit pas à mesurer le coût réel lorsque l’emprunt comporte des frais annexes :

- frais de dossier ;
- commissions de garantie ;
- primes d’assurance emprunteur ;
- versement initial (points) ;
- pénalités de remboursement anticipé.

### 4.2 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

**Étape 1 — Les échéances.** Avec la formule de l’annuité (séquence 2), calculée sur les 50 000 € empruntés :

- offre A (4,0 %) : **13 774,50 €** par an pendant 4 ans ;
- offre B (4,5 %) : **13 937,18 €** par an pendant 4 ans.

**Étape 2 — Offre B.** L’entreprise reçoit 50 000 € et les quatre échéances, actualisées à 4,5 %, valent exactement 50 000 € : son coût réel est bien 4,5 %.

**Étape 3 — Offre A, test à 4,5 %.** L’entreprise ne reçoit que \\50\\000 - 1\\500 = 48\\500\\ €. Actualisons ses quatre échéances au taux de l’offre B :

| Année     | Échéance A | Facteur \\1/1{,}045^t\\ | Valeur actuelle |
|-----------|------------|-------------------------|-----------------|
| 1         | 13 774,50  | 0,9569                  | 13 181,34       |
| 2         | 13 774,50  | 0,9157                  | 12 613,72       |
| 3         | 13 774,50  | 0,8763                  | 12 070,55       |
| 4         | 13 774,50  | 0,8386                  | 11 550,77       |
| **Total** |            |                         | **49 416,38**   |

À 4,5 %, ce que l’entreprise rend vaut 49 416 €, soit **plus** que les 48 500 € qu’elle a réellement reçus : l’offre A coûte donc plus de 4,5 %.

**Étape 4 — Chercher le taux d’équilibre.** On essaie des taux plus élevés :

| Taux d’actualisation | Valeur actuelle des échéances de A | Comparée à 48 500 € |
|----|----|----|
| 4,5 % | 49 416,38 | trop haute |
| 5,0 % | 48 843,70 | trop haute |
| 5,3 % | 48 505,24 | ≈ égale |
| 5,5 % | 48 281,70 | trop basse |

**Réponse à la situation concrète :** l’offre A coûte en réalité environ **5,30 %** par an, contre **4,50 %** pour l’offre B. Malgré son taux affiché plus bas, A est la plus chère ; **B est réellement la moins chère**.

> **TIP:**
>
> Pour l’offre B comme pour l’offre A, on a cherché le même objet : **le taux qui égalise ce que je reçois vraiment aujourd’hui et la valeur actuelle de ce que je rends**. Sans frais, ce taux coïncide avec le taux affiché ; avec des frais, le montant reçu diminue alors que les échéances ne bougent pas, et le taux d’équilibre monte. En généralisant à des flux quelconques, on obtient la définition du taux actuariel.

### 4.3 B. Principe du taux actuariel

> **NOTE:**
>
> Le taux actuariel \\r\\ est le taux qui égalise le **montant net effectivement reçu** par l’emprunteur et la **valeur actuelle de tous les flux futurs** (remboursements + frais) qu’il devra verser :
>
> \\\text{Montant net reçu} = \sum\_{t=1}^{n} \frac{Flux_t}{(1+r)^t}\\
>
> **Lecture :** \\r\\ est le « vrai » coût de l’emprunt, tenant compte de tous les flux effectifs, quelle que soit leur date.

> **NOTE:**
>
> **Ce que calcule cette formule** : le taux unique qui rend équivalents ce que l’emprunteur reçoit vraiment aujourd’hui et tout ce qu’il rendra plus tard.
>
> **Rôle de chaque paramètre** :
>
> - `Montant net reçu` : la somme réellement encaissée, après déduction des frais prélevés au départ.
> - `Flux_t` : ce que l’emprunteur verse à la date `t` (échéance, frais, assurance).
> - `t` : la date du versement, qui fixe de combien il est actualisé.
> - `n` : la date du dernier versement.
> - `r` : le taux actuariel cherché, c’est-à-dire le coût réel du crédit.
>
> **Ce que signifie le résultat** : `r` est le prix réel de l’argent emprunté, le seul indicateur qui permet de comparer des offres aux frais différents.
>
> **Intuition directionnelle** : si les frais augmentent, le montant net reçu baisse sans que les versements changent, et le taux actuariel `r` augmente.

> **TIP:**
>
> | Besoin | Fonction Excel | Argument clé |
> |----|----|----|
> | Valeur actuelle | `VA(taux;npm;vpm)` | Convention de signe |
> | Valeur future | `VC(taux;npm;vpm)` | Idem |
> | Annuité | `VPM(taux;npm;va)` | `va` = montant emprunté |
> | Taux actuariel | `TAUX(npm;vpm;va)` | `va` = montant net reçu |
> | VAN générale | `VAN(taux;flux1:fluxn)` + flux initial | Exclure le flux à \\t=0\\ |
> | TRI | `TRI(flux0:fluxn)` | Inclure le flux à \\t=0\\ |
>
> > **IMPORTANT:**
> >
> > Les sorties de trésorerie (remboursements) sont **négatives** ; les entrées (montant reçu) sont **positives**. Utiliser la même convention tout au long du modèle — ne jamais mélanger.

### 4.4 Exemple résolu — Taux actuariel avec frais

> Emprunt nominal : **100 000 €**, taux facial **4 %**, durée **5 ans**, frais de dossier **2 000 €** prélevés à l’origine.

Montant net reçu : \\100\\000 - 2\\000 = 98\\000\\ €

Annuité inchangée : \\A \approx 22\\463\\ € (calculée sur 100 000 €)

Le taux actuariel \\r\\ vérifie :

\\98\\000 = 22\\463 \cdot \frac{1-(1+r)^{-5}}{r}\\

Résolution numérique (Excel `TAUX`) : \\r \approx 4{,}72\\\\\\

Le coût réel (4,72 %) est supérieur au taux nominal (4 %) car les frais réduisent le montant effectivement disponible sans réduire les remboursements.

> **NOTE:**
>
> Le taux actuariel est le seul indicateur qui permet de comparer des offres de crédit aux structures différentes (frais, durées, profils de remboursement) : c’est le prix réel de l’argent emprunté. **Si les frais augmentent, le montant net reçu baisse et le taux actuariel monte** ; et plus la durée est courte, plus des frais fixes pèsent lourd dans ce taux, car ils sont amortis sur moins d’années.

> **WARNING:**
>
> **L’intuition piège** : « L’offre à 4,0 % est moins chère que l’offre à 4,5 %, puisque son taux est plus bas. »
>
> **Pourquoi c’est faux** : le taux nominal ignore les frais ; avec 1 500 € de frais, l’entreprise ne reçoit que 48 500 € mais rembourse comme si elle en avait reçu 50 000, ce qui porte le coût réel à environ 5,3 %.
>
> **Le bon raisonnement** : calculer le taux actuariel, c’est-à-dire le taux qui égalise le montant net réellement reçu et la valeur actuelle de tout ce qui sera versé, frais compris.
>
> **Astuce mémo** : coût réel = ce que je reçois vraiment face à ce que je rends vraiment.

------------------------------------------------------------------------

## 5 Séquence 5 — Introduction aux obligations

> *Durée : 50 minutes*

> **NOTE:**
>
> Il y a quelques mois, Sarah a acheté **1 000 €** une obligation d’entreprise qui lui verse **50 € d’intérêts par an** (5 %) et lui rendra ses 1 000 € dans **3 ans**. Aujourd’hui, les nouvelles obligations de même risque rapportent **6 %**, soit 60 € par an pour 1 000 € investis. Sarah a besoin de son argent et veut revendre son titre. Aucun acheteur n’acceptera de payer 1 000 € pour 50 € par an quand il peut obtenir 60 € ailleurs.
>
> **Combien un investisseur acceptera-t-il de payer l’obligation de Sarah aujourd’hui ?**

### 5.1 A. Vocabulaire obligataire

> **NOTE:**
>
> | Terme | Définition |
> |----|----|
> | Valeur nominale \\N\\ | Capital de référence sur lequel sont calculés les coupons |
> | Prix d’émission | Prix auquel l’obligation est émise (peut différer de \\N\\) |
> | Prix de remboursement | Montant versé à l’échéance (souvent = \\N\\) |
> | Coupon \\C\\ | Intérêt versé chaque période (\\C = N \times t\_{\text{facial}}\\) |
> | Taux facial | Taux d’intérêt nominal de l’obligation |
> | Maturité \\n\\ | Durée restant jusqu’au remboursement |
> | Rendement actuariel \\r\\ | Taux qui égalise prix et valeur actuelle des flux |
> | Prime / Décote | Prix \\\>\\ \\N\\ : prime (surcote) ; prix \\\<\\ \\N\\ : décote (escompte) |

### 5.2 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

Un acheteur qui exige 6 % ne paiera, pour chaque flux futur de l’obligation de Sarah, que sa valeur d’aujourd’hui au taux de 6 % :

| Année | Flux reçu | Facteur \\1/1{,}06^t\\ | Valeur aujourd’hui |
|----|----|----|----|
| 1 | 50 (coupon) | 0,9434 | 47,17 |
| 2 | 50 (coupon) | 0,8900 | 44,50 |
| 3 | 1 050 (coupon + nominal) | 0,8396 | 881,60 |
| **Total** |  |  | **973,27** |

Vérification : au taux de 5 % (celui du coupon), la même somme donne exactement 1 000 € — c’est le prix payé par Sarah à l’origine.

**Réponse à la situation concrète :** un investisseur acceptera de payer environ **973 €**, soit une décote d’environ 27 € par rapport au nominal. À ce prix, il obtient bien un rendement de 6 % : il touche les mêmes 50 € par an, plus un gain de 26,73 € à l’échéance.

> **TIP:**
>
> Le prix est une simple somme de flux actualisés : les coupons \\C\\ (ici 50 €), qui forment une rente, plus le nominal \\N\\ (ici 1 000 €) reçu à l’échéance \\n\\ (ici 3 ans), le tout divisé par \\(1+r)^t\\ avec le taux exigé par le marché \\r\\ (ici 6 %). Quand \\r\\ passe de 5 % à 6 %, chaque facteur d’actualisation baisse, donc le prix baisse. En regroupant la rente de coupons grâce à la formule des annuités, on obtient la formule générale.

### 5.3 B. Valorisation d’une obligation à taux fixe

> **TIP:**
>
> \\P_0 = C \cdot \frac{1-(1+r)^{-n}}{r} + \frac{N}{(1+r)^n}\\
>
> où \\r\\ est le **taux de marché** (rendement exigé) et \\C\\ le coupon annuel.
>
> **Lecture :** le prix \\P_0\\ est la valeur actuelle de deux composantes : (1) la rente de coupons et (2) le remboursement du nominal à maturité.

> **NOTE:**
>
> **Ce que calcule cette formule** : le juste prix d’une obligation aujourd’hui, selon le principe « Prix = Valeur actuelle des coupons + Valeur actuelle du nominal ».
>
> **Rôle de chaque paramètre** :
>
> - `P_0` : le prix que l’investisseur accepte de payer aujourd’hui.
> - `C` : le coupon fixe versé chaque année, calculé sur le nominal.
> - `r` : le taux de rendement exigé par le marché pour ce niveau de risque.
> - `n` : le nombre d’années restant jusqu’au remboursement.
> - `N` : le nominal remboursé à l’échéance.
>
> **Ce que signifie le résultat** : si `P_0` est inférieur à `N`, le titre cote en décote, et s’il est supérieur, il cote avec une prime.
>
> **Intuition directionnelle** : si le taux de marché `r` augmente, chaque flux est davantage actualisé et le prix `P_0` diminue.

> **CAUTION:**
>
> \\P_0 = \underbrace{\sum\_{t=1}^{n} \frac{C}{(1+r)^t}}\_{\text{rente de coupons}} + \underbrace{\frac{N}{(1+r)^n}}\_{\text{remboursement du nominal}}\\
>
> La rente de coupons est une annuité constante ; sa valeur actuelle est \\C \cdot (1-(1+r)^{-n})/r\\. Le remboursement du nominal est un flux unique actualisé sur \\n\\ périodes.

> **IMPORTANT:**
>
> Le **prix** \\P_0\\ d’une obligation à taux fixe est la valeur actuelle, au taux de rendement exigé par le marché \\r\\, de l’ensemble de ses flux futurs : les \\n\\ coupons \\C\\ et le remboursement du nominal \\N\\ à l’échéance. Réciproquement, le rendement actuariel d’une obligation achetée au prix \\P_0\\ est le taux \\r\\ qui vérifie cette égalité.

### 5.4 Exemple résolu — Prix d’une obligation avec prime

> Obligation de nominal **1 000 €**, coupon **4 %** (40 € par an), maturité **4 ans**, taux de marché **3 %**.

\\P_0 = 40 \times \frac{1-(1{,}03)^{-4}}{0{,}03} + \frac{1\\000}{(1{,}03)^4} \approx 148{,}68 + 888{,}49 = 1\\037{,}17 \text{ €}\\

Le taux de marché (3 %) est inférieur au taux facial (4 %) : l’obligation cote **au-dessus du pair**, avec une prime d’environ 37 €.

### 5.5 C. Relation prix – taux de marché

> **IMPORTANT:**
>
> | Situation                         | Effet sur le prix                      |
> |-----------------------------------|----------------------------------------|
> | Taux de marché \\r\\ **augmente** | Prix \\P_0\\ **diminue**               |
> | Taux de marché \\r\\ **diminue**  | Prix \\P_0\\ **augmente**              |
> | \\r\\ = taux facial               | \\P_0 \approx N\\ (obligation au pair) |
> | \\r\\ \< taux facial              | \\P_0 \> N\\ (prime)                   |
> | \\r\\ \> taux facial              | \\P_0 \< N\\ (décote)                  |
>
> La relation est **non linéaire** (convexe) : une baisse de taux d’un point augmente le prix *plus* qu’une hausse de taux d’un point ne le baisse.

### 5.6 D. Obligation zéro-coupon

Pas de versement intermédiaire : l’obligation ne rembourse que \\N\\ à maturité.

\\P_0 = \frac{N}{(1+r)^n}\\

C’est l’actualisation pure d’un flux unique.

### 5.7 Démonstration interactive — Prix obligataire et taux de marché

``` js
viewof coupon = Inputs.range([0, 100], {
  value: 50, step: 1,
  label: "Coupon annuel C (€)"
})
viewof nominal = Inputs.range([500, 2000], {
  value: 1000, step: 100,
  label: "Nominal N (€)"
})
viewof maturite = Inputs.range([1, 20], {
  value: 3, step: 1,
  label: "Maturité n (années)"
})
viewof r_ref = Inputs.range([0.01, 0.15], {
  value: 0.06, step: 0.001,
  label: "Taux de marché de référence r"
})

bondPrice = (r) =>
  coupon * (1 - (1 + r) ** -maturite) / r + nominal * (1 + r) ** -maturite

curve = Array.from({length: 141}, (_, k) => {
  const r = 0.01 + k * 0.001
  return {r, prix: bondPrice(r)}
})

P0    = bondPrice(r_ref)
tFacial = coupon / nominal
status = Math.abs(P0 - nominal) < 1
  ? "Au pair"
  : P0 > nominal
    ? `Prime (+${(P0 - nominal).toFixed(0)} €)`
    : `Décote (${(P0 - nominal).toFixed(0)} €)`

md`**Prix P₀ = ${P0.toFixed(2)} €** au taux ${(r_ref*100).toFixed(2)} % — *${status}* | Taux facial : ${(tFacial*100).toFixed(2)} %`
```

``` js
Plot.plot({
  title: "Courbe prix-taux de l'obligation",
  marks: [
    Plot.lineY(curve, {x: "r", y: "prix", stroke: "steelblue", strokeWidth: 2}),
    Plot.dot([{r: r_ref, prix: P0}], {x: "r", y: "prix", fill: "red", r: 6, tip: true}),
    Plot.ruleY([nominal], {stroke: "gray", strokeDasharray: "4 4"}),
    Plot.ruleX([tFacial], {stroke: "orange", strokeDasharray: "4 4"})
  ],
  x: {label: "Taux de marché r", tickFormat: "%", grid: true},
  y: {label: "Prix P₀ (€)", grid: true},
  color: {legend: false},
  marginBottom: 40
})
```

> **NOTE:**
>
> - La **courbe bleue** montre \\P_0(r)\\ : elle est décroissante et convexe.
> - Le **point rouge** est le prix au taux de référence choisi.
> - La **ligne grise pointillée** marque le nominal \\N\\.
> - La **ligne orange pointillée** marque le taux facial : à ce taux \\r\\, l’obligation cote au pair.
> - Les **réglages par défaut** reproduisent l’obligation de Sarah (nominal 1 000 €, coupon 50 €, 3 ans, taux de marché 6 %) : on retrouve un prix de 973,27 €.
>
> Choix technique (T-IV) : OJS, car le prix est une simple somme actualisée tracée en temps réel.

> **NOTE:**
>
> Une obligation à taux fixe promet des flux figés ; c’est son **prix** qui s’ajuste pour que son rendement reste aligné sur celui du marché. **Si les taux de marché montent, le prix des obligations déjà émises baisse** (de 1 000 € à 973,27 € pour Sarah quand le taux passe de 5 % à 6 %) ; s’ils baissent, il monte. Un investisseur qui revend avant l’échéance supporte donc un risque de taux, alors que celui qui garde le titre jusqu’au bout récupère ses coupons et le nominal.

> **WARNING:**
>
> **L’intuition piège** : « Les taux montent, donc mon obligation rapporte plus et vaut plus cher. »
>
> **Pourquoi c’est faux** : le coupon d’une obligation à taux fixe ne change pas ; quand les nouvelles obligations rapportent davantage, l’ancienne n’est attractive que si son prix baisse.
>
> **Le bon raisonnement** : le prix est la valeur actuelle des coupons et du nominal au taux de marché ; un taux d’actualisation plus élevé réduit cette valeur actuelle, donc le prix.
>
> **Astuce mémo** : taux en haut, prix en bas — c’est une balançoire.

------------------------------------------------------------------------

## 6 Séquence 6 — Sensibilité obligataire

> *Durée : 45 minutes*

> **NOTE:**
>
> Un trésorier hésite entre deux obligations de **1 000 €** à **5 ans**, évaluées au taux de marché de **5 %**. L’obligation Z ne verse rien pendant 5 ans, puis rembourse tout d’un coup. L’obligation K verse **80 € par an** (8 %) puis rend les 1 000 € à la fin. Les deux ont la même échéance affichée, mais avec K une partie de l’argent revient bien avant la cinquième année. Le trésorier sent que « 5 ans » ne décrit pas vraiment l’attente de la même façon pour les deux titres.
>
> **En moyenne, au bout de combien de temps récupère-t-on vraiment son argent avec chaque obligation, et laquelle est la plus exposée à une hausse des taux ?**

### 6.1 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

Pour l’obligation K, calculons la valeur actuelle de chaque flux à 5 %, puis la part (le « poids ») de chaque flux dans le prix, et enfin la date de chaque flux multipliée par son poids :

| Année \\t\\ | Flux  | Valeur actuelle à 5 % | Poids dans le prix | \\t\\ × poids |
|-------------|-------|-----------------------|--------------------|---------------|
| 1           | 80    | 76,19                 | 6,74 %             | 0,067         |
| 2           | 80    | 72,56                 | 6,42 %             | 0,128         |
| 3           | 80    | 69,11                 | 6,12 %             | 0,184         |
| 4           | 80    | 65,82                 | 5,83 %             | 0,233         |
| 5           | 1 080 | 846,21                | 74,89 %            | 3,745         |
| **Total**   |       | **1 129,88**          | **100 %**          | **4,36**      |

- Prix de K : **1 129,88 €** ; un quart de cette valeur revient avant l’année 5.
- En pondérant chaque date par son poids, la date moyenne de récupération est de **4,36 ans**.
- Pour Z, un seul flux de 1 000 € en année 5 : prix \\1\\000 / 1{,}05^5 = 783{,}53\\ €, poids de 100 % à \\t = 5\\, donc date moyenne de **5 ans** exactement.

**Réponse à la situation concrète :** avec K, on récupère en moyenne son argent au bout de **4,36 ans** ; avec Z, au bout de **5 ans**. Z, dont tout l’argent arrive le plus tard, est la plus exposée à une hausse des taux : pour +1 point, son prix baisse d’environ 4,63 %, contre 4,04 % pour K.

``` mermaid
xychart-beta
    title "Obligation K : VA des flux à 5 % — duration 4,36 ans = centre de gravité"
    x-axis [t1, t2, t3, t4, t5]
    y-axis "VA (€)" 0 --> 900
    bar [76, 73, 69, 66, 846]
```

Le diagramme représente la valeur actuelle à 5 % de chaque flux de K (76, 73, 69, 66 puis 846 €) : le point d’équilibre de ces « masses » sur la ligne du temps, leur centre de gravité, se situe à **4,36 ans**, c’est la duration de Macaulay.

> **TIP:**
>
> La date moyenne s’obtient toujours de la même façon : on actualise chaque flux \\CF_t\\ au taux \\r\\, on divise par le prix \\P_0\\ pour obtenir son poids, puis on fait la moyenne des dates \\t\\ pondérée par ces poids. C’est le « centre de gravité » des flux sur la ligne du temps. Les coupons tirent ce centre vers le présent ; sans coupon, il coïncide avec la maturité. Cette moyenne pondérée porte un nom : la duration de Macaulay.

### 6.2 A. Duration de Macaulay

> **NOTE:**
>
> La duration est la **durée de vie moyenne pondérée** des flux de l’obligation, pondérée par leurs valeurs actuelles :
>
> \\D_M = \frac{\displaystyle\sum\_{t=1}^{n} t \cdot \frac{CF_t}{(1+r)^t}}{P_0}\\
>
> **Lecture :** \\D_M\\ mesure la sensibilité économique de l’obligation. Plus la duration est longue, plus l’obligation est sensible aux variations de taux.

> **NOTE:**
>
> **Ce que calcule cette formule** : la date moyenne à laquelle l’investisseur récupère son argent, chaque date étant pondérée par la valeur actuelle du flux qu’elle apporte.
>
> **Rôle de chaque paramètre** :
>
> - `D_M` : la duration de Macaulay, exprimée en années.
> - `t` : la date de chaque flux sur la ligne du temps.
> - `CF_t` : le flux versé à la date `t` (coupon, puis coupon + nominal).
> - `r` : le taux de marché qui sert à actualiser chaque flux.
> - `n` : la date du dernier flux, c’est-à-dire la maturité.
> - `P_0` : le prix de l’obligation, qui transforme les valeurs actuelles en poids dont la somme fait 100 %.
>
> **Ce que signifie le résultat** : `D_M` est le centre de gravité des flux (4,36 ans pour K), toujours inférieur à la maturité dès qu’il y a des coupons.
>
> **Intuition directionnelle** : si les coupons `CF_t` augmentent, davantage d’argent revient tôt et la duration `D_M` diminue.

### 6.3 B. Duration modifiée

> **NOTE:**
>
> Le trésorier détient l’obligation K (coupon 80 €, 5 ans) au taux de marché de **5 %**. Son comité de risque lui demande de chiffrer la perte de valeur si les taux montent de **1 point**, puis de **3 points**. Un collègue propose une règle de trois : « si on perd environ 4 % pour 1 point, on perdra 12 % pour 3 points ». Le trésorier se demande si la relation entre taux et prix est vraiment aussi régulière.
>
> **La perte de valeur est-elle proportionnelle à la hausse des taux ?**

### 6.4 Exploration numérique

Recalculons exactement le prix de K (somme des flux actualisés) après chaque choc, et comparons-le à la règle de trois du collègue, fondée sur une sensibilité de **4,15 % par point** (la pente de la courbe prix-taux à 5 %, que la formule ci-dessous permet de calculer directement) :

| Choc de taux | Nouveau taux | Prix exact | Variation exacte | Règle de trois |
|--------------|--------------|------------|------------------|----------------|
| 0            | 5 %          | 1 129,88   | —                | —              |
| +1 point     | 6 %          | 1 084,25   | −4,04 %          | −4,15 %        |
| +3 points    | 8 %          | 1 000,00   | −11,50 %         | −12,45 %       |

- Pour +1 point, la règle de trois est presque exacte (écart de 0,11 point).
- Pour +3 points, elle surestime la perte de près d’un point (−12,45 % contre −11,50 %).

**Réponse à la situation concrète :** non, la perte n’est **pas proportionnelle**. Tripler le choc ne triple pas tout à fait la perte, car la courbe prix-taux s’aplatit quand les taux montent (convexité). La règle linéaire est fiable pour de petits chocs, trop pessimiste pour les grands.

``` mermaid
xychart-beta
    title "Obligation K : prix exact et approximation par la duration"
    x-axis "Taux de marché (%)" ["2", "3", "4", "5", "6", "7", "8", "9"]
    y-axis "Prix (€)" 900 --> 1300
    line [1283, 1229, 1178, 1130, 1084, 1041, 1000, 961]
    line [1271, 1224, 1177, 1130, 1083, 1036, 989, 942]
```

Le graphique trace, pour des taux de marché de 2 % à 9 %, le prix exact de K (première ligne, courbe) et l’approximation par la duration \\P_0 \times (1 - D^\* \times \Delta r)\\ autour de 5 % (seconde ligne, droite).

> **NOTE:**
>
> Les deux lignes se touchent à 5 % (1 130 €) : c’est le point où la droite de la duration est tangente à la courbe des prix. Partout ailleurs, la courbe exacte passe **au-dessus** de la droite, et l’écart grandit avec la taille du choc : 1 € à 6 %, mais 11 € à 8 % (1 000 € contre 989 €), soit la différence entre −11,50 % et −12,45 %. Cet écart, toujours favorable au porteur, c’est la **convexité**.

> **TIP:**
>
> Pour de petites variations, la perte en pourcentage est à peu près proportionnelle au choc : environ 4,15 % par point, soit la duration de K (4,36 ans) divisée par \\1 + r = 1{,}05\\. Cette pente se lit donc directement à partir de \\D_M\\ : c’est la duration modifiée. Mais c’est une tangente à une courbe : plus le choc est grand, plus la courbe s’en écarte.

> **TIP:**
>
> \\D^\* = \frac{D_M}{1 + r}\\
>
> **Approximation de la variation de prix :**
>
> \\\frac{\Delta P}{P} \approx -D^\* \cdot \Delta r\\
>
> **Lecture :** si \\D^\* = 4\\ et le taux augmente de 1 point de pourcentage (\\\Delta r = 0{,}01\\), le prix baisse d’environ \\4\\\\\\.

> **NOTE:**
>
> **Ce que calcule cette formule** : le pourcentage approximatif de valeur qu’une obligation perd, ou gagne, quand le taux de marché bouge un peu.
>
> **Rôle de chaque paramètre** :
>
> - `D*` : la duration modifiée, soit la perte en pourcentage pour une hausse de taux d’un point.
> - `D_M` : la duration de Macaulay, date moyenne de récupération des flux.
> - `r` : le taux de marché actuel, qui sert à convertir `D_M` en `D*`.
> - `ΔP / P` : la variation relative du prix de l’obligation.
> - `Δr` : la variation du taux de marché, exprimée en décimal (0,01 pour un point).
>
> **Ce que signifie le résultat** : avec `D*` = 4,15 pour K, une hausse d’un point coûte environ 4,15 % de la valeur du titre.
>
> **Intuition directionnelle** : si la duration `D*` augmente, la même hausse de taux `Δr` provoque une perte de valeur plus forte.

> **CAUTION:**
>
> Le prix est une fonction du taux : \\P(r) = \sum CF_t(1+r)^{-t}\\.
>
> Sa dérivée par rapport à \\r\\ :
>
> \\\frac{dP}{dr} = -\sum\_{t=1}^n t \cdot \frac{CF_t}{(1+r)^{t+1}} = -\frac{1}{1+r} \sum\_{t=1}^n t \cdot \frac{CF_t}{(1+r)^t} = -\frac{D_M \cdot P}{1+r} = -D^\* \cdot P\\
>
> D’où l’approximation linéaire : \\\Delta P \approx \frac{dP}{dr} \cdot \Delta r = -D^\* \cdot P \cdot \Delta r \quad \Rightarrow \quad \frac{\Delta P}{P} \approx -D^\* \cdot \Delta r\\

### 6.5 Exemple résolu — Duration d’une obligation au pair

> Obligation de nominal **1 000 €**, coupon **6 %** (60 € par an), maturité **3 ans**, taux de marché **6 %** (prix = 1 000 €).

| \\t\\     | \\CF_t\\ | \\CF_t/(1{,}06)^t\\ | \\t \cdot CF_t/(1{,}06)^t\\ |
|-----------|----------|---------------------|-----------------------------|
| 1         | 60       | 56,60               | 56,60                       |
| 2         | 60       | 53,40               | 106,80                      |
| 3         | 1 060    | 890,00              | 2 669,99                    |
| **Total** |          | **1 000,00**        | **2 833,39**                |

\\D_M = \frac{2\\833{,}39}{1\\000} \approx 2{,}83 \text{ ans} \qquad D^\* = \frac{2{,}83}{1{,}06} \approx 2{,}67\\

Pour une hausse de 0,5 point : \\\Delta P / P \approx -2{,}67 \times 0{,}005 \approx -1{,}34\\\\\\. Le recalcul exact au taux de 6,5 % donne un prix de 986,76 €, soit \\-1{,}32\\\\\\ : pour un petit choc, l’approximation est très bonne.

> **WARNING:**
>
> La relation prix-taux est **convexe** (non linéaire). La duration modifiée fournit une approximation *locale* (tangente) valable pour de petites variations de taux. Pour de grandes variations, la convexité doit être prise en compte — elle joue toujours en faveur de l’investisseur (le prix remonte plus vite qu’il ne baisse pour une même amplitude de variation de taux).

> **NOTE:**
>
> La duration est l’outil de mesure du **risque de taux** d’un portefeuille obligataire : elle indique de combien de pourcents sa valeur bouge pour un point de taux. **Si la duration s’allonge (maturité plus longue, coupons plus faibles), la perte pour une même hausse de taux augmente** : c’est pourquoi Z (duration 5 ans) perd plus que K (4,36 ans). Un trésorier qui anticipe une hausse des taux réduit la duration de son portefeuille ; pour les gros chocs, il complète la duration par la convexité ou recalcule les prix exactement.

> **WARNING:**
>
> **L’intuition piège** : « Une obligation à 5 ans a une duration de 5 ans, et la duration permet de calculer la perte pour n’importe quel choc de taux. »
>
> **Pourquoi c’est faux** : la duration est la date moyenne de récupération des flux pondérée par leurs valeurs actuelles — elle est inférieure à la maturité dès qu’il y a des coupons ; et l’approximation par la duration est une tangente, valable seulement pour de petites variations de taux.
>
> **Le bon raisonnement** : calculer la duration à partir des flux actualisés ; pour un choc important (plusieurs points), recalculer le prix exactement ou ajouter la correction de convexité.
>
> **Astuce mémo** : duration = centre de gravité des flux ; pour les grands chocs, pense convexité.

------------------------------------------------------------------------

## 7 Séquence 7 — Étude de cas : choisir un financement

> *Durée : 1 heure*

> **NOTE:**
>
> Une PME doit financer un équipement industriel de **600 000 €**. Trois établissements proposent :
>
> - **Banque A** : emprunt à annuités constantes, taux 3,8 %, durée 7 ans.
> - **Banque B** : amortissement constant, taux 3,5 %, durée 7 ans.
> - **Banque C** : prêt in fine, taux 3,2 %, durée 7 ans, mais frais initiaux de 6 000 €.

### 7.1 Travail demandé

Pour chaque financement :

1.  Calculez l’annuité (ou le flux) de la première et de la dernière échéance.
2.  Calculez le **coût total des intérêts** sur la durée.
3.  Pour la Banque C, calculez le **taux actuariel** (intégrant les frais).
4.  Comparez la **pression sur la trésorerie** en année 1 et en année 7.
5.  Identifiez les **risques** propres à chaque modalité.
6.  Rédigez une **recommandation** d’une page justifiant le choix retenu.

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

### 7.2 Étape 1 — Calculer les échéances et les intérêts (questions 1 et 2)

Pour chaque banque, dessinez la ligne du temps des 7 échéances, puis choisissez l’outil adapté : la formule de l’annuité constante (séquence 2) pour A, l’amortissement constant \\C_0 / n\\ plus les intérêts sur le capital restant dû (séquence 3) pour B, et des intérêts fixes \\C_0 \times i\\ avec le capital remboursé en année 7 (séquence 3) pour C.

### 7.3 Étape 2 — Mesurer le coût réel de l’offre C (question 3)

Les frais de 6 000 € réduisent le montant réellement reçu à 594 000 € sans réduire les remboursements : le taux affiché ne suffit plus. Cherchez le taux actuariel (séquence 4), qui égalise ce montant net et la valeur actuelle des coupons d’intérêts et du capital remboursé en fin de prêt.

### 7.4 Étape 3 — Comparer trésorerie et risques, puis recommander

Questions 4 à 6. Mettez côte à côte le décaissement de l’année 1 et celui de l’année 7 pour chaque offre, repérez le risque propre à chaque modalité (charge initiale, refinancement à l’échéance), puis confrontez-les au profil de trésorerie de la PME pour formuler la recommandation.

### 7.5 Éléments de correction

> **CAUTION:**
>
> **Banque A — Annuités constantes à 3,8 % sur 7 ans :**
>
> \\A = 600\\000 \times \frac{0{,}038}{1-(1{,}038)^{-7}} = 600\\000 \times \frac{0{,}038}{0{,}229773} \approx 99\\228 \text{ €/an}\\
>
> Coût total des intérêts : \\99\\228 \times 7 - 600\\000 \approx 94\\597\\ €
>
> **Banque B — Amortissement constant à 3,5 % sur 7 ans :**
>
> \\Am = 600\\000 / 7 \approx 85\\714\\ €
>
> Année 1 : \\A_1 = 85\\714 + 600\\000 \times 0{,}035 = 85\\714 + 21\\000 = 106\\714\\ €
>
> Année 7 : \\A_7 = 85\\714 + 85\\714 \times 0{,}035 \approx 88\\714\\ €
>
> Coût total des intérêts : \\\sum I_t = 0{,}035 \times 600\\000 \times (7+1)/2 = 84\\000\\ € (somme des intérêts d’une série arithmétique)
>
> **Banque C — In fine à 3,2 %, frais 6 000 € :**
>
> Flux annuels : \\600\\000 \times 0{,}032 = 19\\200\\ €
>
> Flux final : \\19\\200 + 600\\000 = 619\\200\\ €
>
> Montant net reçu : \\594\\000\\ €
>
> Taux actuariel \\r\\ tel que : \\594\\000 = 19\\200 \cdot \frac{1-(1+r)^{-7}}{r} + \frac{600\\000}{(1+r)^7}\\ → \\r \approx 3{,}36\\\\\\ (résolution numérique)
>
> Coût total des intérêts : \\19\\200 \times 7 = 134\\400\\ €, plus 6 000 € de frais.
>
> **Coût actuariel :** A et B n’ont pas de frais, leur taux actuariel est donc leur taux affiché (3,8 % et 3,5 %). Classement : **C (3,36 %) \< B (3,5 %) \< A (3,8 %)**. Les 134 400 € d’intérêts de C ne la rendent pas plus chère : ils reflètent seulement les 600 000 € conservés pendant 7 ans (voir l’erreur fréquente de la séquence 3).
>
> **Recommandation possible :**
>
> B domine A : le taux est plus bas et le capital est remboursé plus vite (84 000 € contre 94 600 € d’intérêts). La pression sur la trésorerie en année 1 est plus forte (~106 700 € contre ~99 200 €). Si la PME dispose de flux d’exploitation suffisants, B est la solution amortissable la plus économique. C a le coût actuariel le plus faible et la charge annuelle la plus légère (19 200 €). En contrepartie, elle concentre un risque de refinancement de 600 000 € en année 7. Elle ne se justifie que si la PME a une source de remboursement identifiée à 7 ans (cession d’actif planifiée, épargne dédiée).

> **IMPORTANT:**
>
> - **Si** les offres comportent des frais différents, **alors** comparez-les par leur taux actuariel, jamais par leur taux affiché.
> - **Si** la PME dégage dès l’année 1 des flux suffisants, **alors** l’amortissement constant minimise les intérêts payés.
> - **Si** la trésorerie des premières années est la contrainte principale, **alors** préférez des annuités constantes, dont la charge est plus faible au départ et stable.
> - **Si** une offre rembourse le capital en une fois (in fine), **alors** exigez une source de remboursement identifiée à l’échéance (cession, épargne dédiée) avant de la retenir.
> - **Si** les coûts réels sont proches, **alors** tranchez sur le profil de trésorerie et le risque de refinancement plutôt que sur quelques milliers d’euros d’intérêts.

------------------------------------------------------------------------

## 8 Exercices

> *Durée : 25 minutes en séance (niveaux 1 et 2) ; niveau 3 en travail personnel*

### 8.1 Niveau 1 — Application directe

**Exercice 1.1** — Calculez l’annuité d’un emprunt de **50 000 €** sur **4 ans** au taux annuel de **5 %**.

> **CAUTION:**
>
> \\A = 50\\000 \times \frac{0{,}05}{1-(1{,}05)^{-4}} = 50\\000 \times \frac{0{,}05}{0{,}17730} \approx 14\\101 \text{ €}\\

**Exercice 1.2** — Une obligation de nominal **1 000 €**, coupon annuel **40 €**, maturité **3 ans**, est évaluée à un taux de marché de **6 %**. Quel est son prix ? Est-elle en prime ou en décote ?

> **CAUTION:**
>
> \\P_0 = 40 \cdot \frac{1-(1{,}06)^{-3}}{0{,}06} + \frac{1\\000}{(1{,}06)^3} = 40 \times 2{,}6730 + 839{,}62 = 106{,}92 + 839{,}62 = 946{,}54 \text{ €}\\
>
> \\P_0 = 946{,}54 \< 1\\000\\ → **décote** (taux de marché 6 % \> taux facial 4 %).

------------------------------------------------------------------------

### 8.2 Niveau 2 — Problème contextualisé

**Exercice 2.1** — Un particulier contracte un prêt immobilier de **200 000 €** sur **20 ans** au taux mensuel équivalent à **2,4 % annuel**. Frais de garantie : **1 500 €** prélevés à l’origine.

1.  Calculez le taux mensuel équivalent.
2.  Calculez la mensualité constante.
3.  Calculez le taux actuariel mensuel puis annuel.

> **CAUTION:**
>
> **1. Taux mensuel équivalent :** \\i_m = (1{,}024)^{1/12} - 1 \approx 0{,}1980\\\\\\
>
> **2. Mensualité (\\n = 240\\ mois) :** \\A = 200\\000 \times \frac{0{,}001980}{1-(1{,}001980)^{-240}} \approx 200\\000 \times 0{,}005238 \approx 1\\047{,}6 \text{ €/mois}\\
>
> **3. Taux actuariel :**
>
> Montant net reçu : \\198\\500\\ €
>
> On cherche \\r_m\\ tel que \\198\\500 = 1\\047{,}6 \times (1-(1+r_m)^{-240})/r_m\\
>
> → \\r_m \approx 0{,}2046\\\\\\ mensuel → \\r_a = (1{,}002046)^{12} - 1 \approx 2{,}48\\\\\\ annuel
>
> Le TAEG réel est légèrement supérieur au taux affiché.

------------------------------------------------------------------------

### 8.3 Niveau 3 — Étude de cas

**Cas — Analyse obligataire**

Un gestionnaire de portefeuille détient une obligation de nominal **5 000 €**, taux facial **3 %**, maturité **8 ans**, achetée au pair (taux de marché = 3 %). Les taux remontent brusquement de **+150 points de base** (à 4,5 %).

1.  Calculez le nouveau prix de l’obligation.
2.  Calculez la duration de Macaulay (vous pouvez supposer que la duration d’une obligation au pair de maturité \\n\\ ans, taux \\i\\, est approchée par \\D_M \approx (1+i)/i \cdot (1-(1+i)^{-n})\\ — sinon, calculez-la explicitement).
3.  Estimez la variation de prix par la duration modifiée et comparez à la variation réelle.
4.  Que concluez-vous sur la convexité ?

> **CAUTION:**
>
> **1. Nouveau prix à 4,5 % :** \\P\_{\text{nouveau}} = 150 \cdot \frac{1-(1{,}045)^{-8}}{0{,}045} + \frac{5\\000}{(1{,}045)^8}\\ \\= 150 \times 6{,}5959 + 5\\000 \times 0{,}70319 = 989{,}38 + 3\\515{,}93 = 4\\505{,}31 \text{ €}\\
>
> Variation réelle : \\4\\505{,}31 - 5\\000 = -494{,}69\\ € (soit \\-9{,}89\\\\\\)
>
> **2. Duration de Macaulay (calcul explicite) :**
>
> Pour une obligation au pair (\\r\\ = taux facial = 3 %, \\C = 150\\ €, \\N = 5\\000\\, \\P_0 = 5\\000\\) :
>
> \\D_M = \frac{1}{5\\000} \left\[\sum\_{t=1}^{8} t \cdot \frac{150}{(1{,}03)^t} + 8 \cdot \frac{5\\000}{(1{,}03)^8}\right\]\\
>
> Calcul numérique → \\D_M \approx 7{,}23\\ ans (la formule approchée \\1{,}03/0{,}03 \times (1-1{,}03^{-8})\\ donne la même valeur : elle est exacte pour une obligation au pair)
>
> **3. Estimation par la duration modifiée :**
>
> \\D^\* = \frac{7{,}23}{1{,}03} \approx 7{,}02\\
>
> \\\frac{\Delta P}{P} \approx -7{,}02 \times 0{,}015 = -10{,}53\\\\\\
>
> Variation estimée : \\-10{,}53\\\\ \times 5\\000 \approx -526\\ €
>
> **4. Conclusion sur la convexité :**
>
> La duration surestime la baisse de prix (\\-526\\ € estimés vs \\-495\\ € réels). L’écart (\\\approx 32\\ €) est dû à la convexité positive de la courbe prix-taux : la relation réelle est plus douce que la tangente linéaire, toujours en faveur de l’investisseur.

## Citation

BibTeX citation:

``` quarto-appendix-bibtex
@online{gilles,
  author = {Gilles, Guillaume},
  title = {2️⃣ {Emprunts} Et Obligations},
  url = {https://ggilles.dev/teaching/mathematical-finance/emprunts-obligations.html},
  langid = {en},
  abstract = {**À la fin de cette journée, vous serez capables de :** -
    construire un tableau d’amortissement à annuités constantes ou à
    amortissement constant\,; - distinguer intérêt, amortissement et
    annuité à chaque échéance\,; - comparer plusieurs modalités de
    remboursement sur les critères coût total, trésorerie et risque\,; -
    calculer le taux actuariel d’un emprunt intégrant des frais\,; -
    valoriser une obligation à taux fixe\,; - mesurer la sensibilité du
    prix d’une obligation aux variations de taux (duration de Macaulay,
    duration modifiée).}
}
```

For attribution, please cite this work as:

Gilles, Guillaume. n.d. “2️⃣ Emprunts Et Obligations.” <https://ggilles.dev/teaching/mathematical-finance/emprunts-obligations.html>.
