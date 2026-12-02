extends BaseState
class_name AmiParle

@export var fourmi : FourmiAmi

func enter():
	fourmi.velocity = Vector2.ZERO
	fourmi.anim.play("idle_down")   # pendant le dialogue elle est en idle

func update(_delta: float) -> void:
	# Le dialogue démarre tout seul quand l'enfant est proche (pas de bouton)
	if (fourmi.distance_player() < fourmi.distance_parler and not fourmi.dialogue_fini):
		fourmi.dialogue_fini = true   # AVANT le dialogue : sinon il recommencerait à l'image suivante
		await Dialogue.dire([
			["L'AMIE FOURMI", "Abdoul ! Merci... J'ai bien cru que c'était la fin."],
			["ABDOUL", "Qu'est-ce qui leur arrive ? On dirait des zombies !"],
			["L'AMIE FOURMI", "Une maladie verte. Elle rend mes sœurs folles, une par une..."],
			["L'AMIE FOURMI", "Et elle descend vers le fond du nid... là où vit notre reine."],
			["ABDOUL", "Alors on y va ensemble. Montre-moi le chemin !"],
		])
	if (fourmi.dialogue_fini):
		Transitioned.emit(self, "Suit")
