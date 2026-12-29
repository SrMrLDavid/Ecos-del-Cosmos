class_name EcosPerfilPresentacion
extends RefCounted
## Presupuesto declarativo para VFX/animación/audio. No configura el proyecto ni cambia la calidad actual.

const NIVELES := ["bajo", "medio", "alto"]

var nivel: String = "bajo"
var max_particulas: int = 48
var max_eventos_simultaneos: int = 8
var permitir_postprocesado: bool = false
var permitir_sombras_dinamicas: bool = false
var distancia_detalle: float = 24.0
var escala_audio: float = 1.0

static func crear(nivel_solicitado: String) -> EcosPerfilPresentacion:
	var perfil := EcosPerfilPresentacion.new()
	match nivel_solicitado:
		"medio":
			perfil.nivel = "medio"
			perfil.max_particulas = 160
			perfil.max_eventos_simultaneos = 16
			perfil.permitir_postprocesado = false
			perfil.permitir_sombras_dinamicas = true
			perfil.distancia_detalle = 48.0
		"alto":
			perfil.nivel = "alto"
			perfil.max_particulas = 420
			perfil.max_eventos_simultaneos = 28
			perfil.permitir_postprocesado = true
			perfil.permitir_sombras_dinamicas = true
			perfil.distancia_detalle = 80.0
		_:
			perfil.nivel = "bajo"
	return perfil

func limitar_particulas(solicitadas: int) -> int:
	return clampi(solicitadas, 0, max_particulas)

func permitir_evento(actuales: int, importante: bool = false) -> bool:
	if actuales < max_eventos_simultaneos:
		return true
	return importante and actuales < max_eventos_simultaneos + 2
