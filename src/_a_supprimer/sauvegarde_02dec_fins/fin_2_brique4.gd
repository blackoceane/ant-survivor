extends Node2D

# FIN 2 : la reine est morte... mais un nouvel espoir est né.

func _ready() -> void:
	# 1. Le fondu d'ouverture
	$Musique.play()
	var t = create_tween()
	t.tween_property($Textes/Noir, "modulate:a", 0.0, 1.0)     # le noir s'efface
	t.tween_property($Textes/Titre, "modulate:a", 1.0, 0.6)    # puis le titre apparaît
	await t.finished

	# 2. La reine meurt
	$ReineMorte.play("die")
	await $ReineMorte.animation_finished

	# 3. Abdoul
	await Dialogue.dire([
		["ABDOUL", "Non... Je suis arrivé trop tard. La reine est partie..."],
	])
	$Amie.play("walk_right")  #jouer l'animation "walk_right" de l'Amie
	var m = create_tween()
	m.tween_property($Amie, "position:x", 400.0, 3.0) #tween : la position x de l'Amie → 400 en 3 secondes
	await t.finished
	$Amie.play("idle_right")  #jouer l'animation "idle_right" de l'Amie



