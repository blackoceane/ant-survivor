shader_type canvas_item;

// BRUME VERTE (le pesticide) qui flotte dans la salle de la reine.
// Un shader = un petit programme lancé par la carte graphique pour CHAQUE pixel.
// Il répond à une seule question : « de quelle couleur est ce pixel ? »

// Réglables dans l'Inspecteur (Shader Parameters) :
uniform sampler2D bruit : repeat_enable;                   // les « nuages » : une texture de bruit (NoiseTexture2D, Seamless)
uniform vec4 couleur : source_color = vec4(0.49, 1.0, 0.31, 0.4);   // vert pesticide, à moitié transparent
uniform vec2 vitesse = vec2(0.02, 0.01);                   // la brume glisse doucement vers la droite et le bas

void fragment() {
	// 1. On lit le bruit à l'endroit du pixel (UV), décalé avec le temps (TIME) : les nuages bougent
	float nuage = texture(bruit, UV + TIME * vitesse).r;
	// 2. Le pixel prend la couleur verte, plus ou moins transparent selon le nuage
	COLOR = vec4(couleur.rgb, nuage * couleur.a);
}
