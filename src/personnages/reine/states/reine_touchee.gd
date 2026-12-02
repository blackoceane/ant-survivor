extends BaseState
class_name ReineTouchee

@export var reine : ReineZombie

# En ENTRANT : on éteint la sonnette et la reine s'arrête.
func enter():
	reine.touchee = false
	reine.velocity = Vector2.ZERO

# Une image plus tard (la machine sait maintenant qu'on est dans Touchee) : on décide.
func update(_delta: float) -> void:
	if (reine.est_inconsciente()):
		# 15 graines reçues : elle est sonnée
		Transitioned.emit(self, "Etourdie")
	else:
		# pas assez : elle continue de se battre
		Transitioned.emit(self, "GarderDistance")
