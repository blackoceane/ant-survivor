extends GenericCharacter
class_name ReineGuerie

@export var player : Player


func _ready() -> void:
	anim = $AnimatedSprite2D
	

func _physics_process(delta: float) -> void:
	# compter le temps 
	move_and_slide()
	
		
