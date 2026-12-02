extends Control

# Écran « BRAVO ! » à la fin d'une partie gagnée : le joueur écrit 3 lettres, comme sur
# une vraie borne d'arcade (pas de clavier complet, seulement les flèches et Entrée).

const ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
var lettres : Array = [0, 0, 0]   # le numéro de chaque lettre dans l'ALPHABET (0 = A)
var case_choisie : int = 0        # la case qu'on modifie (0, 1 ou 2)


func _ready() -> void:
	$CenterContainer/VBoxContainer/Temps.text = "TON TEMPS : " + Classement.en_texte(Classement.temps)
	afficher()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("haut"):
		lettres[case_choisie] = (lettres[case_choisie] + 1) % 26     # après Z, on revient à A
	elif event.is_action_pressed("bas"):
		lettres[case_choisie] = (lettres[case_choisie] + 25) % 26    # avant A, on revient à Z
	elif event.is_action_pressed("droite"):
		case_choisie = mini(case_choisie + 1, 2)
	elif event.is_action_pressed("gauche"):
		case_choisie = maxi(case_choisie - 1, 0)
	elif event.is_action_pressed("ui_accept"):
		valider()
		return
	else:
		return
	$SonClic.play()
	afficher()


# Écrit les 3 lettres ; la case choisie est entre crochets : [O] C E
func afficher() -> void:
	var morceaux : Array = []
	for i in 3:
		var l : String = ALPHABET[lettres[i]]
		morceaux.append("[" + l + "]" if i == case_choisie else " " + l + " ")
	$CenterContainer/VBoxContainer/Lettres.text = "".join(morceaux)


# Entrée : on enregistre le score puis on montre l'écran de fin (rejouer / menu / quitter).
func valider() -> void:
	set_process_unhandled_input(false)   # on ne peut valider qu'une fois
	var nom : String = ""
	for n in lettres:
		nom += ALPHABET[n]
	Classement.ajouter(nom, Classement.temps)
	$SonClic.play()
	await $SonClic.finished
	get_tree().change_scene_to_file("res://interface/fins/fin_partie.tscn")
