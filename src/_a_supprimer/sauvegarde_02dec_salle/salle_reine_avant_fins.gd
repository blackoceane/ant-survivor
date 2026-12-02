extends Node2D

@export var duree_infection : float = 90.0        # duree de l infection
@export var distance_soin : float = 180.0         # il faut etre aussi pres pour soigner
var temps_restant : float = 0.0
var fini : bool = false   # pour finir une fois


func _ready() -> void:
	temps_restant = duree_infection
	$HUD/MarginContainer/VBoxContainer/LabelMission.text = "MISSION : SOIGNE LA REINE !"
	$Infection/Message.text = "APPUIE SUR E POUR SOIGNER LA REINE !"
	await get_tree().create_timer(2.0).timeout # attendre 2 secondes puis faire disparaitre le titre doucement
	create_tween().tween_property( $Titre/Label , "modulate:a" , 0.0 , 1.0 ) # le titre devient transparent en 1 seconde


func _process(delta: float) -> void:
	if fini == true :
		return
	temps_restant = temps_restant - delta
	$Infection/Boite/Barre.value = (1 - temps_restant / duree_infection) * 100
	if temps_restant <= 0 :
		fini = true
		$Infection/Message.visible = false
		print("Fin 2 : la reine est perdue")
		return

	# 💚 SOIGNER
	var reine = $Enemies.get_node_or_null("Reine")   # le nœud "Reine" dans Enemies, OU null s'il n'existe plus
	var player = $Player
	if reine != null and reine.etourdie and player.global_position.distance_to(reine.global_position) < distance_soin:
		$Infection/Message.visible = true
		if Input.is_action_just_pressed("soigner"):
			reine.guerir()                         # la reine zombie est remplacée par la reine guérie
			fini = true                            # le chrono s'arrête
			$Infection/Message.visible = false
			print("Fin 1 : la reine est guerie")
	else:
		$Infection/Message.visible = false
