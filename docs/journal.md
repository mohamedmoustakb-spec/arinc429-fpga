# Journal de développement

Notes prises à chaque séance : ce que j'ai fait, les problèmes rencontrés et comment je les ai réglés, les décisions et pourquoi. C'est la matière première pour le README, le portfolio et les entrevues.

## Modèle pour une nouvelle entrée

```
## AAAA-MM-JJ — Titre court
**Objectif :**
**Ce que j'ai fait :**
**Problèmes et solutions :**
**Décisions (et pourquoi) :**
**Capture :** docs/img/...
**Prochaine étape :**
```

---

## 2026-12-02 — Mise en place de l'environnement

**Objectif :** pouvoir simuler du VHDL sur mon Mac (puce Apple Silicon).

**Ce que j'ai fait :** installé Homebrew, NVC 1.23.1, Surfer, git et gh. Créé le dépôt GitHub. Premier test de simulation (`tb/hello_tb.vhd`) réussi.

**Décisions (et pourquoi) :** NVC au lieu de GHDL, et Surfer au lieu de GTKWave, parce que Homebrew a désactivé GHDL et GTKWave sur macOS. ModelSim et Quartus (utilisés en ECSE 222) ne fonctionnent pas sur Mac.

**Prochaine étape :** comprendre le format d'un mot ARINC 429.

## 2026-12-03 — Comprendre le format du mot

**Ce que j'ai fait :**
- Appris la structure du mot (label, SDI, données, SSM, parité) et l'ordre d'envoi des bits.
- Construit des mots à la main : label 203, données 5, SSM 11 donne `x"600014C1"`; label 310, SDI 1, données 3 donne `x"80000D13"`.
- Écrit un premier jet du formatage du mot en VHDL (`docs/ex1`).

**Ce que j'ai appris :**
- Les labels s'écrivent en octal : 3 bits par chiffre (203 = `010 000 011` = `1000 0011`).
- Le label part par son bit de poids fort, alors que les données partent par leur bit de poids faible. Comme l'émetteur envoie `word(0)` en premier, il faut retourner les 8 bits du label.
- Parité impaire : le mot entier doit contenir un nombre impair de 1.

**Problèmes et solutions (erreurs du premier jet) :**
- Les boucles `for` et les `variable` doivent être dans un `process`.
- Une variable de process garde sa valeur d'une exécution à l'autre : il faut remettre le compteur à 0 au début.
- On ne peut pas relire une sortie `out` : utiliser une variable interne, puis la copier dans la sortie.
- Syntaxe : `'1'` (un bit) et non `1` (un entier), `mod` et non `%`, `:=` pour les variables et `<=` pour les signaux.

**Prochaine étape :** transformer l'exercice en module `rtl/a429_pack.vhd` avec son testbench.
