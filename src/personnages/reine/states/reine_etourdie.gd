extends BaseState
class_name ReineEtourdie

@export var reine : ReineZombie
@export var duree : float = 3.5     # secondes sonnée
var temps : float = 0.0             # le chronomètre


# En ENTRANT : elle est sonnée, elle s'arrête, on remet le chrono à zéro.
func enter():
	reine.etourdie = true
	reine.velocity = Vector2.ZERO
	temps = 0
	reine.anim.play("stunned")


# Le chrono avance ; après « duree » secondes, elle se réveille.
func update(delta: float) -> void:
	temps += delta
	if temps >= duree:
		Transitioned.emit(self, "GarderDistance")


# En SORTANT : elle n'est plus sonnée et il faudra recommencer les 15 graines.
func exit():
	reine.etourdie = false
	reine.graines_recues = 0
