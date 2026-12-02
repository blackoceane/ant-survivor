extends Node

# AUTOLOAD « Raccourcis » : chargé au lancement du jeu et présent dans TOUTES les scènes.
# Il s'occupe des touches qui doivent marcher partout :
#   Ctrl+M = muet / son        F1 = niveau 1 (jardin)        F2 = niveau 2 (grotte)
#   F9 = aller à la fin (partie gagnée)        F12 = écran de débogage
# (F3 = salle de la reine : à ajouter quand cette scène existera)

const NIVEAU_1 = "res://main.tscn"            # main.tscn contient le jardin + l'enfant + le HUD
const NIVEAU_2 = "res://niveaux/grotte/grotte.tscn"


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # continue de marcher même quand le jeu est en pause


# Godot appelle cette fonction à chaque touche appuyée (si personne d'autre ne l'a utilisée).
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("mute"):
		AudioServer.set_bus_mute(0, not AudioServer.is_bus_mute(0))   # on inverse : muet <-> son
	elif event.is_action_pressed("triche_niveau1"):
		aller_au_niveau(NIVEAU_1)
	elif event.is_action_pressed("triche_niveau2"):
		aller_au_niveau(NIVEAU_2)
	elif event.is_action_pressed("Debogage"):
		Debug.visible = not Debug.visible   # F12 : on affiche / cache l'écran de débogage
	elif event.is_action_pressed("triche_fin"):
		Classement.partie_gagnee()          # F9 : on saute à la fin, comme si on avait gagné

# Triche : on saute directement à un niveau.
func aller_au_niveau(chemin : String) -> void:
	get_tree().paused = false                 # si on était en pause, le niveau ne doit pas démarrer figé
	if not Classement.en_cours:
		Classement.nouvelle_partie()          # triche depuis le menu : le chrono démarre quand même
	get_tree().change_scene_to_file(chemin)
