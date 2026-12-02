extends Node2D

# FIN 1 : la reine est guérie !

func _ready() -> void:
	# 1. Le fondu d'ouverture
	$Musique.play()
	$SonGuerison.play()
	var t = create_tween()
	t.tween_property($Textes/Noir, "modulate:a", 0.0, 1.0)     # le noir s'efface
	t.tween_property($Textes/Titre, "modulate:a", 1.0, 0.6)    # puis le titre apparaît
	await t.finished
	# 2. Le dialogue
	await Dialogue.dire([
		["LA REINE", "Où... où suis-je ? Ma tête ne brûle plus..."],
		["ABDOUL", "Vous étiez malade, Majesté. Vos graines vous ont guérie !"],
	    ["LA REINE", "Merci, petit humain. Mais écoute-moi bien..."],
	    ["LA REINE", "Cette maladie n'est pas née ici. Elle vient d'en haut, de la grande maison."],
	    ["LA REINE", "Chaque matin, une fumée verte tombe sur le jardin. Puis mes filles tombent malades."],
	    ["ABDOUL", "Une fumée verte... depuis la maison de mon grand-père ?"],
	    ["ABDOUL", "Le pesticide ! Il en met partout pour protéger ses légumes..."],
	    ["ABDOUL", "Je dois lui parler. Il ne sait pas qu'il empoisonne tout le jardin !"],
	    ["LA REINE", "Va, petit humain. La colonie te doit la vie."],
	])