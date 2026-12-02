extends BaseState
class_name ReineSalve

@export var reine : ReineZombie

func enter():
	reine.velocity = Vector2.ZERO
	reine.anim.flip_h = reine.direction.x < 0   # sur la feuille de la reine, "attack" regarde vers la DROITE
	reine.anim.play("attack")                    # la morsure sert d'animation de crachat
	reine.anim.animation_finished.connect(_on_fini)

func exit():
	reine.anim.animation_finished.disconnect(_on_fini)

func update(_delta: float) -> void:
	if reine.touchee:
		Transitioned.emit(self, "Touchee")

# L'animation est finie : au lieu de mordre, elle crache, puis retourne se placer
func _on_fini() -> void:
	reine.cracher()
	Transitioned.emit(self, "GarderDistance")   # retour à l'état « garder ses distances »
