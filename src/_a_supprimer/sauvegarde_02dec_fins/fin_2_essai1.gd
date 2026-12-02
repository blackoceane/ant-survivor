extends Node2D

# FIN 1 : la reine est morte  !

func _ready() -> void:
	# 1. Le fondu d'ouverture
	$Musique.play()
	$ReineMorte.play("die")
	await $ReineMorte.animation_finished
	var t = create_tween()
	t.tween_property($Textes/Noir, "modulate:a", 0.0, 1.0)     # le noir s'efface
	t.tween_property($Textes/Titre, "modulate:a", 1.0, 0.6)    # puis le titre apparaît
	await t.finished

	# 2. Le dialogue
	await Dialogue.dire([
		["LA REINE", "Où... où suis-je ? Ma tête ne brûle plus..."],
		["ABDOUL", "Vous étiez malade, Majesté. Vos graines vous ont guérie !"],
		["LA REINE", "Merci, petit humain. Mais écoute-moi bien..."],
		["LA REINE", "Cette maladie n'est pas née ici. Elle vient d'en haut, de la grande maison."],
		["LA REINE", "Chaque matin, une fumée verte tombe sur le jardin. Puis mes filles tombent malades."],
		["ABDOUL", "Une fumée verte... depuis la maison de mon grand-père ?"],
		["ABDOUL", "Le pesticide ! Il en met partout pour protéger ses légumes..."],
		["ABDOUL", "Je dois lui parler. Il ne sait pas qu'il empoisonne tout le jardin !"],
		["LA REINE", "Va, petit humain. La colonie te doit la vie."],
	])

	# 3. L'écran de victoire
	$EcranVictoire/CenterContainer/VBoxContainer/Temps.text = "TON TEMPS : " + Classement.en_texte(Classement.temps)
	# montrer l'écran
	$EcranVictoire.visible = true
	# rendre le contenu transparent
	$EcranVictoire/CenterContainer.modulate.a = 0.0
	# créer le tween : la transparence → 1 en 0,5 s
	create_tween().tween_property($EcranVictoire/CenterContainer, "modulate:a", 1.0, 0.5)

	# 4. Le nom pour le classement : attendre 3 secondes
	await get_tree().create_timer(3.0).timeout
	# aller à l'écran des 3 lettres
	Classement.partie_gagnee()
