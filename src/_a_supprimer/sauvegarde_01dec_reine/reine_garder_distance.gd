extends BaseState
class_name ReineGarderDistance

@export var reine : ReineZombie
func _exit() -> void:
	reine.velocity = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func update(delta: float) -> void:
	if (reine.touchee):
		Transitioned.emit(self, "Touchee")
		return
	if reine.player == null:
		return
	var dir : Vector2 = reine.player.global_position - reine.global_position
	var distance : float = dir.length()   # la longueur de la flèche = la distance
	dir = dir.normalized()                # on garde juste la direction
	reine.direction = dir

	# 3. Trop loin : elle ne l'a pas vu, elle attend
	if distance > reine.distance_detection:
		reine.velocity = Vector2.ZERO
		reine.anim.play("idle")
		return
	# 4. Assez près ET le compteur a dépassé le délai : on crache !
	if distance < reine.distance_tir and reine.temps_depuis_tir >= reine.delai_tir:
		Transitioned.emit(self, "Cracher")
		return	


