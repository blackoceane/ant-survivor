extends Node2D

# FIN 1 : la reine est guérie ! Mais une fumée verte arrive : c'est le pesticide du grand-père.
# Ouverte par la salle de la reine (touche E à temps) ou par la triche F3.
# À la fin : Classement.partie_gagnee() -> l'écran du record (3 lettres) puis le classement.
# Entrée / Espace / bouton A = passer.

var fini : bool = false


func _ready() -> void:
	get_tree().paused = false
	$Musique.play()
	$SonGuerison.play()
	var t = create_tween()
	t.tween_property($Textes/Noir, "modulate:a", 0.0, 1.0)          # l'écran s'éclaire
	t.tween_property($Textes/Titre, "modulate:a", 1.0, 0.6)         # « LA REINE EST GUÉRIE ! »
	await t.finished

	await raconter("Merci, petit humain... Je suis enfin libérée !", 3.0)
	await raconter("Mais la maladie ne venait pas de nous...", 3.0)

	# La fumée verte arrive par la gauche et envahit tout l'écran
	$Fumee.emitting = true
	create_tween().tween_property($Teinte, "color:a", 0.25, 4.0)
	await raconter("Une fumée verte sort de la maison du grand-père...", 3.5)

	create_tween().tween_property($Textes/Titre, "modulate:a", 0.0, 0.4)
	var g = create_tween()
	g.tween_property($Textes/Grand, "modulate:a", 1.0, 0.5)
	g.parallel().tween_property($Textes/Grand, "scale", Vector2(1.1, 1.1), 0.5).from(Vector2(0.6, 0.6))
	await raconter("C'est lui qui rend les fourmis zombies !", 3.0)
	await raconter("À SUIVRE...", 3.0)
	terminer()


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


# Entrée / Espace / bouton A : on passe directement à la suite.
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		terminer()


func terminer() -> void:
	if fini:
		return
	fini = true
	Classement.partie_gagnee()      # chrono arrêté -> écran du record
