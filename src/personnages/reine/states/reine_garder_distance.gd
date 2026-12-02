extends BaseState
class_name ReineGarderDistance

# ÉTAT « Garder ses distances » : la reine se place, TRÈS lentement, à bonne distance de l'enfant.
# Trop loin -> elle avance ; trop près -> elle recule ; à portée + délai passé -> état « Salve ».

@export var reine : ReineZombie


# Quand on SORT de l'état : la reine s'arrête.
func exit() -> void:
	reine.velocity = Vector2.ZERO


# Appelée à chaque image par la StateMachine.
func update(_delta: float) -> void:
	# 1. Touchée par une graine ?
	if (reine.touchee):
		Transitioned.emit(self, "Touchee")
		return
	if reine.player == null:
		return

	# 2. La flèche de la reine vers l'enfant
	var dir : Vector2 = reine.player.global_position - reine.global_position
	var distance : float = dir.length()   # la longueur de la flèche = la distance
	dir = dir.normalized()                # on garde juste la direction
	reine.direction = dir

	# 3. Assez près ET le compteur a dépassé le délai : on part en salve !
	if distance < reine.distance_tir and reine.temps_depuis_tir >= reine.delai_tir:
		Transitioned.emit(self, "Salve")
		return

	# 4. Se placer : trop loin -> avancer, trop près -> reculer, sinon -> rester
	if distance > reine.distance_tir:
		reine.velocity = dir * reine.vitesse
	elif distance < reine.distance_trop_pres:
		reine.velocity = -dir * reine.vitesse
	else:
		reine.velocity = Vector2.ZERO

	# 5. Animations : elle regarde TOUJOURS l'enfant, même à l'arrêt (sinon elle ne se retourne pas)
	var nom : String
	if (abs(dir.x) > abs(dir.y)):
		nom = "walk_right"
		reine.anim.flip_h = dir.x < 0   # pas de walk_left : on retourne walk_right
	elif (dir.y < 0):
		nom = "walk_up"
		reine.anim.flip_h = false
	else:
		nom = "walk_down"
		reine.anim.flip_h = false
	if reine.velocity == Vector2.ZERO:
		reine.anim.animation = nom      # à l'arrêt : la bonne direction...
		reine.anim.pause()              # ...mais immobile (1re image)
	else:
		reine.anim.play(nom)            # en mouvement : elle marche
