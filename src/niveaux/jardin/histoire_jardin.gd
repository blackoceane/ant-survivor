extends Node2D

# Niveau 1 : quand Abdoul arrive assez près de son amie (entourée de fourmis zombies),
# il la voit et réagit (dialogue sur parchemin). Une seule fois.

@export var distance_dialogue : float = 150.0   # à quelle distance Abdoul « voit » son amie
var deja_parle : bool = false                   # le drapeau : vrai quand le dialogue a eu lieu


func _process(_delta: float) -> void:
	if deja_parle:
		return                                  # déjà fait : on ne fait plus rien

	var player = $Player
	var amie = find_child("fourmi_ami", true, false)   # l'amie est rangée DANS le nœud Jardin
	if player == null or amie == null:
		return                                  # sécurité

	if player.global_position.distance_to(amie.global_position) < distance_dialogue:
		deja_parle = true                       # AVANT le dialogue, pour ne pas le relancer
		await Dialogue.dire([
			["ABDOUL", "Hein ? Mon amie la fourmi... Elle est encerclée !"],
			["ABDOUL", "Ces fourmis ont des yeux bizarres... et des champignons sur la tête !"],
			["ABDOUL", "Tiens bon, j'arrive ! Mon lance-pierre et mes graines vont te sauver !"],
		])
