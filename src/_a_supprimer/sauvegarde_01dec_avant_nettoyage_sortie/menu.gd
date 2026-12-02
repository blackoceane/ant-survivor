extends Control

# La scène Options, chargée une seule fois au début.
const SCENE_OPTIONS = preload("res://Menus/options.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Classement.en_cours = false   # dans le menu, le chrono de la partie est arrêté
	# CONTINUER n'apparaît que s'il existe une sauvegarde
	$CenterContainer/VBoxContainer/ContinuerButton.visible = Classement.a_une_sauvegarde()
	$CenterContainer/VBoxContainer/StartButton.grab_focus()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_button_pressed() -> void:
	$MenuClic.play()
	await $MenuClic.finished
	Classement.nouvelle_partie()   # le chrono du leaderboard repart de zéro
	get_tree().change_scene_to_file("res://main.tscn")


# OPTIONS : on cache nos boutons et on ajoute la scène Options par-dessus.
func _on_options_button_pressed() -> void:
	var options = SCENE_OPTIONS.instantiate()
	add_child(options)
	$CenterContainer.visible = false
	$MenuClic.play()
	await $MenuClic.finished
	options.tree_exited.connect(_on_options_fermees)


# Quand les Options disparaissent (bouton RETOUR), on réaffiche nos boutons.
func _on_options_fermees() -> void:
	$CenterContainer.visible = true
	$CenterContainer/VBoxContainer/StartButton.grab_focus()


# QUITTER : petit clic, puis on ferme le jeu.
func _on_quit_button_pressed() -> void:
	$MenuClic.play()
	await $MenuClic.finished
	get_tree().quit()


# CONTINUER : on reprend la partie sauvegardée (niveau + chrono).
func _on_continuer_button_pressed() -> void:
	$MenuClic.play()
	await $MenuClic.finished
	Classement.continuer_partie()
