extends CanvasLayer

# ÉCRAN DE DÉBOGAGE (touche F12, voir raccourcis.gd) — autoload « Debug ».
# Comme des lunettes à rayons X : il montre ce que le joueur ne voit pas.
#   - Images/s   : images par seconde (FPS) (le compteur de vitesse)
#   - Mémoire    : actuelle, minimum et maximum depuis le début (le sac à dos)
#   - Objets     : combien de nœuds existent en ce moment
#   - Collisions : les formes bleues (dessinées par le nœud Dessin, voir debug_dessin.gd)
#   - Vecteurs   : la flèche rouge de la vitesse (velocity) de chaque personnage

var memoire_min : float = INF     # INF = « l'infini » : la première mesure sera forcément plus petite
var memoire_max : float = 0.0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # les chiffres continuent même en pause


# Appelée à chaque image (environ 60 fois par seconde).
func _process(_delta: float) -> void:
	# On mesure la mémoire tout le temps, même panneau caché, pour que min et max soient justes.
	var memoire : float = OS.get_static_memory_usage() / 1048576.0   # octets -> mégaoctets (1 Mo = 1 048 576 octets)
	memoire_min = minf(memoire_min, memoire)
	memoire_max = maxf(memoire_max, memoire)

	if not visible:
		return                                # panneau caché : inutile de réécrire le texte

	$Infos.text = "Images/s : %d\nMémoire : %.1f Mo\n   min %.1f  /  max %.1f\nObjets : %d\nBleu = collisions\nRouge = vecteurs" % [
		Engine.get_frames_per_second(),
		memoire, memoire_min, memoire_max,
		Performance.get_monitor(Performance.OBJECT_NODE_COUNT),
	]
	$Dessin.queue_redraw()                    # on redemande le dessin des collisions et des vecteurs
