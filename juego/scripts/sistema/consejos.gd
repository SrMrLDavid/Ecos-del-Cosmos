class_name Consejos
extends RefCounted
## Consejos y curiosidades de la pantalla de carga. Todo es cierto respecto al juego actual.

const LISTA := [
	["Cuerpo", "Cada molécula que recoges te da ADN, y el ADN sirve para evolucionar."],
	["Cuerpo", "Tu membrana se repara sola cuando no hay peligro cerca. No te quedes sobre la chimenea."],
	["Cuerpo", "El flagelo te hace nadar más rápido; los cilios, girar con más precisión."],
	["Cuerpo", "Las espinas reducen el daño que sufre tu membrana."],
	["Cuerpo", "Cada parte nueva crece poco a poco: tu cuerpo no cambia de golpe."],
	["Mundo", "El universo siempre es el mismo, pero cada partida nueva trae un planeta distinto."],
	["Mundo", "Dónde nace la vida depende del planeta: fondo marino, charcos de marea, volcanes o hielo."],
	["Mundo", "Los planetas con lunas tienen mareas, y las mareas mueven el agua de las pozas."],
	["Mundo", "La luz ultravioleta daña tu membrana cerca de la superficie. Un fotorreceptor ayuda."],
	["Mundo", "Bajo el hielo el frío te ralentiza, salvo cerca de la grieta caliente."],
	["Eco", "El Eco no es un mensaje todavía: tu célula solo siente que algo vibra."],
	["Eco", "El mecanorreceptor te muestra de dónde viene cada pulso."],
	["Eco", "Los pulsos llegan cada pocos segundos como una esfera que crece desde muy lejos."],
	["Eco", "Nadie sabe qué es el Eco. Quizá lo descubras cuando seas capaz de entenderlo."],
	["Controles", "Puedes subir y bajar con los botones ▲ ▼ del móvil, o con Q y E en el teclado."],
	["Controles", "Arrastra el lado derecho de la pantalla para mirar alrededor. En PC, usa el ratón."],
	["Controles", "La rueda del ratón acerca y aleja la cámara."],
	["Ciencia", "Los océanos con chimeneas hidrotermales son una de las hipótesis más sólidas del origen de la vida."],
	["Ciencia", "Las moléculas orgánicas como aminoácidos y lípidos se forman sin vida en la química del planeta."],
	["Ciencia", "Los lípidos forman membranas solos, como las burbujas de jabón. Así pudo empezar la primera célula."],
]

static func aleatorio(rng: RandomNumberGenerator) -> Array:
	return LISTA[rng.randi() % LISTA.size()]
