extends Control

# À l'ouverture, le bouton RETOUR est choisi (pour jouer au clavier / à la manette).
func _ready() -> void:
	$CenterContainer/VBoxContainer/RetourButton.grab_focus()

# RETOUR : on ferme les Options (le menu qui les a ouvertes réaffiche ses boutons).
func _on_retour_button_pressed() -> void:
	$SonClic.play()
	await $SonClic.finished
	queue_free()

