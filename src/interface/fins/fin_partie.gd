extends Control

# ÉCRAN DE FIN (après la fin 1 et le nom du joueur) : les 3 choix demandés.
#   REJOUER DU DÉBUT · MENU PRINCIPAL · QUITTER


func _ready() -> void:
	get_tree().paused = false                                     # au cas où le jeu serait resté en pause
	$CenterContainer/VBoxContainer/RejouerButton.grab_focus()     # bouton déjà sélectionné (clavier / manette)


# REJOUER DU DÉBUT : chrono à 0, puis le jardin.
func _on_rejouer_button_pressed() -> void:
	$Clic.play()
	await $Clic.finished
	Classement.nouvelle_partie()
	get_tree().change_scene_to_file("res://main.tscn")


# MENU PRINCIPAL
func _on_menu_button_pressed() -> void:
	$Clic.play()
	await $Clic.finished
	get_tree().change_scene_to_file("res://interface/menus/menu.tscn")


# QUITTER
func _on_quitter_button_pressed() -> void:
	$Clic.play()
	await $Clic.finished
	get_tree().quit()
