extends Node

# Entrada 011 — Vista fantasma de construccion.
# Muestra la pieza seleccionada en la posicion exacta donde se colocaria:
# verde = valida, roja = no valida (el motivo aparece bajo la mira).
# La evaluacion es la misma funcion que usa la colocacion real (evaluar_colocacion del host),
# asi que lo que ves es exactamente lo que se construye.

var id_modulo: String = "fantasma"
var host = null
var malla: MeshInstance3D = null
var mat_ok: StandardMaterial3D = null
var mat_mal: StandardMaterial3D = null
var tamano_actual: Vector3 = Vector3.ZERO


func iniciar(h) -> void:
	host = h
	malla = MeshInstance3D.new()
	malla.name = "PiezaFantasma"
	malla.mesh = BoxMesh.new()
	malla.visible = false
	malla.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mat_ok = crear_material(Color(0.25, 1.0, 0.45, 0.42))
	mat_mal = crear_material(Color(1.0, 0.25, 0.25, 0.42))
	malla.material_override = mat_mal
	host.add_child(malla)


func crear_material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = color
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	return material


func _process(_delta: float) -> void:
	if host == null or malla == null:
		return
	var construyendo: bool = bool(host.get("modo_construccion"))
	if not construyendo or bool(host.call("entrada_bloqueada")):
		malla.visible = false
		host.set("mensaje_fantasma", "")
		return
	var resultado: Dictionary = host.call("obtener_objetivo")
	var id_pieza: String = str(host.get("pieza_construccion_seleccionada"))
	var evaluacion: Dictionary = host.call("evaluar_colocacion", id_pieza, resultado)
	var valida: bool = bool(evaluacion.get("valida", false))
	if evaluacion.has("posicion"):
		var rotacion: int = int(evaluacion.get("rotacion", 0))
		var definicion: Dictionary = host.call("definir_pieza", id_pieza, rotacion)
		var tamano: Vector3 = definicion["tamano"]
		if tamano != tamano_actual:
			(malla.mesh as BoxMesh).size = tamano * 1.03
			tamano_actual = tamano
		malla.global_position = evaluacion["posicion"]
		malla.material_override = mat_ok if valida else mat_mal
		malla.visible = true
	else:
		malla.visible = false
	var prefijo: String = "[OK] " if valida else "[NO] "
	host.set("mensaje_fantasma", prefijo + str(evaluacion.get("mensaje", "")))


func texto_depuracion() -> String:
	return "fantasma: " + ("visible" if malla != null and malla.visible else "oculto")
