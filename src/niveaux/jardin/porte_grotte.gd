extends Area2D

# Entrée de la grotte : quand l'enfant arrive ici AVEC la fourmi secourue,
# l'amie lui explique ce qui se passe (parchemin), puis le niveau 1 est fini.

const SCENE_FIN_NIVEAU = preload("res://interface/menus/fin_niveau.tscn")   # l'animation de fin (fondu au noir)

@export var fourmi : FourmiAmi   # pour savoir si la fourmi est secourue
var termine : bool = false        # vrai quand on a déjà parlé et lancé la fin (une seule fois)


# Appelée par le signal body_entered (branché dans l'onglet Signaux) :
# n'importe quel corps qui entre dans la zone (enfant, fourmi amie, zombie...).
func _on_body_entered(body: Node2D) -> void:
	if termine:
		return                                     # déjà fait : on ignore les autres entrées dans la zone
	if body is Player and fourmi.est_secourue:
		termine = true                             # AVANT le dialogue, pour ne pas le relancer
		await Dialogue.dire([
			["L'AMIE FOURMI", "Abdoul ! Merci... J'ai bien cru que c'était la fin."],
			["ABDOUL", "Qu'est-ce qui leur arrive ? On dirait des zombies !"],
			["L'AMIE FOURMI", "Une maladie verte. Elle rend mes sœurs folles, une par une..."],
			["L'AMIE FOURMI", "Et elle descend vers le fond du nid... là où vit notre reine."],
			["ABDOUL", "Alors on y va ensemble. Montre-moi le chemin !"],
		])
		var fin = SCENE_FIN_NIVEAU.instantiate()   # on fabrique l'écran de fin...
		get_tree().current_scene.add_child(fin)    # ...et on l'ajoute au jeu : son _ready() lance l'animation
	elif body is Player:
		$Message.visible = true                    # « Tu ne peux pas laisser ton amie ! »
		await get_tree().create_timer(2.0).timeout # on attend 2 secondes...
		$Message.visible = false                   # ...puis le message disparaît
