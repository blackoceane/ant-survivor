extends Area2D
class_name AmasGraines

@export var nb_amas_graines : int = 5
const SCENE_AMAS = preload("res://amas_graines.tscn")
# Un amas de graines guérisseuses : l'enfant le ramasse en marchant dessus.

func _ready() -> void:
	# body_entered : signal de l'Area2D, envoyé quand un corps (CharacterBody2D…) entre dans sa zone
	body_entered.connect(_on_body_entered)
	

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.amas_ramasse += 1                    # 
		var mission = get_tree().current_scene.get_node("HUD/MarginContainer/VBoxContainer/LabelMission")
		if body.amas_ramasse >= body.AMAS_A_TROUVER:
			mission.text = "MISSION : TROUVE LA SORTIE"
		else:
			mission.text = "AMAS DE GRAINES : %d / %d" % [body.amas_ramasse,body.AMAS_A_TROUVER]   # trous 3 et 4
		queue_free()                     # l'objet disparaît : il a été ramassé
