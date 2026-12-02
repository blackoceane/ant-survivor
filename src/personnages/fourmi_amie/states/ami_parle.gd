extends BaseState
class_name AmiParle

@export var fourmi : FourmiAmi

func enter():
	fourmi.velocity = Vector2.ZERO
	fourmi.anim.play("idle_down")   # elle attend que l'enfant vienne la chercher

func update(_delta: float) -> void:
	# Quand l'enfant arrive près d'elle, elle le suit.
	# (Le dialogue se fait plus tard, devant l'entrée de la grotte : porte_grotte.gd)
	if (fourmi.distance_player() < fourmi.distance_parler):
		fourmi.dialogue_fini = true
		Transitioned.emit(self, "Suit")
