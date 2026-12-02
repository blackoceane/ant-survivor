extends Control

# Écran LEADERBOARD : les 5 meilleurs temps (le plus petit gagne).
# On l'ouvre de deux façons :
#   - depuis les Options (bouton LEADERBOARD) : il est posé PAR-DESSUS les Options ;
#   - après un nouveau record : il est la scène principale.

func _ready() -> void:
	var lignes : Array = []
	for i in Classement.TAILLE_MAX:
		if i < Classement.scores.size():
			var s = Classement.scores[i]
			lignes.append("%d.   %s   %s" % [i + 1, s["nom"], Classement.en_texte(s["temps"])])
		else:
			lignes.append("%d.   ---   --:--" % [i + 1])   # place encore libre
	$CenterContainer/VBoxContainer/Liste.text = "\n".join(lignes)
	$CenterContainer/VBoxContainer/RetourButton.grab_focus()


# RETOUR : si on est par-dessus les Options, on se ferme ; sinon on retourne au menu principal.
func _on_retour_button_pressed() -> void:
	$SonClic.play()
	await $SonClic.finished
	if self == get_tree().current_scene:
		get_tree().change_scene_to_file("res://interface/menus/menu.tscn")
	else:
		queue_free()
