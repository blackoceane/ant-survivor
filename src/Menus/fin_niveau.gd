extends CanvasLayer

# Écran de fin du niveau 1 : l'écran devient noir petit à petit, « NIVEAU 1 TERMINÉ ! » apparaît,
# puis 2 boutons : SAUVEGARDER ET CONTINUER, ou CONTINUER SANS SAUVEGARDER.
# Cette scène est ajoutée par la porte de la grotte (porte_grotte.gd).

const NIVEAU_SUIVANT = 2                       # le niveau qu'on sauvegarde : la grotte


func _ready() -> void:
	get_tree().paused = true                    # tout se fige (process_mode Always : nous, on continue)
	$FinClic.play()                             # petit son de victoire

	var tween = create_tween()                  # un Tween fait varier une propriété petit à petit
	tween.tween_property($Noir, "modulate:a", 1.0, 1.0)   # le noir : transparent → opaque en 1 s
	tween.tween_property($Label, "modulate:a", 1.0, 0.5)  # puis le texte apparaît en 0,5 s
	await tween.finished                        # on attend la fin des deux animations

	# Les boutons apparaissent en fondu, et le premier est choisi (pour jouer au clavier / à la manette).
	$Boutons.visible = true
	create_tween().tween_property($Boutons, "modulate:a", 1.0, 0.4)
	$Boutons/SauverButton.grab_focus()


# SAUVEGARDER ET CONTINUER : on écrit le fichier, puis on va dans la grotte.
func _on_sauver_button_pressed() -> void:
	Classement.sauvegarder_partie(NIVEAU_SUIVANT)
	aller_a_la_grotte()


# CONTINUER SANS SAUVEGARDER : on va directement dans la grotte.
func _on_sans_sauver_button_pressed() -> void:
	aller_a_la_grotte()


func aller_a_la_grotte() -> void:
	$Boutons.visible = false                    # on ne peut pas cliquer deux fois
	$FinClic.play()
	await $FinClic.finished
	get_tree().paused = false                   # sinon la grotte commencerait figée
	get_tree().change_scene_to_file("res://niveaux/grotte.tscn")
