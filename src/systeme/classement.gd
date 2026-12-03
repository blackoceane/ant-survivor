extends Node

# CLASSEMENT — AUTOLOAD 
# 1- Il chronomètre la partie entière (jardin + grotte + reine), pas seulement un niveau
# 2- Il garde les 5 meilleurs temps (le plus PETIT temps gagne) dans un fichier JSON
# 3- Sauvegarder la partie (niveau atteint + chrono)
#  user:// = un dossier personnel du joueur que Godot choisit (il reste même si on quitte le jeu)

const FICHIER = "user://classement.json"
const TAILLE_MAX = 5 # nombre de temps qui sont dans le classement 
const SCENE_RECORD = "res://interface/menus/nouveau_record.tscn"

# SAUVEGARDE DE LA PARTIE (un seul emplacement, pas de nom) : le niveau atteint + le chrono
const FICHIER_PARTIE = "user://sauvegarde.json"
const SCENES_NIVEAUX = {1: "res://main.tscn", 2: "res://niveaux/grotte/grotte.tscn", 3: "res://niveaux/reine/salle_reine.tscn"}   

var temps : float = 0.0           # secondes écoulées depuis JOUER
var en_cours : bool = false       # vrai pendant une partie (faux dans les menus)
var temps_debut_niveau : float = 0.0   # le chrono au moment où le niveau actuel a commencé
var scores : Array = []           # ex. [{"nom": "OCE", "temps": 312.4}, ...] du meilleur au moins bon


func _ready() -> void:
	charger()
	# À chaque nouvelle scène (niveau suivant, triche, continuer...), on note le chrono de départ.
	get_tree().scene_changed.connect(_on_scene_changed)


func _on_scene_changed() -> void:
	temps_debut_niveau = temps


# RECOMMENCER (Game Over ou Pause) : le chrono revient à ce qu'il était au début du niveau
# (0 dans le jardin), puis on recharge le niveau.
func recommencer_niveau() -> void:
	temps = temps_debut_niveau
	get_tree().paused = false
	get_tree().reload_current_scene()


# Le chrono avance seulement pendant une partie. Ce nœud se met en pause avec le jeu
# (process_mode par défaut) : pendant la pause, le chrono s'arrête aussi.
func _process(delta: float) -> void:
	if en_cours:
		temps += delta


#  le chrono repart de zéro.
func nouvelle_partie() -> void:
	temps = 0.0
	en_cours = true


# Appelée quand la partie est gagnée (fin du jeu, ou triche F9) : on arrête le chrono
# et on ouvre l'écran où le joueur écrit ses 3 lettres.
func partie_gagnee() -> void:
	en_cours = false
	get_tree().paused = false
	get_tree().change_scene_to_file(SCENE_RECORD)


# Ajoute un score, trie du plus rapide au plus lent, garde les 5 premiers, puis sauvegarde.
func ajouter(nom : String, secondes : float) -> void:
	scores.append({"nom": nom, "temps": secondes})
	scores.sort_custom(func(a, b): return a["temps"] < b["temps"])
	if scores.size() > TAILLE_MAX:
		scores.resize(TAILLE_MAX)
	sauvegarder()


# Transforme des secondes en texte « mm:ss » (comme le chrono du HUD).
func en_texte(secondes : float) -> String:
	var s : int = int(secondes)
	return "%02d:%02d" % [floori(s / 60.0), s % 60]   # minutes (arrondi vers le bas) : secondes


func sauvegarder() -> void:
	var f = FileAccess.open(FICHIER, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify(scores))

#creation du fichier 
func charger() -> void:
	if not FileAccess.file_exists(FICHIER):
		return                            # première partie : pas encore de fichier
	var f = FileAccess.open(FICHIER, FileAccess.READ)
	var donnees = JSON.parse_string(f.get_as_text())
	if donnees is Array:
		scores = donnees


# ---------- SAUVEGARDE DE LA PARTIE ----------

# Écrit { "niveau": 2, "temps": 134.5 } dans user://sauvegarde.json (l'ancienne sauvegarde est remplacée).
func sauvegarder_partie(niveau : int) -> void:
	var f = FileAccess.open(FICHIER_PARTIE, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify({"niveau": niveau, "temps": temps}))


# Vrai s'il existe une sauvegarde : le menu s'en sert pour montrer (ou cacher) le bouton CONTINUER.
func a_une_sauvegarde() -> bool:
	return FileAccess.file_exists(FICHIER_PARTIE)


# Relit la sauvegarde, remet le chrono où il était, et ouvre le bon niveau.
func continuer_partie() -> void:
	var f = FileAccess.open(FICHIER_PARTIE, FileAccess.READ)
	var donnees = JSON.parse_string(f.get_as_text())
	if not donnees is Dictionary:
		return                                    # fichier abîmé : on ne fait rien
	temps = donnees["temps"]
	en_cours = true
	var niveau : int = int(donnees["niveau"])     # le JSON rend 2.0 : on le remet en nombre entier
	get_tree().paused = false
	if not ResourceLoader.exists(SCENES_NIVEAUX.get(niveau, "")):
		niveau = 2                                  # sécurité : scène introuvable -> on reprend à la grotte
	get_tree().change_scene_to_file(SCENES_NIVEAUX[niveau])
