# Abdoul & les fourmis

Fait par **Océane Joyce Tiedjom Litchap** (projet de session 420-0SW)

![Le menu du jeu](docs/captures/menu.png)

Mon jeu est un jeu 2D vu de dessus fait avec Godot 4. Je me suis inspirée de *Nuclear Throne*. Dans le jardin, une fumée verte rend les fourmis malades et elles deviennent des zombies. On joue Abdoul, un enfant avec un lance-pierre qui tire des graines pour les soigner. Il doit sauver son amie fourmi, trouver 5 amas de graines dans la fourmilière, puis assommer la reine et la soigner avant la fin du temps. Il y a deux fins : si on y arrive, la reine guérit et on peut écrire son nom dans le classement. Sinon, la reine meurt, mais l'amie trouve un œuf royal.

Toutes les touches pour jouer sont expliquées dans le jeu, dans **Options → Instructions**.

## Touches de triche (pour la correction)

| Ce que ça fait | Clavier | Borne d'arcade |
|---|---|---|
| Aller au jardin (niveau 1) | F1 | L1 |
| Aller à la grotte (niveau 2) | F2 | R1 |
| Aller à la salle de la reine (niveau 3) | F3 | Select + L1 |
| Voir la fin 1 (la reine guérie) | F4 | R2 |
| Voir la fin 2 (l'œuf royal) | F6 | L2 |
| Perdre tout de suite | F9 | Select + R1 |
| Écran de débogage | F12 | Y |
| Couper le son | Ctrl + M | X |
| Quitter le jeu | | Start + Select |

## Concepts utilisés

Dans ce document, je parle de deux choses que j'ai programmées : la grotte qui se crée au hasard et les dialogues sur le parchemin.

### La grotte créée au hasard (génération procédurale)

Le code est dans `src/niveaux/grotte/generation_grotte.gd` et il sert dans la scène du niveau 2, `src/niveaux/grotte/grotte.tscn`.

Je ne voulais pas dessiner la grotte à la main, parce que le joueur aurait toujours la même. J'ai utilisé une idée qui s'appelle la **marche aléatoire** (en anglais *random walk* ou *drunkard's walk*). Je l'imagine comme une petite fourmi qui creuse : elle part du milieu et, à chaque pas, elle choisit une direction au hasard (haut, bas, gauche ou droite). Partout où elle passe, ça devient du sol. Je la laisse faire 1200 pas, et je l'empêche de sortir d'un grand carré. Comme elle avance toujours d'une case à côté, tous les chemins sont reliés entre eux, donc le joueur ne peut jamais rester bloqué. Et à chaque partie, la grotte est différente.

```gdscript
for _i in nb_pas:
	var dir : Vector2i = DIRECTIONS.pick_random()   # une direction au hasard
	var suivante : Vector2i = pos + dir
	if abs(suivante.x) <= taille_max and abs(suivante.y) <= taille_max:
		pos = suivante
		cases_sol[pos] = true                       # cette case devient du sol
```

Je garde les cases de sol dans un dictionnaire (`cases_sol`). Ça me permet de vérifier vite si une case est du sol. Après, tout le reste de la grotte devient des murs. Pour que les murs soient jolis, chaque mur regarde s'il y a du sol en haut, à droite, en bas ou à gauche. Selon la réponse, il prend une des 16 tuiles de mon TileSet. La sortie vers la reine est mise sur la case de sol la plus loin du départ, comme ça il faut explorer. Les fourmis, les décorations et les 5 amas sont placés au hasard, mais seulement sur des cases avec du sol tout autour, pour qu'ils ne restent pas coincés dans un mur.

![La grotte du niveau 2](docs/captures/grotte.png)

*La grotte générée au hasard, avec les amas de graines à ramasser.*

Sources :
- Les notes de cours et les projets de départ de mon professeur, Nicolas Bourré : https://www.nicolasbourre.com/0sw_notes_cours
- Claude (Anthropic), une intelligence artificielle qui m'a aidée à comprendre la marche aléatoire et à écrire le code

### Les dialogues sur le parchemin

Le code est dans `src/interface/dialogue/dialogue.gd` (avec la scène `dialogue.tscn`).

Je voulais raconter l'histoire sans faire de cinématiques, alors j'ai fait une boîte de dialogue qui ressemble à un vieux parchemin. Je l'ai mise en **autoload**, ce qui veut dire qu'elle existe dans toutes les scènes du jeu. Comme ça, je n'ai pas besoin de la rajouter dans chaque niveau. Je m'en sers dans le jardin, au début de la grotte, dans la salle de la reine et dans les deux fins. Pour faire parler les personnages, j'écris juste qui parle et ce qu'il dit :

```gdscript
await Dialogue.dire([
	["ABDOUL", "Hein ? Mon amie la fourmi... Elle est encerclée !"],
	["ABDOUL", "Tiens bon, j'arrive !"],
])
```

Quand un dialogue commence, je mets le jeu en pause pour que les fourmis zombies arrêtent de bouger pendant qu'on lit. Le texte apparaît lettre par lettre, comme dans les vieux jeux. Pour ça, j'utilise un **Tween** qui fait passer la propriété `visible_ratio` du texte de 0 (rien n'est visible) à 1 (tout est visible). Plus la phrase est longue, plus ça prend de temps. Si le joueur appuie sur A, toute la phrase s'affiche d'un coup, et s'il réappuie, on passe à la suivante. À la fin, le parchemin envoie un **signal** qui s'appelle `fini`. Grâce au mot `await`, le niveau attend ce signal avant de continuer. C'est ce qui me permet de faire des petites scènes, par exemple dans les fins : l'écran s'éclaircit, les personnages parlent, puis l'animation continue.

![Le parchemin dans le jardin](docs/captures/parchemin.png)

*Le premier dialogue du jardin, quand Abdoul voit son amie encerclée.*

![Le parchemin dans la fin 1](docs/captures/fin_reine_guerie.png)

*Le même parchemin réutilisé dans la fin où la reine est guérie.*

Sources :
- Les notes de cours et les projets de départ de mon professeur, Nicolas Bourré : https://www.nicolasbourre.com/0sw_notes_cours
- Claude (Anthropic), une intelligence artificielle qui m'a aidée à construire le système de dialogue et à comprendre les Tween et les signaux

## Mes sources

- Coding with Russ, *Godot Top-Down Action Game Tutorial* (série de vidéos sur YouTube que j'ai suivie au début pour le déplacement et les animations du joueur) : https://www.youtube.com/playlist?list=PLjcN1EyupaQkpgVN3CEeaetxxCrxo4F7v
- Les notes de cours et les projets de départ de mon professeur, Nicolas Bourré : https://www.nicolasbourre.com/0sw_notes_cours
- Claude (Anthropic), une intelligence artificielle que j'ai utilisée pour m'aider à programmer et à comprendre mon code
