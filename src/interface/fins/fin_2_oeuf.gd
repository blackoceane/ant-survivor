extends Node2D

# FIN 2 : la reine est morte... mais un nouvel espoir est né.

func _ready() -> void:
	# 1. Le fondu d'ouverture
	$Musique.play()
	var t = create_tween()
	t.tween_property($Textes/Noir, "modulate:a", 0.0, 1.0)     # le noir s'efface
	t.tween_property($Textes/Titre, "modulate:a", 1.0, 0.6)    # puis le titre apparaît
	await t.finished

	# 2. La reine meurt
	$ReineMorte.play("die")
	await $ReineMorte.animation_finished

	# 3. Abdoul
	await Dialogue.dire([
		["ABDOUL", "Non... Je suis arrivé trop tard. La reine est partie..."],
	])

	# 4. L'amie arrive
	$Amie.play("walk_right")  #jouer l'animation "walk_right" de l'Amie
	var m = create_tween()
	m.tween_property($Amie, "position:x", 400.0, 3.0) #tween : la position x de l'Amie → 400 en 3 secondes
	await m.finished
	$Amie.play("idle_right")  #jouer l'animation "idle_right" de l'Amie
	# 5. L'œuf royal brille
	$Etincelles.emitting = true
	create_tween().tween_property($Oeuf, "modulate", Color(1.3, 1.15, 0.6), 1.0)
	# 6. La nouvelle colonie
	await Dialogue.dire([
		["L'AMIE FOURMI", "Abdoul ! Attends ! Regarde ce que j'ai trouvé au fond du nid !"],
		["ABDOUL", "Un œuf... tout doré ?"],
		["L'AMIE FOURMI", "Un œuf royal ! Une nouvelle reine va naître."],
		["L'AMIE FOURMI", "Ici, tout est malade. On ne peut pas rester."],
		["ABDOUL", "Alors partons loin d'ici, là où l'air est propre."],
		["L'AMIE FOURMI", "Oui. Ensemble, on va construire une nouvelle colonie !"],
		["ABDOUL", "La reine est morte... mais un nouvel espoir est né."],
	])
	# 7. L'écran triste
	$EcranTriste.visible = true                                    # montrer l'écran
	$EcranTriste/CenterContainer.modulate.a = 0.0                  # le contenu part de transparent
	create_tween().tween_property($EcranTriste/CenterContainer, "modulate:a", 1.0, 1.0)   # fondu lent (1 s)
	$EcranTriste/CenterContainer/VBoxContainer/ReessayerButton.grab_focus()               # bouton déjà sélectionné


# Bouton RÉESSAYER LE NIVEAU 3 : on retourne dans la salle de la reine.
func _on_reessayer_button_pressed() -> void:
	$EcranTriste/Clic.play()
	await $EcranTriste/Clic.finished
	get_tree().change_scene_to_file("res://niveaux/reine/salle_reine.tscn")


# Bouton MENU PRINCIPAL : on retourne à l'écran d'accueil.
func _on_menu_button_pressed() -> void:
	$EcranTriste/Clic.play()
	await $EcranTriste/Clic.finished
	get_tree().change_scene_to_file("res://interface/menus/menu.tscn")
