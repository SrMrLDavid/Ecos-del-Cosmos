class_name Calidad
extends RefCounted
## Perfiles de calidad (datos/calidad.json) y degradación automática por FPS.
## Ajustes decide el nivel base (manual o por dispositivo); aquí se leen sus parámetros y se aplica el recorte dinámico.
## El recorte solo actúa en modo "auto": si el jugador fija una calidad, se respeta.

const NOMBRES := ["baja", "media", "alta"]
static var vigilante: VigilanteCalidad = null
static var ultima_accion := ""

static func perfil(nivel: int) -> Dictionary:
	return Datos.obtener("calidad", NOMBRES[clampi(nivel, 0, 2)])

## Nivel efectivo = base (Ajustes) menos el recorte automático.
static func nivel() -> int:
	var base := Ajustes.nivel()
	if Ajustes.calidad != "auto" or vigilante == null: return base
	return clampi(base - vigilante.recorte, 0, 2)

static func perfil_actual() -> Dictionary: return perfil(nivel())

static func _asegurar() -> void:
	if vigilante != null: return
	vigilante = VigilanteCalidad.new(Datos.seccion("calidad", "vigilante"))
	vigilante.escala_min = float(perfil(Ajustes.nivel()).get("escala_3d_min", 0.6))

## Llamar cada fotograma (lo hace el autoload Cargador). `vp` es el viewport raíz.
static func paso(dt: float, vp: Viewport) -> void:
	_asegurar()
	if Ajustes.calidad != "auto":
		if vp != null and not is_equal_approx(vp.scaling_3d_scale, 1.0): vp.scaling_3d_scale = 1.0
		return
	var accion := vigilante.registrar(dt, Ajustes.nivel())
	if accion == "": return
	ultima_accion = accion
	Registro.anotar("calidad", "%s · %.0f FPS · escala %.2f · recorte %d" % [accion, vigilante.ultimo_fps, vigilante.escala, vigilante.recorte])
	Eventos.emitir(Eventos.CALIDAD_CAMBIADA, {"accion": accion, "escala": vigilante.escala, "recorte": vigilante.recorte}, false)
	aplicar(vp)

static func aplicar(vp: Viewport) -> void:
	if vp == null: return
	_asegurar()
	vp.scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR
	vp.scaling_3d_scale = vigilante.escala if Ajustes.calidad == "auto" else 1.0

## Para pruebas y para cuando el jugador cambia de calidad.
static func reiniciar() -> void:
	if vigilante != null: vigilante.reiniciar()
	ultima_accion = ""
