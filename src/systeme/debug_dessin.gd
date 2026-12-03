extends Control

# Dessine, par-dessus le jeu, les formes de collision (en bleu) et les vecteurs de vitesse (en rouge).
# Ce Control est dans le CanvasLayer « Debug », donc il est collé à l'écran.
# Pour dessiner au bon endroit dans le MONDE (là où sont les fourmis), on utilise
# la transformation de la caméra : get_viewport().get_canvas_transform().

const BLEU = Color(0.25, 0.66, 0.96, 0.35)
const BLEU_BORD = Color(0.25, 0.66, 0.96, 0.9)
const ROUGE = Color(1.0, 0.35, 0.24)


func _draw() -> void:
	var scene = get_tree().current_scene
	if scene == null:
		return
	var camera : Transform2D = get_viewport().get_canvas_transform()   # monde -> écran

	# 1. Les collisions : toutes les CollisionShape2D de la scène
	for forme in scene.find_children("*", "CollisionShape2D", true, false):
		if forme.shape == null or forme.disabled:
			continue
		draw_set_transform_matrix(camera * forme.global_transform)   # on se place sur la forme
		if forme.shape is RectangleShape2D:
			var taille : Vector2 = forme.shape.size
			draw_rect(Rect2(-taille / 2, taille), BLEU)
			draw_rect(Rect2(-taille / 2, taille), BLEU_BORD, false, 1.5)
		elif forme.shape is CircleShape2D:
			draw_circle(Vector2.ZERO, forme.shape.radius, BLEU)
			draw_arc(Vector2.ZERO, forme.shape.radius, 0, TAU, 24, BLEU_BORD, 1.5)
		elif forme.shape is CapsuleShape2D:
			var r : float = forme.shape.radius
			var h : float = forme.shape.height
			draw_rect(Rect2(-r, -h / 2, r * 2, h), BLEU)

	# 2. Les vecteurs : la vitesse de chaque personnage qui bouge (CharacterBody2D)
	draw_set_transform_matrix(camera)
	for perso in scene.find_children("*", "CharacterBody2D", true, false):
		var v : Vector2 = perso.velocity
		if v.length() < 1.0:
			continue                          # immobile : pas de flèche
		var debut : Vector2 = perso.global_position
		var fin : Vector2 = debut + v * 0.5   # flèche = où il sera dans une demi-seconde
		draw_line(debut, fin, ROUGE, 3.0)
		var pointe : Vector2 = (debut - fin).normalized() * 10
		draw_line(fin, fin + pointe.rotated(0.5), ROUGE, 3.0)
		draw_line(fin, fin + pointe.rotated(-0.5), ROUGE, 3.0)
	draw_set_transform_matrix(Transform2D.IDENTITY)
