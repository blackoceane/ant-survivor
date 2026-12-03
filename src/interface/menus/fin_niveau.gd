extends CanvasLayer

# Écran de fin d'un niveau : l'écran devient noir petit à petit, « NIVEAU X TERMINÉ ! » apparaît,
# puis 2 boutons : SAUVEGARDER ET CONTINUER, ou CONTINUER SANS SAUVEGARDER.
# Ajouté par la porte de la grotte (niveau 1, porte_grotte.gd) et par l'entrée de la reine (niveau 2, entree_reine.gd).

var niveau_fini : int = 1                      # réglé AVANT add_child par celui qui crée l'écran


func _ready() -> void:
	get_tree().paused = true                    # tout se fige (process_mode Always : nous, on continue)
	$Label.text = "NIVEAU %d TERMINÉ !" % niveau_fini
	# Pas de bouton SAUVEGARDER si le niveau suivant n'existe pas encore (salle de la reine pas faite)
	$Boutons/SauverButton.visible = niveau_suivant_existe()
	$FinClic.play()                             # petit son de victoire

	var tween = create_tween()                  # un Tween fait varier une propriété petit à petit
	tween.tween_property($Noir, "modulate:a", 1.0, 1.0)   # le noir : transparent → opaque en 1 s
	tween.tween_property($Label, "modulate:a", 1.0, 0.5)  # puis le texte apparaît en 0,5 s
	await tween.finished                        # on attend la fin des deux animations

	# Les boutons apparaissent en fondu, et le premier visible est choisi (clavier / manette).
	$Boutons.visible = true
	create_tween().tween_property($Boutons, "modulate:a", 1.0, 0.4)
	if $Boutons/SauverButton.visible:
		$Boutons/SauverButton.grab_focus()
	else:
		$Boutons/SansSauverButton.grab_focus()


# Le chemin de la scène du niveau suivant (rangé dans Classement.SCENES_NIVEAUX), ou "" s'il n'y en a pas.
func chemin_suivant() -> String:
	return Classement.SCENES_NIVEAUX.get(niveau_fini + 1, "")


func niveau_suivant_existe() -> bool:
	var chemin : String = chemin_suivant()
	return chemin != "" and ResourceLoader.exists(chemin)


# SAUVEGARDER ET CONTINUER : on écrit le fichier, puis on va au niveau suivant.
func _on_sauver_button_pressed() -> void:
	Classement.sauvegarder_partie(niveau_fini + 1)
	aller_au_niveau_suivant()


# CONTINUER SANS SAUVEGARDER : on va directement au niveau suivant.
func _on_sans_sauver_button_pressed() -> void:
	aller_au_niveau_suivant()


func aller_au_niveau_suivant() -> void:
	$Boutons.visible = false                    # on ne peut pas cliquer deux fois
	$FinClic.play()
	await $FinClic.finished
	get_tree().paused = false                   # sinon le niveau suivant commencerait figé
	if niveau_suivant_existe():
		get_tree().change_scene_to_file(chemin_suivant())
	else:
		Classement.partie_gagnee()              # pas encore de niveau 3 : on va directement à l'écran BRAVO
