extends StaticBody2D

# SORTIE DU NIVEAU 2 : l'entrée de la salle de la reine (posée sur la case la plus loin du départ).
# Même principe que la porte de la grotte du jardin (porte_grotte.gd) :
#   - l'enfant a ramassé tous les amas  -> écran « NIVEAU 2 TERMINÉ ! »
#   - sinon                              -> message « Il te faut les 5 amas de graines ! »

const SCENE_FIN_NIVEAU = preload("res://interface/menus/fin_niveau.tscn")

var fini : bool = false   # pour ne lancer l'écran de fin qu'une seule fois


# Appelée par le signal body_entered de la Zone (une Area2D un peu plus grande que l'entrée).
func _on_zone_body_entered(body: Node2D) -> void:
	if not body is Player or fini:
		return
	if body.amas_ramasse >= body.AMAS_A_TROUVER:
		fini = true
		var fin = SCENE_FIN_NIVEAU.instantiate()
		fin.niveau_fini = 2                        # l'écran affichera « NIVEAU 2 TERMINÉ ! »
		get_tree().current_scene.add_child(fin)
	else:
		$Message.text = "IL TE FAUT LES %d AMAS DE GRAINES !" % body.AMAS_A_TROUVER
		$Message.visible = true
		await get_tree().create_timer(2.0).timeout
		$Message.visible = false
