## 1 Construction des flux de trésorerie

### 1.1 Intuition économique

Une décision d’investissement se fonde sur les **flux de trésorerie différentiels**, c’est à dire les encaissements et décaissements *supplémentaires* générés par le projet et **non** sur le résultat comptable.

Les amortissements comptables sont une charge non décaissée, ils réduisent donc le résultat mais ne constituent pas une sortie de trésorerie. Aussi, seuls les flux réels comptent pour la décision financière.

### 1.2 Représentation (ligne du temps)

``` mermaid
flowchart LR
    t0["t = 0<br/>−I₀<br/>(investissement)"]
    t1["t = 1<br/>CF₁<br/>(flux d'exploitation)"]
    t2["t = 2<br/>CF₂"]
    tn["t = n<br/>CFₙ + VR − ΔBFR<br/>(flux terminal)"]
    t0 --> t1
    t1 --> t2
    t2 -.-> tn
```

### 1.3 Flux initial (\\t = 0\\)

Le flux initial peut comprendre :

- **prix d’acquisition** de l’actif ;
- **frais d’installation** et de mise en service ;
- **coûts de formation** directement liés au projet ;
- **produit de cession** d’un ancien équipement remplacé (entrée) ;
- **variation initiale du BFR** (besoin en fonds de roulement) ;
- **conséquences fiscales** éventuelles de la cession.

