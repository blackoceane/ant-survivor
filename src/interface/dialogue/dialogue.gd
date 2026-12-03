extends CanvasLayer


# Chaque ligne = [qui parle, ce qu'il dit]. Le jeu est en pause pendant le dialogue.
# Entrée / Espace / bouton A : la 1re fois, tout le texte s'affiche ; la 2e fois, phrase suivante.

signal fini                                   # crié quand toutes les phrases ont été lues

const VITESSE_LETTRES : float = 0.03          # secondes par lettre (plus petit = plus rapide)

var lignes : Array = []                       # les phrases à dire
var index : int = 0                           # le numéro de la phrase en cours (0, 1, 2...)


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # le dialogue marche même quand le jeu est en pause


# Appelée par les niveaux : montre les phrases une par une, et attend la fin.
func dire(liste : Array) -> void:
	lignes = liste
	index = 0
	get_tree().paused = true                  # tout se fige pendant qu'on parle
	visible = true
	afficher_ligne()
	await fini                                # celui qui a appelé dire() attend ici


# Affiche la phrase numéro « index », lettre par lettre.
func afficher_ligne() -> void:
	var ligne : Array = lignes[index]
	$Parchemin/Nom.text = ligne[0]            # qui parle
	$Parchemin/Texte.text = ligne[1]          # ce qu'il dit
	$Parchemin/Texte.visible_ratio = 0.0      # aucune lettre visible au début
	var duree : float = ligne[1].length() * VITESSE_LETTRES
	create_tween().tween_property($Parchemin/Texte, "visible_ratio", 1.0, duree)


# La touche Entrée / Espace / bouton A.
func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return                                # personne ne parle : on laisse la touche au jeu
	if event.is_action_pressed("ui_accept"):
		get_viewport().set_input_as_handled() # la touche est pour nous (l'enfant ne tire pas)
		if $Parchemin/Texte.visible_ratio < 1.0:
			$Parchemin/Texte.visible_ratio = 1.0   # la phrase n'est pas finie : on l'affiche d'un coup
		else:
			index += 1
			if index < lignes.size():
				afficher_ligne()              # phrase suivante
			else:
				fermer()                      # plus de phrases


func fermer() -> void:
	visible = false
	get_tree().paused = false
	fini.emit()                               # celui qui attendait repart
