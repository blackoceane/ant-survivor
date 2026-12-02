extends GenericCharacter
class_name ReineZombie

@export var player : Player
@export var acide_scene : PackedScene       # glisser acide.tscn ici dans l'Inspecteur
@export var reine_guerie_scene : PackedScene      # glisser reine_guerie.tscn ici dans l'Inspecteur

@export var distance_tir : float = 260.0    # plus près que ça : elle crache
@export var distance_trop_pres : float = 150.0   # plus près que ça : elle recule
@export var delai_tir : float = 2.5         # secondes entre deux crachats
@export var vitesse : float = 15.0    # très lente : elle est grande et lourde 
@export var graines_max : int = 15    # combien de graines pour l'étourdir 
var temps_depuis_tir : float = 0.0
var graines_recues : int = 0
var touchee : bool = false
var etourdie : bool = false 
var guerie : bool = false 


func _ready() -> void:
	anim = $AnimatedSprite2D
	anim.play("idle")
	# Si on ne les a pas choisis dans l'inspecteur, on les cherche dans la scène (par leur NOM)
	if player == null:
		player = get_tree().current_scene.find_child("Player", true, false)

func _physics_process(delta: float) -> void:
	# compter le temps 
	temps_depuis_tir+=delta
	move_and_slide()

# Appelée par la graine (bullet.gd) quand elle touche la reine
func recevoir_graine() -> void:
	if  etourdie or guerie :
		return
	graines_recues += 1
	touchee = true

# Vrai quand elle a reçu assez de graines pour tomber
func est_inconsciente() -> bool:
	return graines_recues >= graines_max

func cracher() -> void:
	for i in range(-2 , 3):
		# 1. créer une goutte 
		var a  = acide_scene.instantiate()
		# 2. l'ajouter au parent (2e ligne de shoot())
		get_parent().add_child(a)
		# 3. la placer à MA position
		a.global_position = global_position
		# 4. la tourner vers l'enfant (indice : la fourmi a une variable player)
		a.look_at(player.global_position)
		a.rotation += deg_to_rad(i * 15)   # 6. ouvrir l'éventail : la goutte tourne de i × 15° (de -30° à +30°)
	# 5. remettre le compteur à zéro
	temps_depuis_tir=0


# La reine est soignée : on la remplace par la reine guérie, au même endroit.
func guerir() -> void:
	if not etourdie:     # on ne peut la soigner QUE quand elle est sonnée
		return
	if reine_guerie_scene == null :
		return 
	var g = reine_guerie_scene.instantiate()
	g.global_position = global_position
	get_parent().add_child(g)
	queue_free()

