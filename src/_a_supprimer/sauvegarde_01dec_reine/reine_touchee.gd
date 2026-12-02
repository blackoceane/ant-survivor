extends BaseState
class_name ReineTouchee

@export var reine : ReineZombie

func enter():
	reine.touchee = false
	reine.velocity = Vector2.ZERO
	if (reine.est_inconsciente()):
		# Plus de 5 graines : elle tombe et ne se relève plus
		reine.anim.animation_finished.connect(_on_etourdie)   # quand elle a fini de tomber
	else:
	
		reine.anim.animation_finished.connect(_on_distance)


func _on_distance() -> void:
	Transitioned.emit(self, "GarderDistance")
func _on_etourdie() -> void:
	Transitioned.emit(self, "Etourdie")
