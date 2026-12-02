extends Node2D

@export var duree_infection : float = 90.0        # duree de l infection
var temps_restant : float = 0.0       
var fini : bool = false   # pour finir une fois


func _ready() -> void:
	temps_restant = duree_infection
	$HUD/MarginContainer/VBoxContainer/LabelMission.text = "MISSION : SOIGNE LA REINE !"
	await get_tree().create_timer(2.0).timeout # attendre 2 secondes puis faire disparaitre le titre doucement
	create_tween().tween_property( $Titre/Label , "modulate:a" , 0.0 , 1.0 ) # créer un tween qui fait passer la transparence  (modulate:a) du Label du Titre à 0 en 1 seconde

func _process(delta: float) -> void:
	if fini == true :
		return 
	temps_restant= temps_restant-delta
	$Infection/Boite/Barre.value  = (1 - temps_restant/duree_infection)*100
	if temps_restant <= 0 :
		fini = true
		print("Fin 2 : la reine est perdue")

