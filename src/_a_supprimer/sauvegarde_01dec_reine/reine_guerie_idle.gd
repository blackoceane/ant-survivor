extends BaseState
class_name ReineGuerieIdle

@export var reineguerie : ReineGuerie

func enter():
	reineguerie.velocity = Vector2.ZERO
	
	reineguerie.anim.play("idle")   # elle regarde la porte de la fourmilière
