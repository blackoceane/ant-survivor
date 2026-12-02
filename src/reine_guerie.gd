extends GenericCharacter
class_name ReineGuerie

@export var player : Player


func _ready() -> void:
	anim = $AnimatedSprite2D

func _physics_process(_delta: float) -> void:
	# bouger (si un état lui donne une vitesse)
	move_and_slide()
