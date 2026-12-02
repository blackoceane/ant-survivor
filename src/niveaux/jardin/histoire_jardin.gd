extends Node2D

# Niveau 1 : au début, Abdoul voit son amie entourée de fourmis zombies.

func _ready() -> void:
	await get_tree().create_timer(6.5).timeout   # une demi-seconde pour voir le jardin avant de parler
	await Dialogue.dire([
		["ABDOUL", "Hein ? Mon amie la fourmi... Elle est encerclée !"],
		["ABDOUL", "Ces fourmis ont des yeux bizarres... et des champignons sur la tête !"],
		["ABDOUL", "Tiens bon, j'arrive ! Mon lance-pierre et mes graines vont te sauver !"],
	])