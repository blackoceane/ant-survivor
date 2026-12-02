extends Node2D

# FIN 2 : la barre d'infection est pleine, la reine meurt...
# Mais l'amie fourmi trouve un œuf royal : un nouvel espoir est né.
# Ouverte par la salle de la reine (barre pleine) ou par la triche F6.
# À la fin : retour au menu (pas de record : la reine n'a pas été sauvée).
# Entrée / Espace / bouton A = passer.

const SCENE_MENU = "res://interface/menus/menu.tscn"

var fini : bool = false


func _ready() -> void:
	get_tree().paused = false
	Classement.en_cours = false          # le chrono de la partie s'arrête
	$Musique.play()
	var t = create_tween()
	t.tween_property($Textes/Noir, "modulate:a", 0.0, 1.0)
	t.tween_property($Textes/Titre, "modulate:a", 1.0, 0.6)
	await t.finished

	$Reine.play("die")                                   # la reine s'effondre
	await raconter("La reine n'a pas survécu...", 3.0)

	# L'amie fourmi entre par la gauche et marche jusqu'à l'œuf
	$Amie.play("walk_right")
	var m = create_tween()
	m.tween_property($Amie, "position:x", 410.0, 4.0)
	await raconter("Mais au fond du nid, ton amie trouve quelque chose...", 3.2)
	await m.finished
	$Amie.play("idle_right")

	# L'œuf royal s'illumine
	$Etincelles.emitting = true
	create_tween().tween_property($Oeuf, "modulate", Color(1.3, 1.15, 0.6, 1), 1.0)
	create_tween().tween_property($Textes/Titre, "modulate:a", 0.0, 0.4)
	var g = create_tween()
	g.tween_property($Textes/Grand, "modulate:a", 1.0, 0.5)
	g.parallel().tween_property($Textes/Grand, "scale", Vector2(1.1, 1.1), 0.5).from(Vector2(0.6, 0.6))
	pulser()
	await raconter("Un œuf de reine, tout neuf !", 2.5)
	await raconter("...mais un nouvel espoir est né.", 3.5)
	terminer()


# L'œuf « respire » : il grossit et rapetisse doucement, sans fin.
func pulser() -> void:
	var p = create_tween().set_loops()
	p.tween_property($Oeuf, "scale", Vector2(2.7, 2.7), 0.8)
	p.tween_property($Oeuf, "scale", Vector2(2.5, 2.5), 0.8)


# Affiche une phrase en bas de l'écran, attend, puis l'efface.
func raconter(phrase : String, duree : float) -> void:
	if fini:
		return
	$Textes/Recit.text = phrase
	var t = create_tween()
	t.tween_property($Textes/Recit, "modulate:a", 1.0, 0.4)
	t.tween_interval(duree)
	t.tween_property($Textes/Recit, "modulate:a", 0.0, 0.4)
	await t.finished


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		terminer()


func terminer() -> void:
	if fini:
		return
	fini = true
	get_tree().change_scene_to_file(SCENE_MENU)
