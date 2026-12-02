extends Node2D
func _ready() -> void:
	$Musique.play("SonGuerison")
	var t = create_tween()
	t.tween_property($Textes/Noir, "modulate:a",0.0 , 1)
	t.tween_property($Textes/Titre, "modulate:a",1.0 , 0.6)
	await t.finished