\\ I_0 = \text{Prix d'achat} + \text{Frais} - \text{Produit de cession} + \Delta BFR_0 \\

### 1.4 Flux d’exploitation (\\1 \leq t \leq n\\)

Les flux d’exploitation sont les flux générés (la trésorerie réellement encaissée) par le projet au cours de l’année, une fois l’impôt payé et les besoins d’exploitation financés.

#### Présentation simplifiée

En apartant du résultat net, on ajoute les dotations aux amortissements car elles ont été déduites fiscalement sans générer de sortie de trésorerie (réintégration d’une charge non décaissée).

\\ CF_t = \text{Résultat d'exploitation après impôt} + \text{Dotation aux amortissements} \\

Avec :

- `CF_t` : flux de trésorerie d’exploitation de l’année `t`, la quantité que l’on actualisera ensuite.
- `Résultat d'exploitation après impôt` : le bénéfice comptable que le projet ajoute, impôt déduit.
- `Dotation aux amortissements` : charge comptable sans sortie d’argent, que l’on rajoute pour revenir à la trésorerie.

#### Présentation à partir de l’EBE

\\ CF_t = EBE - \text{Impôt théorique sur l'EBE} - \Delta BFR_t - \text{Investissements complémentaires} \\

Avec :

- `EBE` : excédent brut d’exploitation, c’est-à-dire les recettes moins les charges décaissées, avant impôt et amortissements.
- `Impôt théorique sur l'EBE` : impôt que le projet fait payer, calculé comme si l’EBE était imposé directement.
- `ΔBFR_t` : argent supplémentaire immobilisé cette année-là dans les stocks et les créances clients (une hausse est une sortie).
- `Investissements complémentaires` : dépenses d’équipement engagées en cours de projet, qui sortent de la trésorerie.

Un `CF_t` positif est de l’argent réellement disponible cette année-là pour rembourser la mise et rémunérer les financeurs.

Si l’EBE augmente, le flux augmente, alors que si le BFR ou l’impôt augmente, le flux diminue, les amortissements ne jouant que par l’économie d’impôt qu’ils procurent.

### 1.5 Flux terminal (\\t = n\\)

Il comprend éventuellement :

- **valeur résiduelle** de l’actif (valeur de revente nette) ;
- **imposition sur la plus-value** de cession ;
- **récupération du BFR** (le BFR immobilisé est libéré en fin de projet) ;
- **coûts de fermeture** ou de remise en état du site.

### 1.6 Pièges classiques et erreurs fréquentes dans la construction des flux

1.  **Amortissements en sortie** : les dotations ne sont pas des décaissements. Ne jamais les inclure comme flux négatif.
2.  **BFR oublié** : toute hausse d’activité génère un besoin supplémentaire en stocks et créances, c’est une sortie de trésorerie au démarrage.
3.  **Double comptage de l’investissement** : ne pas inclure les intérêts de la dette dans les flux si le taux d’actualisation reflète déjà le coût du financement (CMPC).
4.  **Valeur résiduelle omise** : en fin de projet, l’actif a souvent encore une valeur et l’ignorer sous-estime la rentabilité.
5.  **Coûts irrécupérables** (sunk costs) : les coûts déjà engagés et non récupérables ne doivent *jamais* apparaître dans les flux futurs.

## 2 Valeur actuelle nette (VAN)

### 2.1 Situation concrète

Un atelier de menuiserie envisage d’acheter une machine à commande numérique à **50 000 €**.

- Grâce aux gains de productivité, elle dégagerait **15 000 € de trésorerie supplémentaire par an** pendant **5 ans**, puis n’aurait plus de valeur.
- Les associés exigent au moins **8 % par an** sur l’argent qu’ils immobilisent, car c’est ce qu’ils obtiendraient ailleurs pour un risque comparable.
- Le comptable fait remarquer que 5 × 15 000 € = 75 000 €, bien plus que 50 000 €. Mais ces 75 000 € arrivent au fil des années, alors que les 50 000 € sortent aujourd’hui.

**Faut-il acheter cette machine ?**

### 2.2 Exploration numérique

Ramenons chaque flux de 15 000 € à sa valeur d’aujourd’hui : un euro reçu dans \\t\\ années vaut aujourd’hui \\1/1{,}08^t\\ euro, puisque les associés pourraient le faire fructifier à 8 % par an ailleurs.

| Année \\t\\ | Flux         | Facteur \\1/1{,}08^t\\ | Valeur d’aujourd’hui |
|-------------|--------------|------------------------|----------------------|
| 1           | 15 000 €     | 0,9259                 | 13 888,89 €          |
| 2           | 15 000 €     | 0,8573                 | 12 860,08 €          |
| 3           | 15 000 €     | 0,7938                 | 11 907,48 €          |
| 4           | 15 000 €     | 0,7350                 | 11 025,45 €          |
| 5           | 15 000 €     | 0,6806                 | 10 208,75 €          |
| **Total**   | **75 000 €** |                        | **59 890,65 €**      |

Les 75 000 € « comptables » ne valent que 59 890,65 € aujourd’hui. On les compare aux 50 000 € décaissés maintenant :

\\ 59\\890{,}65 - 50\\000 = 9\\890{,}65 \text{ €} \\

**Réponse :** oui, il faut acheter la machine. Elle rembourse les 50 000 €, rémunère les associés à 8 % par an, et dégage en plus près de 9 900 € exprimés en euros d’aujourd’hui.

### 2.3 Formule et règle de décision

Nous avons fait trois gestes :

1.  **diviser** chaque flux par \\1{,}08\\ élevé à sa date,
2.  **additionner** les valeurs obtenues,
3.  **retrancher** la mise initiale.

Rien ne dépend du fait que les flux soient égaux ou qu’il y en ait cinq : notons \\CF_t\\ le flux de l’année \\t\\, \\k\\ le taux exigé, \\n\\ la durée et \\I_0\\ l’investissement, et le calcul devient une formule générale.

\\ VAN = -I_0 + \sum\_{t=1}^{n} \frac{CF_t}{(1+k)^t} \\

Avec: - `VAN` : enrichissement net des apporteurs de capitaux, mesuré en euros d’aujourd’hui. - `I_0` : investissement initial décaissé aujourd’hui, compté en négatif. - `CF_t` : flux de trésorerie net attendu à la fin de l’année `t`. - `k` : \\k\\ est le **taux d’actualisation**, le rendement minimal exigé par ceux qui financent le projet. - `t` : date du flux en années, qui fixe combien de fois on l’actualise. - `n` : durée de vie du projet, donc nombre de flux futurs additionnés.

**Ce que calcule cette formule** : Cette formule calcule la valeur nette créée aujourd’hui par le projet, c’est-à-dire ce que rapportent ses flux futurs ramenés en euros d’aujourd’hui, moins ce qu’il coûte maintenant.

#### Règle de décision

| Résultat     | Interprétation                                    | Décision    |
|--------------|---------------------------------------------------|-------------|
| \\VAN \> 0\\ | Le projet crée de la valeur au-delà du taux exigé | Accepter    |
| \\VAN = 0\\  | Le projet rémunère exactement au taux exigé       | Indifférent |
| \\VAN \< 0\\ | Le projet ne couvre pas le rendement exigé        | Rejeter     |

Une VAN positive signifie que le projet rembourse la mise, rémunère les capitaux au taux exigé et laisse en plus un surplus, alors qu’une VAN négative signifie qu’il détruit de la valeur.

#### Démonstration interactive — Deux leviers de la VAN

Si le taux k augmente, chaque flux futur est divisé par un nombre plus grand et la VAN diminue, alors que si les flux `CF_t` augmentent, la VAN augmente.

``` js
dir_I0 = 50000
dir_CF = 15000
dir_n = 5

dir_van = (k, mult) => -dir_I0 + dir_CF * mult * (1 - Math.pow(1 + k, -dir_n)) / k

dir_eur = x => {
  const r = Math.round(Math.abs(x)).toString().replace(/\B(?=(\d{3})+(?!\d))/g, " ");
  return (x < 0 && Math.round(Math.abs(x)) !== 0 ? "−" : "") + r + " €";
}
```

``` js
viewof dir_k = Inputs.range([0, 30], {value: 8, step: 0.5, label: "Taux d'actualisation k (%)"})
viewof dir_mult = Inputs.range([50, 150], {value: 100, step: 1, label: "Niveau des flux CF (% du cas central)"})
```

``` js
{
  const k = dir_k / 100;
  const mult = dir_mult / 100;
  const v = dir_van(k, mult);
  const verdict = v >= 0 ? "crée de la valeur" : "détruit de la valeur";
  return html`<div style="border-left:3px solid steelblue; padding:10px 14px; margin:8px 0; font-family:'IBM Plex Sans'; font-size:0.9em;">
    Machine à 50 000 €, flux de base 15 000 €/an × ${dir_mult} %, 5 ans<br>
    VAN à k = ${dir_k.toFixed(1)} % = <b>${dir_eur(v)}</b> (${verdict})
  </div>`;
}
```

``` js
{
  const k = dir_k / 100;
  const mult = dir_mult / 100;

  // Panneau bleu : VAN(k) décroissante
  const ptsK = Array.from({length: 121}, (_, i) => ({
    x: i * 0.25,
    v: dir_van(i * 0.0025, mult)
  }));
  const plotK = Plot.plot({
    width: 500, height: 400,
    marginLeft: 60,
    style: {background: "transparent", color: "currentColor"},
    x: {label: "Taux k (%)", domain: [0, 30]},
    y: {label: "VAN (€)", grid: true},
    title: "Hausse k et baise de la VAN",
    marks: [
      Plot.ruleY([0], {stroke: "gray"}),
      Plot.line(ptsK, {x: "x", y: "v", stroke: "steelblue", strokeWidth: 2.5}),
      Plot.dot([{x: dir_k, y: dir_van(k, mult)}], {x: "x", y: "y", r: 7, fill: "steelblue", stroke: "white", strokeWidth: 1.5}),
      Plot.text([{x: dir_k, y: dir_van(k, mult)}], {
        x: "x", y: "y",
        text: () => dir_eur(dir_van(k, mult)),
        dy: -14, fontSize: 11, fontWeight: "bold", fill: "steelblue"
      })
    ]
  });

  // Panneau vert : VAN(flux) croissante
  const ptsCF = Array.from({length: 101}, (_, i) => ({
    x: 50 + i,
    v: dir_van(k, (50 + i) / 100)
  }));
  const plotCF = Plot.plot({
    width: 500, height: 400,
    marginLeft: 60,
    style: {background: "transparent", color: "currentColor"},
    x: {label: "Flux CF (% du cas central)", domain: [50, 150]},
    y: {label: "VAN (€)", grid: true},
    title: "Hausse du cashflow et hausse de la VAN",
    marks: [
      Plot.ruleY([0], {stroke: "gray"}),
      Plot.line(ptsCF, {x: "x", y: "v", stroke: "darkgreen", strokeWidth: 2.5}),
      Plot.dot([{x: dir_mult, y: dir_van(k, mult)}], {x: "x", y: "y", r: 7, fill: "darkgreen", stroke: "white", strokeWidth: 1.5}),
      Plot.text([{x: dir_mult, y: dir_van(k, mult)}], {
        x: "x", y: "y",
        text: () => dir_eur(dir_van(k, mult)),
        dy: -14, fontSize: 11, fontWeight: "bold", fill: "darkgreen"
      })
    ]
  });

  return html`<div style="display:flex; gap:20px; flex-wrap:wrap; justify-content:center;">
    <div>${plotK}</div>
    <div>${plotCF}</div>
  </div>`;
}
```

Le panneau bleu, à gauche, représente une VAN telle qu’une fonction **décroissante** du taux \\k\\. Plus on exige un rendement élevé, moins les flux futurs pèsent aujourd’hui. Le point se déplace le long de la courbe quand vous bougez le curseur \\k\\.

Alors que le panneau vert, à droite, représente une VAN telle qu’une fonction **croissante** du niveau des flux. Plus le projet génère de trésorerie chaque année, plus il crée de valeur.

Les deux panneaux réagissent **simultanément** aux deux curseurs : la VAN dépend des deux variables en même temps.

> **IMPORTANT:**
>
> La **valeur actuelle nette** d’un projet est la différence entre la somme des flux de trésorerie futurs actualisés au taux exigé \\k\\ et l’investissement initial \\I_0\\. Elle mesure, en euros d’aujourd’hui, la richesse créée au-delà de la rémunération minimale des capitaux engagés.

### 2.4 Exemple résolu

Une imprimerie étudie une presse à **30 000 €** qui rapporterait **10 000 €**, **12 000 €** puis **14 000 €** sur 3 ans ; le taux exigé est \\k = 10\\\\\\.

\\VAN = -30\\000 + \frac{10\\000}{1{,}10} + \frac{12\\000}{1{,}10^2} + \frac{14\\000}{1{,}10^3}\\

\\VAN = -30\\000 + 9\\090{,}91 + 9\\917{,}36 + 10\\518{,}41 = -473{,}33 \text{ €}\\

La somme brute des flux (36 000 €) dépasse la mise, mais une fois actualisés ils ne valent que 29 526,67 € : \\VAN \< 0\\, on **rejette** la presse.

> **NOTE:**
>
> Une \\VAN = 120\\000\\ € signifie que le projet :
>
> 1.  **rembourse** l’investissement initial \\I_0\\ ;
> 2.  **rémunère** les capitaux engagés au taux \\k\\ sur toute la durée ;
> 3.  **crée un surplus** de 120 000 € (exprimé en valeur d’aujourd’hui).
>
> Ce surplus enrichit les actionnaires : c’est la création de valeur.
>
> Pour la machine de l’atelier, \\VAN = 9\\890{,}65\\ € : les associés sont plus riches de ce montant s’ils investissent. **Si le taux exigé \\k\\ augmente, la VAN diminue** (à 12 %, elle tombe à environ 4 072 €) ; **si les flux annuels baissent, la VAN baisse aussi**. Tant qu’elle reste positive, la décision d’investir est justifiée.

> **CAUTION:**
>
> Supposons que le projet est financé entièrement par fonds propres au coût \\k\\. Les actionnaires investissent \\I_0\\ et reçoivent \\CF_t\\ chaque année. La VAN est exactement la valeur présente de leur enrichissement *au-delà* de ce qu’ils auraient obtenu en plaçant \\I_0\\ au taux \\k\\ :
>
> \\VAN = \underbrace{-I_0}\_{\text{mise initiale}} + \underbrace{\sum \frac{CF_t}{(1+k)^t}}\_{\text{VA des flux reçus}}\\
>
> Si \\VAN \> 0\\, le projet rapporte *plus* que l’alternative de placement au taux \\k\\ — il crée de la valeur nette.

> **WARNING:**
>
> **L’intuition piège** : « La machine rapporte 5 × 15 000 = 75 000 € pour 50 000 € investis : elle est rentable, inutile de calculer davantage. »
>
> **Pourquoi c’est faux** : on additionne des euros reçus à des dates différentes comme s’ils valaient tous autant que les 50 000 € dépensés aujourd’hui, ce qui ignore le rendement exigé par les associés.
>
> **Le bon raisonnement** : actualiser chaque flux au coût du capital, puis comparer la somme obtenue à l’investissement ; c’est le signe de la VAN qui tranche.
>
> **Astuce mémo** : un euro de demain n’est pas un euro d’aujourd’hui — actualise d’abord.

### 2.5 Indice de profitabilité

> **NOTE:**
>
> \\IP = \frac{\text{VA des flux futurs}}{I_0} = 1 + \frac{VAN}{I_0}\\
>
> **Lecture :** l’IP mesure la valeur créée *par euro investi*. Il est utile quand le budget d’investissement est contraint et qu’il faut hiérarchiser des projets de tailles différentes.
>
> > **WARNING:**
> >
> > L’IP peut classer les projets différemment de la VAN. Pour des projets mutuellement exclusifs, c’est la **VAN absolue** qui prime, car elle mesure l’enrichissement total — pas la rentabilité par euro.

> **NOTE:**
>
> **Ce que calcule cette formule** : elle mesure combien d’euros d’aujourd’hui le projet restitue pour chaque euro investi.
>
> **Rôle de chaque paramètre** :
>
> - `IP` : indice de profitabilité, un nombre sans unité comparé à 1.
> - `VA des flux futurs` : somme des flux futurs actualisés au taux exigé, c’est-à-dire ce que le projet rapporte en euros d’aujourd’hui.
> - `I_0` : investissement initial, qui sert de base de comparaison.
> - `VAN` : valeur nette créée, que l’on rapporte à la mise dans la seconde écriture.
>
> **Ce que signifie le résultat** : un IP supérieur à 1 indique que chaque euro investi crée de la valeur (un IP de 1,20 signifie 20 centimes créés par euro), un IP inférieur à 1 qu’il en détruit.
>
> **Intuition directionnelle** : à VAN égale, plus l’investissement est petit, plus l’IP est élevé, ce qui explique qu’il favorise les petits projets quand le budget est limité.

## 3 Taux de rentabilité interne (TRI)

> **NOTE:**
>
> Reprenons la machine de l’atelier : **50 000 €** investis aujourd’hui, **15 000 € par an** pendant **5 ans**. Les associés ne sont pas d’accord sur le rendement à exiger : l’un parle de 8 %, l’autre de 12 %, et la banque pourrait prêter à 10 %. Plutôt que de trancher ce débat, la gérante pose la question autrement : quel est le rendement que la machine produit elle-même ? Si ce rendement dépasse le taux exigé, peu importe qui a raison.
>
> **Jusqu’à quel taux exigé le projet reste-t-il intéressant ?**

### 3.1 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

Recalculons la VAN de la machine (même tableau qu’en Séquence 2) pour plusieurs taux exigés :

| Taux exigé | VA des 5 flux de 15 000 € | VAN          |
|------------|---------------------------|--------------|
| 8 %        | 59 891 €                  | **+9 891 €** |
| 12 %       | 54 072 €                  | **+4 072 €** |
| 16 %       | 49 114 €                  | **−886 €**   |
| 20 %       | 44 859 €                  | **−5 141 €** |

La VAN diminue quand le taux monte et change de signe entre 12 % et 16 %. Une interpolation linéaire entre ces deux points donne :

\\12\\\\ + 4\\\\ \times \frac{4\\072}{4\\072 + 886} \approx 15{,}3\\\\\\

Le calcul exact (par essais successifs ou avec un tableur) donne **15,24 %**.

**Réponse :** le projet reste intéressant tant que le taux exigé est inférieur à environ 15,2 % — que les associés retiennent 8 %, 10 % ou 12 %, la machine doit être achetée.

> **TIP:**
>
> La VAN est une fonction **décroissante** du taux : plus on exige, moins les flux futurs pèsent aujourd’hui. Il existe donc un taux unique, ici 15,24 %, pour lequel les flux actualisés couvrent exactement la mise : la VAN y vaut zéro. Ce taux ne dépend que des flux du projet, pas de l’opinion des associés — c’est le rendement « interne » de la machine.

### 3.2 Définition

> **NOTE:**
>
> Le TRI est le taux \\r\\ qui **annule la VAN** :
>
> \\0 = -I_0 + \sum\_{t=1}^{n} \frac{CF_t}{(1+r)^t}\\
>
> **Règle de décision :** le projet est acceptable si \\TRI \> k\\ (taux exigé).

> **NOTE:**
>
> **Ce que calcule cette formule** : elle cherche le taux d’actualisation pour lequel les flux futurs actualisés couvrent exactement l’investissement, c’est-à-dire le rendement propre du projet.
>
> **Rôle de chaque paramètre** :
>
> - `r` : l’inconnue, le taux qui annule la VAN, appelé TRI.
> - `I_0` : investissement initial décaissé aujourd’hui.
> - `CF_t` : flux de trésorerie net attendu à la fin de l’année `t`.
> - `t` : date du flux en années.
> - `n` : durée de vie du projet.
> - `k` : taux exigé par les financeurs, auquel on compare le TRI pour décider.
>
> **Ce que signifie le résultat** : le TRI est le taux exigé maximal que le projet peut supporter, donc un TRI supérieur à `k` signifie que le projet rapporte plus que ce que demandent les financeurs.
>
> **Intuition directionnelle** : si les flux `CF_t` augmentent ou arrivent plus tôt, le TRI augmente, alors qu’un changement du taux exigé `k` ne modifie pas le TRI mais seulement la marge qui les sépare.

### 3.3 Exemple résolu

Un food-truck coûte **10 000 €** et rapporte **6 000 € par an pendant 2 ans**. On cherche \\r\\ tel que :

\\0 = -10\\000 + \frac{6\\000}{1+r} + \frac{6\\000}{(1+r)^2}\\

- À \\r = 12\\\\\\ : \\VAN = +140{,}31\\ € ;
- À \\r = 14\\\\\\ : \\VAN = -120{,}04\\ €.

Par interpolation :

\\TRI \approx 12\\\\ + 2\\\\ \times \frac{140{,}31}{140{,}31 + 120{,}04} \approx 13{,}08\\\\\\

(la résolution exacte donne \\13{,}07\\\\\\). Si le taux exigé est de 10 %, \\TRI \> k\\ : le projet est acceptable.

> **NOTE:**
>
> Le TRI de 15,24 % est le **taux exigé maximal** que la machine peut supporter : l’écart avec le taux retenu (8 %) est une marge de sécurité de plus de 7 points. **Si le taux exigé monte, la VAN baisse mais le TRI ne bouge pas** ; **si les flux annuels baissent, le TRI baisse**, et la marge de sécurité se réduit. Pour décider, on compare le TRI au taux exigé : au-dessus, on investit ; en dessous, on renonce.

### 3.4 Limites du TRI

> **IMPORTANT:**
>
> **1. Plusieurs TRI possibles**
>
> Si les flux changent de signe plus d’une fois (ex. : flux positifs puis négatifs en fin de projet — coûts de démantèlement), l’équation peut avoir plusieurs solutions. Le TRI n’est plus unique ni interprétable.
>
> **2. Absence de TRI**
>
> Certains profils de flux ne permettent pas de trouver un taux qui annule la VAN (ex. : projet avec VAN \> 0 pour tout taux positif).
>
> **3. Conflit VAN / TRI pour projets mutuellement exclusifs**
>
> Deux projets peuvent être classés différemment selon le critère retenu :
>
> | Projet | VAN à 10 % | TRI  |
> |--------|------------|------|
> | A      | 80 000 €   | 25 % |
> | B      | 120 000 €  | 18 % |
>
> La VAN choisit B (enrichissement absolu supérieur) ; le TRI choisit A (rendement relatif supérieur). Pour des projets de tailles ou durées différentes, ce conflit est fréquent.
>
> **4. Hypothèse de réinvestissement**
>
> Le TRI suppose implicitement que les flux intermédiaires sont réinvestis au taux \\r\\ lui-même — hypothèse souvent irréaliste si \\r\\ est élevé. La VAN suppose implicitement un réinvestissement au taux \\k\\, ce qui est plus réaliste (coût d’opportunité).

> **IMPORTANT:**
>
> En cas de contradiction entre VAN et TRI pour des projets **mutuellement exclusifs**, la **VAN est le critère prioritaire** : elle mesure directement l’enrichissement en valeur absolue, ce qui est l’objectif de la firme.

> **WARNING:**
>
> **L’intuition piège** : « Le TRI est le rendement du projet, donc si le TRI dépasse le taux exigé, le projet est bon — pas besoin de regarder la VAN. »
>
> **Pourquoi c’est faux** : le TRI suppose que les flux sont réinvestis au TRI lui-même, ce qui est rarement réaliste, et il peut classer à tort deux projets de tailles différentes ; la VAN actualise au coût du capital, qui reflète le vrai coût d’opportunité.
>
> **Le bon raisonnement** : décider sur la VAN ; le TRI est un indicateur complémentaire, pas un substitut, et en cas de conflit entre projets mutuellement exclusifs, la VAN tranche.
>
> **Astuce mémo** : VAN pour décider, TRI pour communiquer.

### 3.5 Démonstration interactive — VAN et TRI

\<\<\<\<\<\<\< HEAD

``` shinylive-python
#| standalone: true
#| components: [viewer]
#| viewerHeight: 500
=======
```{ojs}
//| echo: false
tri_I0 = 10000
tri_flux = [3000, 3500, 4000, 4000, 3000]
>>>>>>> main

tri_eur = x => {
  const r = Math.round(Math.abs(x)).toString().replace(/\B(?=(\d{3})+(?!\d))/g, "\u202f");
  return (x < 0 && Math.round(Math.abs(x)) !== 0 ? "\u2212" : "") + r + " €";
}

tri_van = k => -tri_I0 + tri_flux.reduce((s, cf, i) => s + cf / Math.pow(1 + k, i + 1), 0)

// Bissection : VAN(lo) > 0 > VAN(hi) ; on coupe l'intervalle en deux
// jusqu'à encadrer le taux qui annule la VAN (pas de formule fermée).
tri_taux = {
  let lo = 0.0, hi = 1.0;
  for (let i = 0; i < 200; i++) {
    const mid = (lo + hi) / 2;
    if (tri_van(mid) > 0) lo = mid; else hi = mid;
    if (hi - lo < 1e-10) break;
  }
  return (lo + hi) / 2;
}
```

**Profil VAN(k)** — I0 = 10 000 €, flux 3 000 / 3 500 / 4 000 / 4 000 / 3 000 €

``` js
viewof tri_kpct = Inputs.range([0, 50], {
  value: 10, step: 0.5, label: "Taux d'actualisation k (%)"
})
```

``` js
{
  const k = tri_kpct / 100;
  const v = tri_van(k);
  const verdict = v >= 0 ? "projet acceptable" : "projet rejeté";
  return html`<div style="border-left:3px solid steelblue; padding:10px 14px; margin:8px 0; font-family:monospace; font-size:0.9em;">
    VAN à ${tri_kpct.toFixed(1)} % = <b>${tri_eur(v)}</b> (${verdict})<br>
    TRI (bissection) ≈ <b>${(tri_taux * 100).toFixed(2)} %</b>
    — contrôle : VAN(TRI) = ${tri_eur(Math.round(tri_van(tri_taux)))}
  </div>`;
}
```

``` js
{
  const k = tri_kpct / 100;
  const pts = Array.from({length: 101}, (_, i) => ({x: i * 0.5, v: tri_van(i * 0.005)}));
  const lblTri = `TRI ≈ ${(tri_taux * 100).toFixed(2)} % (VAN = 0)`;
  const lblK = `k = ${tri_kpct.toFixed(1)} %`;
  return Plot.plot({
    width: 700,
    height: 340,
    marginLeft: 60,
    style: {background: "transparent", color: "currentColor"},
    x: {label: "Taux d'actualisation k (%)"},
    y: {label: "VAN (€)", grid: true},
    color: {
      legend: true,
      domain: ["VAN(k)", lblTri, lblK],
      range: ["steelblue", "tomato", "gold"]
    },
    title: "Le TRI est l'abscisse où la courbe coupe l'axe",
    marks: [
      Plot.areaY(pts, {x: "x", y1: 0, y2: d => Math.max(d.v, 0), fill: "steelblue", fillOpacity: 0.15}),
      Plot.ruleY([0], {stroke: "gray"}),
      Plot.line(pts, {x: "x", y: "v", stroke: "steelblue", strokeWidth: 2}),
      Plot.ruleX([tri_taux * 100], {stroke: "tomato", strokeDasharray: "4,3"}),
      Plot.dot([{x: tri_taux * 100, y: 0}], {x: "x", y: "y", r: 6, fill: "tomato"}),
      Plot.dot([{x: tri_kpct, y: tri_van(k)}], {x: "x", y: "y", r: 5, fill: "gold"}),
      // Points fictifs hors champ pour alimenter la légende
      Plot.dot([{c: "VAN(k)"}, {c: lblTri}, {c: lblK}], {x: () => NaN, y: () => NaN, fill: "c"})
    ]
  });
}
```

> **NOTE:**
>
> - La **courbe bleue** montre \\VAN(k)\\ : décroissante (un taux plus élevé pénalise les flux futurs). C’est le **profil de VAN** du projet.
> - Le **point rouge** marque le TRI : c’est l’**abscisse où la courbe coupe l’axe horizontal**, le taux auquel \\VAN = 0\\ (ici environ 21,68 %).
> - Le **point jaune** marque la VAN au taux choisi par le curseur.
> - La zone ombrée au-dessus de la ligne grise (\\VAN \> 0\\) correspond aux taux exigés pour lesquels le projet est acceptable : tous ceux inférieurs au TRI.
> - Choix technique (T-IV) : OJS, car le TRI se calcule par bissection en JavaScript pur.

------------------------------------------------------------------------

## 4 Séquence 4 — Délai de récupération et comparaison de projets

> *Durée : 45 minutes*

> **NOTE:**
>
> Le dirigeant d’une PME à la trésorerie serrée dispose de **40 000 €** et doit choisir entre deux projets. Le projet Rapide rapporte **20 000 € par an pendant 2 ans**, puis **5 000 €** la troisième année avant de s’arrêter. Le projet Durable rapporte **12 000 € par an pendant 6 ans**. Son banquier lui conseille : « Prenez celui qui vous rend votre mise le plus vite, c’est le moins risqué ». Le dirigeant se demande si « récupérer vite » et « gagner plus » vont forcément ensemble.
>
> **Faut-il choisir le projet qui rembourse le plus vite ?**

### 4.1 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

**Étape 1 — Cumul des flux bruts.** On additionne les flux année après année jusqu’à retrouver les 40 000 € :

| Année | Rapide : flux | Rapide : cumul | Durable : flux | Durable : cumul |
|-------|---------------|----------------|----------------|-----------------|
| 1     | 20 000 €      | 20 000 €       | 12 000 €       | 12 000 €        |
| 2     | 20 000 €      | **40 000 €**   | 12 000 €       | 24 000 €        |
| 3     | 5 000 €       | 45 000 €       | 12 000 €       | 36 000 €        |
| 4     | —             | —              | 12 000 €       | **48 000 €**    |
| 5     | —             | —              | 12 000 €       | 60 000 €        |
| 6     | —             | —              | 12 000 €       | 72 000 €        |

Rapide récupère sa mise en **2 ans** pile. Durable a récupéré 36 000 € après 3 ans ; il lui manque 4 000 €, soit \\4\\000 / 12\\000 \approx 0{,}33\\ année : **3,33 ans**. Le banquier aurait raison… en apparence.

**Étape 2 — Cumul des flux actualisés à 8 %.** On refait le même cumul avec les flux exprimés en euros d’aujourd’hui (flux \\/ 1{,}08^t\\) :

| Année | Rapide : VA cumulée | Durable : VA cumulée |
|-------|---------------------|----------------------|
| 1     | 18 519 €            | 11 111 €             |
| 2     | 35 665 €            | 21 399 €             |
| 3     | 39 634 €            | 30 925 €             |
| 4     | —                   | 39 746 €             |
| 5     | —                   | **47 913 €**         |
| 6     | —                   | 55 475 €             |

En euros d’aujourd’hui, Rapide **ne récupère jamais** ses 40 000 € : il s’arrête à 39 634 €, soit \\VAN = -366\\ €. Durable franchit 40 000 € au cours de la 5ᵉ année : il manque \\40\\000 - 39\\746 = 254\\ € sur les 8 167 € actualisés de l’année 5, soit **≈ 4,03 ans** ; au total, \\VAN = +15\\475\\ €.

**Réponse :** non. Le projet qui rembourse le plus vite (Rapide) détruit de la valeur ; c’est Durable, plus lent à rembourser, qui enrichit l’entreprise.

> **TIP:**
>
> Dans les deux tableaux, on cherche **la première date où le cumul atteint \\I_0\\**, en interpolant à l’intérieur de l’année de franchissement. Avec les flux bruts, on obtient un délai simple ; avec les flux actualisés, un délai actualisé, toujours plus long. Remarquez aussi ce que le délai **ne voit pas** : les flux qui arrivent après le remboursement (les années 5 et 6 de Durable).

### 4.2 A. Délai de récupération simple (DRS)

Le DRS est le temps nécessaire pour récupérer \\I_0\\ grâce aux flux cumulés :

\\DRS : \quad \sum\_{t=1}^{DRS} CF_t \geq I_0\\

### 4.3 B. Délai de récupération actualisé (DRA)

Même logique, mais avec des flux préalablement actualisés au taux \\k\\ :

\\DRA : \quad \sum\_{t=1}^{DRA} \frac{CF_t}{(1+k)^t} \geq I_0\\

> **IMPORTANT:**
>
> Le **délai de récupération** est la durée au bout de laquelle le cumul des flux de trésorerie égale l’investissement initial \\I_0\\. Il est **simple** (DRS) si les flux sont cumulés tels quels, **actualisé** (DRA) s’ils sont d’abord actualisés au taux \\k\\. Si le cumul n’atteint jamais \\I_0\\, le délai n’existe pas.

> **NOTE:**
>
> **Ce que calcule cette formule** : elle donne le nombre d’années nécessaires pour que les flux cumulés du projet remboursent la mise initiale.
>
> **Rôle de chaque paramètre** :
>
> - `DRS` : délai de récupération simple, obtenu en cumulant les flux tels quels.
> - `DRA` : délai de récupération actualisé, obtenu en cumulant les flux ramenés en euros d’aujourd’hui.
> - `CF_t` : flux de trésorerie net de l’année `t`, ajouté au cumul année après année.
> - `t` : date du flux, qui avance jusqu’à ce que le cumul atteigne la mise.
> - `I_0` : investissement initial, le seuil que le cumul doit atteindre.
> - `k` : taux exigé, utilisé seulement dans le DRA pour actualiser les flux.
>
> **Ce que signifie le résultat** : un délai court indique que la mise est vite récupérée, donc un projet peu exposé au risque de liquidité, mais ne dit rien de la valeur créée ensuite.
>
> **Intuition directionnelle** : si les premiers flux augmentent, le délai raccourcit, alors que si le taux `k` augmente, le DRA s’allonge sans que le DRS ne bouge.

### 4.4 Exemple résolu

Un projet coûte **10 000 €** et rapporte **4 000 €**, **5 000 €** puis **6 000 €** ; \\k = 10\\\\\\.

| Année | Flux    | Cumul    | VA du flux | VA cumulée  |
|-------|---------|----------|------------|-------------|
| 1     | 4 000 € | 4 000 €  | 3 636,36 € | 3 636,36 €  |
| 2     | 5 000 € | 9 000 €  | 4 132,23 € | 7 768,60 €  |
| 3     | 6 000 € | 15 000 € | 4 507,89 € | 12 276,48 € |

- \\DRS = 2 + \dfrac{10\\000 - 9\\000}{6\\000} \approx 2{,}17\\ ans ;
- \\DRA = 2 + \dfrac{10\\000 - 7\\768{,}60}{4\\507{,}89} \approx 2{,}50\\ ans.

Le délai actualisé est plus long d’environ 4 mois : actualiser réduit le poids des flux, donc il faut attendre plus longtemps pour couvrir la mise.

### 4.5 C. Intérêt et limites

| Critère | Intérêt | Limite |
|----|----|----|
| DRS | Simple, intuitif, mesure la liquidité | Ignore les flux au-delà du délai ; ignore la valeur temps |
| DRA | Corrige la valeur temps | Ignore toujours les flux tardifs |
| Les deux | Pertinents en environnement très risqué | Ne mesurent pas la création de valeur |

### 4.6 D. Comparaison de projets de durées différentes

Lorsque deux projets mutuellement exclusifs ont des durées différentes, la VAN brute n’est pas comparable directement (un projet plus long peut avoir une VAN plus élevée simplement parce qu’il dure plus longtemps).

> **TIP:**
>
> \\AE = VAN \times \frac{k}{1-(1+k)^{-n}}\\
>
> **Lecture :** l’AE est la rente annuelle constante équivalente à la VAN du projet. Elle permet de comparer des projets de durées différentes sur une base annuelle homogène.

> **NOTE:**
>
> **Ce que calcule cette formule** : elle transforme la VAN d’un projet en une somme constante versée chaque année de sa vie, de même valeur actuelle.
>
> **Rôle de chaque paramètre** :
>
> - `AE` : annuité équivalente, la valeur créée « par an » par le projet.
> - `VAN` : valeur nette créée par le projet sur toute sa durée.
> - `k` : taux exigé, qui sert à étaler la VAN dans le temps.
> - `n` : durée du projet en années, sur laquelle la VAN est répartie.
>
> **Ce que signifie le résultat** : entre deux projets de durées différentes, celui qui a l’AE la plus élevée crée le plus de valeur par année d’utilisation.
>
> **Intuition directionnelle** : à VAN égale, plus la durée `n` est longue, plus l’AE est faible, car la même richesse est étalée sur davantage d’années.

> **NOTE:**
>
> Le délai répond à la question « quand retrouve-t-on sa mise ? », la VAN à « combien s’enrichit-on ? ». Pour la PME, Rapide (DRS 2 ans) et Durable (DRS 3,33 ans) ne durent pas autant (3 ans contre 6 ans) : on les compare donc aussi par l’annuité équivalente à 8 %, soit environ **−142 € par an** pour Rapide contre **+3 347 € par an** pour Durable. **Si le taux \\k\\ augmente, le DRA s’allonge et la VAN diminue** ; **si les flux tardifs grossissent, la VAN augmente sans que le DRS ne bouge**. Le délai sert de garde-fou de liquidité (écarter un projet trop long pour une trésorerie serrée) ; le choix final se fait sur la VAN ou l’AE.

> **WARNING:**
>
> **L’intuition piège** : « Le projet qui rembourse la mise le plus vite est le meilleur, puisqu’il est le moins risqué. »
>
> **Pourquoi c’est faux** : le délai de récupération ignore tout ce qui se passe après le remboursement ; ici, le projet Rapide récupère en 2 ans mais détruit de la valeur, alors que le projet Durable crée plus de 15 000 € de valeur.
>
> **Le bon raisonnement** : utiliser le délai comme indicateur de liquidité et de risque, mais décider sur la VAN (ou l’annuité équivalente si les durées diffèrent).
>
> **Astuce mémo** : le délai mesure la liquidité, pas la création de valeur.

------------------------------------------------------------------------

## 5 Séquence 5 — Analyse du risque

> *Durée : 1 heure 15*

> **NOTE:**
>
> Retour à la machine à **50 000 €** : les **15 000 €** de trésorerie annuelle reposent sur une prévision de **2 000 pièces vendues par an** pendant **5 ans**. Le commercial est confiant, le banquier beaucoup moins : un concurrent vient d’ouvrir dans la région. Une VAN calculée sur un seul scénario donne une impression de certitude trompeuse. Les associés veulent savoir jusqu’où les ventes peuvent baisser avant que le projet ne détruise de la valeur.
>
> **Si les ventes étaient 20 % plus faibles que prévu, le projet tiendrait-il encore ?**

### 5.1 Exploration numérique

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

**Hypothèse de décomposition.** Pour relier le flux aux ventes, il faut savoir d’où viennent les 15 000 €. Supposons que chaque pièce dégage une **marge unitaire de 12 €** et que la machine entraîne **9 000 € de charges fixes par an** (maintenance, assurance, opérateur) :

\\2\\000 \times 12 - 9\\000 = 15\\000 \text{ € par an}\\

**Étape 1 — Ventes −20 %.** On vend 1 600 pièces au lieu de 2 000. Les charges fixes, elles, ne baissent pas :

\\1\\600 \times 12 - 9\\000 = 10\\200 \text{ € par an}\\

La somme des 5 facteurs d’actualisation à 8 % vaut \\3{,}9927\\ (total de la colonne « Facteur » en Séquence 2), d’où :

| Volume annuel        | Flux annuel | VA des flux | VAN          |
|----------------------|-------------|-------------|--------------|
| 2 000 pièces (prévu) | 15 000 €    | 59 891 €    | **+9 891 €** |
| 1 600 pièces (−20 %) | 10 200 €    | 40 726 €    | **−9 274 €** |

Une baisse de 20 % des ventes fait chuter le flux de 32 % (effet de levier des charges fixes) et fait basculer la VAN dans le négatif.

**Étape 2 — Volume seuil.** Quel flux annuel rend la VAN nulle ?

\\\text{flux seuil} = \frac{50\\000}{3{,}9927} \approx 12\\523 \text{ €} \quad \Rightarrow \quad \text{volume seuil} = \frac{12\\523 + 9\\000}{12} \approx 1\\794 \text{ pièces}\\

**Réponse :** non, le projet ne tiendrait pas une baisse de 20 %. Il ne supporte qu’une baisse d’environ **10 %** des ventes (1 794 pièces au lieu de 2 000) avant de détruire de la valeur.

> **TIP:**
>
> Nous avons fait trois choses distinctes, qui sont les trois outils de l’analyse du risque :
>
> 1.  faire varier **une seule hypothèse** (le volume) et regarder la VAN : c’est l’**analyse de sensibilité** ;
> 2.  chercher la valeur de cette hypothèse qui **annule la VAN** : c’est la **valeur seuil** ;
> 3.  si l’on attache une probabilité à chaque volume possible, on peut résumer les VAN par leur **moyenne** et leur **dispersion** : c’est l’**analyse par scénarios**, avec \\E(VAN)\\ et \\\sigma(VAN)\\.

### 5.2 A. Analyse de sensibilité

L’analyse de sensibilité consiste à faire varier **une hypothèse à la fois** et à observer l’impact sur la VAN.

Variables typiquement testées :

- volume de ventes ;
- prix de vente unitaire ;
- coût variable unitaire ;
- investissement initial \\I_0\\ ;
- besoin en fonds de roulement ;
- valeur résiduelle ;
- taux d’actualisation \\k\\.

#### Démonstration interactive — Sensibilité de la VAN de la machine

\<\<\<\<\<\<\< HEAD

``` shinylive-python
#| standalone: true
#| components: [viewer]
#| viewerHeight: 720
=======
```{ojs}
//| echo: false
// Cas central : machine de l'atelier (Séquences 2 à 5)
sens_BASE = ({volume: 2000, marge: 12.0, fixes: 9000.0, I0: 50000.0, k: 0.08})
sens_N = 5
sens_LABELS = ({
  volume: "Volume vendu",
  marge: "Marge unitaire (prix)",
  fixes: "Charges fixes",
  I0: "Investissement I0",
  k: "Taux exigé k"
})
// (nom, multiplicateur du volume, probabilité)
sens_SCENARIOS = [["Pessimiste", 0.80, 0.25], ["Central", 1.00, 0.50], ["Optimiste", 1.15, 0.25]]
>>>>>>> main

sens_fmt = (x, d = 0) => {
  const s = Math.abs(x).toFixed(d);
  const [i, f] = s.split(".");
  const g = i.replace(/\B(?=(\d{3})+(?!\d))/g, "\u202f");
  return (x < 0 && Number(s) !== 0 ? "\u2212" : "") + g + (f ? "," + f : "");
}
sens_eur = x => sens_fmt(x, 0) + " €"

sens_facteur = k => {
  let s = 0;
  for (let t = 1; t <= sens_N; t++) s += 1 / Math.pow(1 + k, t);
  return s;
}
sens_van = p => -p.I0 + (p.volume * p.marge - p.fixes) * sens_facteur(p.k)
sens_ajuste = (base, variations) =>
  Object.fromEntries(Object.keys(base).map(key => [key, base[key] * (1 + (variations[key] ?? 0))]))
sens_volume_seuil = p => (p.I0 / sens_facteur(p.k) + p.fixes) / p.marge

// ΔVAN quand on fait varier un seul facteur de −20 % puis +20 %
sens_tornado = (p, choc = 0.20) => {
  const v0 = sens_van(p);
  const lignes = Object.keys(sens_LABELS).map(key => ({
    key,
    label: sens_LABELS[key],
    bas: sens_van(sens_ajuste(p, {[key]: -choc})) - v0,
    haut: sens_van(sens_ajuste(p, {[key]: +choc})) - v0
  }));
  lignes.sort((a, b) => Math.max(Math.abs(a.bas), Math.abs(a.haut)) - Math.max(Math.abs(b.bas), Math.abs(b.haut)));
  return lignes;
}

sens_scenarios = p => {
  const lignes = sens_SCENARIOS.map(([nom, mult, proba]) => ({
    nom, volume: p.volume * mult, van: sens_van(sens_ajuste(p, {volume: mult - 1})), proba
  }));
  const esp = lignes.reduce((s, r) => s + r.van * r.proba, 0);
  const ecart = Math.sqrt(lignes.reduce((s, r) => s + r.proba * (r.van - esp) ** 2, 0));
  return {lignes, esp, ecart};
}
```

**Analyse de sensibilité** — machine à 50 000 €, 2 000 pièces × 12 € − 9 000 €, 5 ans, k = 8 %

``` js
viewof sens_d_volume = Inputs.range([-30, 30], {value: 0, step: 1, label: "Volume vendu (%)"})
viewof sens_d_marge = Inputs.range([-30, 30], {value: 0, step: 1, label: "Marge unitaire (prix) (%)"})
viewof sens_d_fixes = Inputs.range([-30, 30], {value: 0, step: 1, label: "Charges fixes (%)"})
viewof sens_d_I0 = Inputs.range([-30, 30], {value: 0, step: 1, label: "Investissement I0 (%)"})
viewof sens_d_k = Inputs.range([-30, 30], {value: 0, step: 1, label: "Taux exigé k (en % de 8 %) (%)"})
```

``` js
sens_p = sens_ajuste(sens_BASE, {
  volume: sens_d_volume / 100,
  marge: sens_d_marge / 100,
  fixes: sens_d_fixes / 100,
  I0: sens_d_I0 / 100,
  k: sens_d_k / 100
})
```

``` js
{
  const p = sens_p;
  const v = sens_van(p);
  const flux = p.volume * p.marge - p.fixes;
  const seuil = sens_volume_seuil(p);
  const margeSecu = 1 - seuil / p.volume;
  const verdict = v >= 0 ? "crée de la valeur" : "détruit de la valeur";
  return html`<div style="border-left:3px solid steelblue; padding:10px 14px; margin:8px 0; font-family:monospace; font-size:0.9em;">
    Flux annuel = ${p.volume.toFixed(0)} × ${sens_fmt(p.marge, 2)} € − ${sens_eur(p.fixes)} = <b>${sens_eur(flux)}</b><br>
    k = ${sens_fmt(p.k * 100, 2)} % — VAN = <b>${sens_eur(v)}</b> (${verdict})<br>
    Volume seuil (VAN = 0) ≈ <b>${sens_fmt(seuil)} pièces</b> — marge de sécurité ${sens_fmt(margeSecu * 100, 1)} %
  </div>`;
}
```

``` js
{
  const {lignes, esp, ecart} = sens_scenarios(sens_p);
  const cell = "border-bottom:1px solid currentColor; padding:3px 6px; text-align:right;";
  const first = "border-bottom:1px solid currentColor; padding:3px 6px; text-align:left;";
  return html`<table style="border-collapse:collapse; width:100%; font-size:0.9em;">
    <tr><th style=${first}>Scénario</th><th style=${cell}>Volume</th><th style=${cell}>VAN</th><th style=${cell}>Proba.</th></tr>
    ${lignes.map(r => html`<tr><td style=${first}>${r.nom}</td><td style=${cell}>${r.volume.toFixed(0)}</td><td style=${cell}>${sens_eur(r.van)}</td><td style=${cell}>${sens_fmt(r.proba, 2)}</td></tr>`)}
    <tr><td style=${first}><b>E(VAN)</b></td><td style=${cell}></td><td style=${cell}><b>${sens_eur(esp)}</b></td><td style=${cell}></td></tr>
    <tr><td style=${first}><b>σ(VAN)</b></td><td style=${cell}></td><td style=${cell}><b>${sens_eur(ecart)}</b></td><td style=${cell}></td></tr>
  </table>`;
}
```

``` js
{
  const lignes = sens_tornado(sens_p);
  // Le facteur le plus influent est en haut du graphique
  const ordre = lignes.map(r => r.label).reverse();
  return Plot.plot({
    width: 700,
    height: 300,
    marginLeft: 150,
    style: {background: "transparent", color: "currentColor"},
    x: {label: "Variation de la VAN (€) autour du scénario affiché", grid: true},
    y: {label: null, domain: ordre},
    color: {
      legend: true,
      domain: ["facteur −20 %", "facteur +20 %"],
      range: ["tomato", "steelblue"]
    },
    title: "Diagramme en tornade : quel facteur pèse le plus ?",
    marks: [
      Plot.barX(lignes, {y: "label", x1: 0, x2: "bas", fill: () => "facteur −20 %"}),
      Plot.barX(lignes, {y: "label", x1: 0, x2: "haut", fill: () => "facteur +20 %"}),
      Plot.ruleX([0], {stroke: "currentColor"})
    ]
  });
}
```

> **NOTE:**
>
> - Curseurs à 0 %, on retrouve le cas central de la machine : flux de 15 000 € par an, \\VAN \approx 9\\891\\ € et un **volume seuil d’environ 1 794 pièces**, soit une marge de sécurité d’environ 10 %.
> - Placez le curseur « Volume vendu » sur −20 % : la VAN tombe à environ −9 274 €, comme dans l’exploration numérique.
> - Le **diagramme en tornade** fait varier un seul facteur à la fois de ±20 % : les barres les plus longues (en haut) désignent les hypothèses à sécuriser en priorité. Volume et marge unitaire pèsent autant, car la recette dépend de leur produit.
> - Le **tableau des scénarios** applique au volume affiché les coefficients 0,80 / 1 / 1,15 avec les probabilités 0,25 / 0,50 / 0,25 de l’exemple résolu ci-dessous, et en déduit \\E(VAN)\\ et \\\sigma(VAN)\\.
> - Choix technique (T-IV) : OJS, car l’analyse balaie des boucles de scénarios, calculables en JavaScript pur.

### 5.3 B. Valeur seuil (break-even)

Pour chaque hypothèse, on cherche la valeur critique qui rend \\VAN = 0\\ :

| Valeur seuil | Question |
|----|----|
| Prix minimal | En dessous de quel prix le projet n’est-il plus rentable ? |
| Volume minimal | Combien d’unités faut-il vendre au minimum ? |
| \\I_0\\ maximal | Jusqu’à quel investissement initial le projet reste-t-il rentable ? |
| Taux critique | Au-delà de quel taux la VAN devient-elle négative ? (= TRI) |

> **IMPORTANT:**
>
> La **valeur seuil** d’une hypothèse est la valeur qui, toutes les autres hypothèses restant inchangées, rend la VAN exactement nulle. L’écart entre la valeur prévue et la valeur seuil mesure la **marge de sécurité** du projet sur cette hypothèse.

### 5.4 C. Analyse par scénarios

On construit trois scénarios cohérents (plusieurs hypothèses varient ensemble) :

| Scénario   | Description                        | Probabilité |
|------------|------------------------------------|-------------|
| Pessimiste | Toutes les hypothèses défavorables | \\p_1\\     |
| Central    | Hypothèses de référence            | \\p_2\\     |
| Optimiste  | Toutes les hypothèses favorables   | \\p_3\\     |

> **TIP:**
>
> **Espérance :**
>
> \\E(VAN) = \sum\_{s=1}^{m} p_s \cdot VAN_s\\
>
> **Variance :**
>
> \\\sigma^2(VAN) = \sum\_{s=1}^{m} p_s \cdot (VAN_s - E(VAN))^2\\
>
> **Écart-type :**
>
> \\\sigma(VAN) = \sqrt{\sigma^2(VAN)}\\
>
> **Lecture :** \\E(VAN)\\ mesure la rentabilité moyenne espérée ; \\\sigma(VAN)\\ mesure la dispersion — c’est une mesure du risque.

> **NOTE:**
>
> **Ce que calcule cette formule** : elle résume les VAN possibles du projet par leur moyenne pondérée par les probabilités et par l’écart moyen autour de cette moyenne.
>
> **Rôle de chaque paramètre** :
>
> - `E(VAN)` : VAN espérée, la valeur créée « en moyenne » si l’on pouvait rejouer le projet de nombreuses fois.
> - `VAN_s` : VAN calculée dans le scénario `s` (pessimiste, central, optimiste…).
> - `p_s` : probabilité attribuée au scénario `s`, la somme des `p_s` valant 1.
> - `s` : numéro du scénario considéré.
> - `m` : nombre de scénarios retenus.
> - `σ²(VAN)` : variance, moyenne pondérée des carrés des écarts à la VAN espérée.
> - `σ(VAN)` : écart-type, racine de la variance, exprimé en euros comme la VAN.
>
> **Ce que signifie le résultat** : une VAN espérée positive indique que le projet crée de la valeur en moyenne, et un écart-type élevé indique que le résultat réel peut s’en éloigner fortement.
>
> **Intuition directionnelle** : si les scénarios extrêmes s’écartent davantage du central, l’écart-type augmente même quand la VAN espérée ne change pas.

### 5.5 Exemple résolu

Pour la machine, on retient trois scénarios de volume (même marge de 12 € et mêmes charges fixes de 9 000 €) :

| Scénario   | Volume | Flux annuel | \\VAN_s\\   | \\p_s\\ |
|------------|--------|-------------|-------------|---------|
| Pessimiste | 1 600  | 10 200 €    | −9 274,36 € | 0,25    |
| Central    | 2 000  | 15 000 €    | 9 890,65 €  | 0,50    |
| Optimiste  | 2 300  | 18 600 €    | 24 264,41 € | 0,25    |

\\E(VAN) = 0{,}25 \times (-9\\274{,}36) + 0{,}50 \times 9\\890{,}65 + 0{,}25 \times 24\\264{,}41 \approx 8\\692{,}84 \text{ €}\\

\\\sigma^2(VAN) = 0{,}25 \times (-17\\967{,}20)^2 + 0{,}50 \times (1\\197{,}81)^2 + 0{,}25 \times (15\\571{,}57)^2 \approx 142\\040\\891\\

\\\sigma(VAN) = \sqrt{142\\040\\891} \approx 11\\918 \text{ €}\\

La VAN espérée est positive, mais l’écart-type dépasse la moyenne et la probabilité de VAN négative est de **25 %** (scénario pessimiste).

### 5.6 D. Limites de l’espérance

> **WARNING:**
>
> Examinez toujours :
>
> - le **scénario défavorable** (quelle est la perte maximale ?) ;
> - l’**amplitude** des résultats (\\VAN\_{max} - VAN\_{min}\\) ;
> - la **probabilité de VAN négative** (\\\sum p_s\\ pour les scénarios où \\VAN_s \< 0\\) ;
> - la **capacité financière** de l’entreprise à absorber un échec.
>
> Un projet avec \\E(VAN) = 100\\000\\ € et \\\sigma = 80\\000\\ € est très différent d’un projet avec \\E(VAN) = 100\\000\\ € et \\\sigma = 10\\000\\ €.

> **NOTE:**
>
> La machine crée de la valeur « en moyenne » (environ 8 700 €), mais sa marge de sécurité sur les ventes n’est que d’environ 10 %. **Si le volume baisse de 1 %, soit 20 pièces, la VAN perd environ 960 €** (\\20 \times 12 \times 3{,}9927\\) ; **si les charges fixes augmentent, le volume seuil monte** et la marge de sécurité fond. Avant d’investir, les associés doivent donc se demander s’ils peuvent absorber le scénario pessimiste (−9 274 €), ou réduire le risque : contrat de volume avec un client, location plutôt qu’achat, test commercial préalable.

> **WARNING:**
>
> **L’intuition piège** : « La VAN espérée est positive, donc le projet est sûr. »
>
> **Pourquoi c’est faux** : l’espérance est une moyenne ; deux projets de même VAN espérée peuvent avoir des dispersions très différentes, et un scénario pessimiste peut suffire à mettre l’entreprise en difficulté.
>
> **Le bon raisonnement** : compléter la VAN espérée par l’écart-type, la VAN du scénario pessimiste et les valeurs seuils des hypothèses clés.
>
> **Astuce mémo** : regarde la moyenne ET la dispersion.

------------------------------------------------------------------------

## 6 Séquence 6 — Cas intégrateur : automatisation logistique

> *Durée : 1 heure 15*

> **NOTE:**
>
> Une entreprise envisage d’automatiser une partie de son processus logistique.
>
> **Données d’entrée :**
>
> | Paramètre                                  | Valeur       |
> |--------------------------------------------|--------------|
> | Investissement initial (robots + logiciel) | 850 000 €    |
> | Frais d’installation                       | 50 000 €     |
> | Hausse initiale du BFR                     | 40 000 €     |
> | Durée économique                           | 5 ans        |
> | Économies annuelles (scénario central)     | 280 000 €/an |
> | Coûts annuels de maintenance               | 30 000 €/an  |
> | Valeur résiduelle nette (après impôt)      | 60 000 €     |
> | Taux d’actualisation (CMPC)                | 8 %          |
> | Taux d’imposition                          | 25 %         |

*Règle d’or : tracez d’abord la ligne du temps ([rappel](#rule-ligne-temps)).*

### 6.1 Étape 1 — Modélisation des flux

**Flux initial (\\t = 0\\) :**

\\I_0 = 850\\000 + 50\\000 + 40\\000 = 940\\000 \text{ €}\\

**Flux annuels d’exploitation (\\t = 1\\ à \\5\\) :**

Économies nettes avant amortissement : \\280\\000 - 30\\000 = 250\\000\\ €

Dotation annuelle : \\(850\\000 + 50\\000) / 5 = 180\\000\\ €

Résultat d’exploitation : \\250\\000 - 180\\000 = 70\\000\\ €

Impôt (25 %) : \\17\\500\\ €

Résultat net : \\52\\500\\ €

\\CF_t = 52\\500 + 180\\000 = 232\\500 \text{ €/an}\\

**Flux terminal (\\t = 5\\) :**

\\CF_5^{\text{total}} = 232\\500 + 60\\000 + 40\\000 = 332\\500 \text{ €}\\

*(valeur résiduelle + récupération du BFR)*

### 6.2 Étape 2 — Évaluation

\\VAN = -940\\000 + 232\\500 \times \frac{1-(1{,}08)^{-4}}{0{,}08} + \frac{332\\500}{(1{,}08)^5}\\

\\= -940\\000 + 232\\500 \times 3{,}3121 + 332\\500 \times 0{,}6806\\

\\= -940\\000 + 770\\063 + 226\\300 \approx 56\\363 \text{ €}\\

\\VAN \approx 56\\363 \> 0\\ → le projet crée de la valeur.

\\IP = 1 + \frac{56\\363}{940\\000} \approx 1{,}060\\

**TRI :** résolution numérique → \\TRI \approx 9{,}5\\\\\\

**Délai de récupération simple :**

\\CF\\ cumulés : \\232\\500\\ (an 1), \\465\\000\\ (an 2), \\697\\500\\ (an 3), \\930\\000\\ (an 4), \\1\\262\\500\\ (an 5)

\\DRS \approx 4{,}04\\ ans (légèrement supérieur à 4 ans)

### 6.3 Étape 3 — Analyse du risque

| Scénario   | Économies    | \\VAN\\    | Probabilité |
|------------|--------------|------------|-------------|
| Pessimiste | 200 000 €/an | −138 000 € | 25 %        |
| Central    | 280 000 €/an | +56 000 €  | 50 %        |
| Optimiste  | 360 000 €/an | +250 000 € | 25 %        |

\\E(VAN) = 0{,}25 \times (-138\\000) + 0{,}50 \times 56\\000 + 0{,}25 \times 250\\000 = 55\\000 \text{ €}\\

\\\sigma(VAN) = \sqrt{0{,}25 \times (-138\\000 - 55\\000)^2 + 0{,}50 \times (56\\000 - 55\\000)^2 + 0{,}25 \times (250\\000 - 55\\000)^2} \approx 136\\000 \text{ €}\\

Variable critique : les **économies réalisées**. Une baisse de 30 % (de 280 000 € à 196 000 €) fait basculer la VAN en négatif.

### 6.4 Étape 4 — Recommandation

> **TIP:**
>
> **Le projet crée-t-il de la valeur ?** Oui — VAN centrale ≈ +56 000 € (TRI ≈ 9,5 % \> CMPC de 8 %). La VAN espérée (55 000 €) confirme ce résultat en probabilité.
>
> **Principal facteur de risque :** le niveau des économies réalisées. En scénario pessimiste (−25 % d’économies), la VAN devient négative. La probabilité de VAN \< 0 est d’environ 25 %.
>
> **Hypothèse à sécuriser avant décision :** vérifier contractuellement les gains de productivité attendus (bench auprès du fournisseur, visites de sites de référence) avant engagement.
>
> **Décision recommandée :** investir, sous réserve de sécuriser l’hypothèse d’économies sur l’année 1 (pilote sur un entrepôt avant déploiement complet).

> **IMPORTANT:**
>
> - **Si la VAN au CMPC est positive**, alors le projet crée de la valeur et mérite d’être retenu, sous réserve de l’analyse du risque.
> - **Si le TRI dépasse le CMPC de peu** (ici 9,5 % contre 8 %), alors la marge de sécurité est mince et la moindre dérive des hypothèses peut inverser la décision.
> - **Si la VAN du scénario pessimiste est négative**, alors il faut vérifier que l’entreprise peut absorber cette perte, ou réduire le risque avant d’investir (pilote, engagement contractuel du fournisseur).
> - **Si une seule variable fait basculer la VAN** (ici les économies réalisées), alors c’est elle qu’il faut sécuriser en priorité avant l’engagement.
> - **Si la trésorerie est tendue et le délai de récupération proche de la durée du projet** (ici environ 4 ans sur 5), alors il faut prévoir le financement en conséquence ou phaser l’investissement.

## 7 Évaluation finale et synthèse

### 7.1 Grille de décision — Les 8 réflexes

| Étape | Action |
|----|----|
| 1 | **Identifier les flux différentiels** (entrées et sorties réelles) |
| 2 | **Positionner les flux dans le temps** sur une ligne du temps |
| 3 | **Choisir un taux cohérent** (CMPC, taux exigé, taux sans risque + prime) |
| 4 | **Actualiser tous les flux** à la date de référence |
| 5 | **Calculer plusieurs indicateurs** (VAN, TRI, DRS, IP) |
| 6 | **Tester les hypothèses** (sensibilité, scénarios, valeurs seuils) |
| 7 | **Apprécier les risques non quantifiés** (stratégiques, réglementaires…) |
| 8 | **Formuler une recommandation** claire, nuancée, argumentée |

## 8 Question de synthèse

**Pourquoi une décision financière ne peut-elle pas être fondée sur un indicateur unique ?**

Parce que chaque indicateur répond à une question différente :

- La **VAN** mesure l’enrichissement absolu — mais elle ne tient pas compte du risque ni de la taille relative du projet.
- Le **TRI** mesure le rendement relatif — mais peut être multiple, absent, ou conduire à des décisions erronées pour des projets de tailles différentes.
- Le **délai de récupération** mesure la liquidité — mais ignore la valeur créée après le délai.
- L’**IP** mesure la rentabilité par euro investi — mais peut classer différemment de la VAN.

Une décision robuste combine plusieurs indicateurs, teste les hypothèses critiques et intègre des facteurs qualitatifs non modélisables.

## 9 Exercices

### 9.1 Classeur Excel à télécharger

Le fichier [**modele-choix-investissement.xlsx**](./modele-choix-investissement.xlsx) contient toutes les formules du cours prêtes à l’emploi : VAN, TRI, délais de récupération, annuité équivalente, analyse de sensibilité et scénarios, plus le cas intégrateur et les trois exercices avec espaces de réponse. Les cellules **jaunes** sont vos saisies, les cellules **vertes** se calculent seules.

### 9.2 Niveau 1 — Application directe

**Exercice 1.1** — Un projet nécessite un investissement de **80 000 €** et génère les flux suivants : 30 000 € en an 1, 35 000 € en an 2, 40 000 € en an 3. Le taux d’actualisation est de **10 %**. Calculez la VAN et le DRS.

> **CAUTION:**
>
> **VAN :**
>
> \\VAN = -80\\000 + \frac{30\\000}{1{,}1} + \frac{35\\000}{1{,}1^2} + \frac{40\\000}{1{,}1^3}\\
>
> \\= -80\\000 + 27\\273 + 28\\926 + 30\\053 = +6\\252 \text{ €}\\
>
> \\VAN \> 0\\ → projet acceptable.
>
> **DRS :**
>
> Flux cumulés : 30 000 (an 1) ; 65 000 (an 2) ; 105 000 (an 3)
>
> Le seuil de 80 000 € est dépassé entre l’an 2 et l’an 3.
>
> \\DRS = 2 + \frac{80\\000 - 65\\000}{40\\000} = 2 + 0{,}375 = 2{,}375 \text{ ans}\\

------------------------------------------------------------------------

### 9.3 Niveau 2 — Problème contextualisé

**Exercice 2.1** — Deux projets mutuellement exclusifs sont présentés au comité d’investissement. Le taux exigé est **12 %**.

| An  | Projet A   | Projet B   |
|-----|------------|------------|
| 0   | −100 000 € | −150 000 € |
| 1   | 50 000 €   | 40 000 €   |
| 2   | 50 000 €   | 60 000 €   |
| 3   | 50 000 €   | 80 000 €   |
| 4   | —          | 60 000 €   |

1.  Calculez la VAN de chaque projet.
2.  Calculez l’annuité équivalente de chaque projet.
3.  Quel projet recommandez-vous ? Justifiez.

> **CAUTION:**
>
> **Projet A (\\n = 3\\ ans) :**
>
> \\VAN_A = -100\\000 + 50\\000 \times \frac{1-(1{,}12)^{-3}}{0{,}12} = -100\\000 + 50\\000 \times 2{,}4018 = +20\\090 \text{ €}\\
>
> \\AE_A = 20\\090 \times \frac{0{,}12}{1-(1{,}12)^{-3}} = 20\\090 \times 0{,}4163 \approx 8\\360 \text{ €/an}\\
>
> **Projet B (\\n = 4\\ ans) :**
>
> \\VAN_B = -150\\000 + \frac{40\\000}{1{,}12} + \frac{60\\000}{1{,}12^2} + \frac{80\\000}{1{,}12^3} + \frac{60\\000}{1{,}12^4}\\
>
> \\= -150\\000 + 35\\714 + 47\\832 + 56\\966 + 38\\131 = +28\\643 \text{ €}\\
>
> \\AE_B = 28\\643 \times \frac{0{,}12}{1-(1{,}12)^{-4}} = 28\\643 \times 0{,}3292 \approx 9\\431 \text{ €/an}\\
>
> **Recommandation :**
>
> La VAN absolue favorise B (\\28\\643 \> 20\\090\\). L’annuité équivalente confirme ce classement (\\9\\431 \> 8\\360\\). Choisir le **Projet B**.

------------------------------------------------------------------------

### 9.4 Niveau 3 — Étude de cas

**Cas — Note de recommandation d’investissement**

Une PME du secteur agroalimentaire envisage d’acquérir une nouvelle ligne d’embouteillage pour 500 000 €. Les données prévisionnelles sont les suivantes :

- Frais d’installation : 20 000 €
- Hausse du BFR à l’ouverture : 30 000 €
- Durée économique : 6 ans (amortissement linéaire)
- Revenus supplémentaires annuels : 180 000 €
- Coûts variables supplémentaires : 60 000 €/an
- Valeur résiduelle brute à 6 ans : 40 000 € (pas de plus-value imposable)
- Taux d’imposition : 25 %
- Taux d’actualisation : 9 %

**Scénarios :**

| Scénario   | Revenus supplémentaires | Probabilité |
|------------|-------------------------|-------------|
| Pessimiste | 140 000 €/an            | 30 %        |
| Central    | 180 000 €/an            | 50 %        |
| Optimiste  | 220 000 €/an            | 20 %        |

**Travail demandé :**

1.  Construisez les flux de trésorerie (flux initial, annuels, terminal).
2.  Calculez la VAN, le TRI et le DRS du scénario central.
3.  Calculez la VAN dans les trois scénarios.
4.  Calculez l’espérance et l’écart-type de la VAN.
5.  Identifiez la variable critique et la valeur seuil des revenus.
6.  Rédigez une note de recommandation (10 lignes maximum).

> **CAUTION:**
>
> **1. Flux initial :** \\I_0 = 500\\000 + 20\\000 + 30\\000 = 550\\000\\ €
>
> **Dotation annuelle :** \\(500\\000 + 20\\000) / 6 \approx 86\\667\\ €
>
> **Flux d’exploitation (scénario central) :** Revenus nets : \\180\\000 - 60\\000 = 120\\000\\ € Résultat d’exploitation : \\120\\000 - 86\\667 = 33\\333\\ € Impôt : \\8\\333\\ € Résultat net : \\25\\000\\ € \\CF_t = 25\\000 + 86\\667 = 111\\667\\ €/an
>
> **Flux terminal :** \\CF_6^{\text{total}} = 111\\667 + 40\\000 + 30\\000 = 181\\667\\ €
>
> **2. VAN centrale :** \\VAN = -550\\000 + 111\\667 \times \frac{1-(1{,}09)^{-5}}{0{,}09} + \frac{181\\667}{(1{,}09)^6}\\ \\\approx -550\\000 + 111\\667 \times 3{,}8897 + 181\\667 \times 0{,}5963\\ \\\approx -550\\000 + 434\\325 + 108\\286 \approx -7\\389 \text{ €}\\
>
> \\VAN \< 0\\ dans le scénario central (légèrement) → projet à risque.
>
> \\TRI \approx 8{,}4\\\\\\ (légèrement inférieur au taux exigé de 9 %)
>
> **3–4. Scénarios :**
>
> | Scénario   | \\VAN\\    | \\p\\ | \\p \times VAN\\ |
> |------------|------------|-------|------------------|
> | Pessimiste | −120 000 € | 30 %  | −36 000 €        |
> | Central    | −7 000 €   | 50 %  | −3 500 €         |
> | Optimiste  | +106 000 € | 20 %  | +21 200 €        |
>
> \\E(VAN) \approx -18\\300\\ € → en espérance, le projet détruit de la valeur.
>
> **5. Valeur seuil :** revenus seuil ≈ 186 000 €/an pour atteindre \\VAN = 0\\.
>
> **6. Recommandation :** La VAN centrale et espérée sont légèrement négatives ; le projet présente un profil risqué (probabilité de VAN \< 0 = 80 %). Avant tout engagement, il est indispensable de renforcer les hypothèses de revenus par des contrats fermes ou des études de marché approfondies. En l’état, la recommandation est de **ne pas investir** ou de renégocier le prix d’acquisition sous le seuil de 543 000 € pour restaurer la rentabilité au taux exigé.

## Citation

BibTeX citation:

``` quarto-appendix-bibtex
@online{gilles,
  author = {Gilles, Guillaume},
  title = {3️⃣ {Décision} d’investissement},
  url = {https://ggilles.dev/teaching/mathematical-finance/decesion-investissement.html},
  langid = {en},
  abstract = {**À la fin de cette journée, vous serez capables de :** 1.
    construire les flux de trésorerie différentiels d’un projet
    d’investissement\,; 2. calculer et interpréter la valeur actuelle
    nette (VAN)\,; 3. calculer et discuter les limites du taux de
    rentabilité interne (TRI)\,; 4. utiliser le délai de récupération
    simple et actualisé\,; 5. comparer correctement des projets de
    durées ou de tailles différentes\,; 6. mener une analyse de
    sensibilité et raisonner par scénarios\,; 7. formuler une
    recommandation d’investissement argumentée.}
}
```

For attribution, please cite this work as:

Gilles, Guillaume. n.d. “3️⃣ Décision d’investissement.” <https://ggilles.dev/teaching/mathematical-finance/decesion-investissement.html>.
