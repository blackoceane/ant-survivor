extends BaseState
class_name ReineEtourdie

@export var reine : ReineZombie
@export var duree : float = 5.0
var temps : float = 0.0
func enter():
	reine.etourdie = true
	reine.velocity = Vector2.ZERO
	temps=0
	reine.anim.play("stunned")
func update(_delta: float) -> void:
	temps += _delta
	if temps >= duree:
		Transitioned.emit(self, "GarderDistance")


func exit():
	reine.etourdie = false
	reine.graines_recues =0

