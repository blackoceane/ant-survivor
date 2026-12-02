extends CanvasLayer

# Écran PERDU ! (Game Over) : il apparaît quand l'enfant a fini son animation de mort.
# Le signal "mort" de l'enfant est branché sur afficher() dans main.tscn (onglet Signaux).


# Vrai dans la fin 2 : RECOMMENCER relance le jeu DU DÉBUT (jardin, chrono à 0)
# au lieu de recharger la scène actuelle.
@export var rejouer_du_debut : bool = false


# Au début, l'écran est caché.
func _ready() -> void:
	visible = false


# Appelée par le signal "mort" de l'enfant.
func afficher() -> void:
	visible = true
	get_tree().paused = true    # tout le jeu se fige (les zombies arrêtent de bouger)
	$CenterContainer/VBoxContainer/RecommencerButton.grab_focus()   # pour jouer au clavier / à la manette


func _on_recommencer_button_pressed() -> void:
	$GameOverClic.play()
	await $GameOverClic.finished
	if rejouer_du_debut:
		get_tree().paused = false
		Classement.nouvelle_partie()                          # chrono à 0
		get_tree().change_scene_to_file("res://main.tscn")    # le jardin
	else:
		Classement.recommencer_niveau()   # chrono remis au début du niveau + niveau rechargé


func _on_menu_button_pressed() -> void:
	$GameOverClic.play()
	await $GameOverClic.finished
	get_tree().paused = false
	get_tree().change_scene_to_file("res://interface/menus/menu.tscn")


func _on_quitter_button_pressed() -> void:
	$GameOverClic.play()
	await $GameOverClic.finished
	get_tree().quit()
