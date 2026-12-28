class_name BibliotecaMaterialesArquitectura
extends RefCounted
## Biblioteca PBR bajo demanda para construcción, refugios, caminos y edificios.
## Los mapas originales Poly Haven son CC0. No se usan como textura universal del terreno.
## Calidad 0: albedo; 1: albedo + normal; 2: albedo + normal + ORM.

const RUTA := "res://recursos_materiales/arquitectura/"
const CALIDAD_BAJA := 0
const CALIDAD_MEDIA := 1
const CALIDAD_ALTA := 2
const DEFINICIONES := {
	"brick_wall_005": {
		"nombre": "Mampostería artesanal", "uso": "Paredes de ladrillo y piedra trabajada",
		"tinte": Color(0.91, 0.80, 0.68), "escala": 2.0, "fuerza_normal": 0.38
	},
	"concrete_wall_008": {
		"nombre": "Hormigón envejecido", "uso": "Cimientos y soportes estructurales",
		"tinte": Color(0.83, 0.79, 0.70), "escala": 2.2, "fuerza_normal": 0.34
	},
	"plastered_wall_02": {
		"nombre": "Revoque cálido", "uso": "Acabados de refugios y edificios",
		"tinte": Color(0.92, 0.84, 0.70), "escala": 2.0, "fuerza_normal": 0.30
	},
	"damaged_plaster": {
		"nombre": "Revoque erosionado", "uso": "Ruinas, daños y estructuras antiguas",
		"tinte": Color(0.82, 0.72, 0.60), "escala": 2.0, "fuerza_normal": 0.42
	},
	"asphalt_03": {
		"nombre": "Pavimento mineral", "uso": "Caminos, plataformas y superficies industriales",
		"tinte": Color(0.70, 0.68, 0.63), "escala": 3.0, "fuerza_normal": 0.32
	}
}

static func listar_ids() -> Array:
	var ids: Array = DEFINICIONES.keys()
	ids.sort()
	return ids

static func definicion(id: String) -> Dictionary:
	if not DEFINICIONES.has(id):
		return {}
	return DEFINICIONES[id].duplicate(true)

static func crear_material(id: String, calidad: int = CALIDAD_ALTA, tinte_extra: Color = Color.WHITE) -> BaseMaterial3D:
	if not DEFINICIONES.has(id):
		push_warning("BibliotecaMaterialesArquitectura: material desconocido '%s'." % id)
		return null
	var d: Dictionary = DEFINICIONES[id]
	var base := RUTA + id
	var albedo := ResourceLoader.load(base + "_diff_1k.webp", "", ResourceLoader.CACHE_MODE_IGNORE) as Texture2D
	if albedo == null:
		push_warning("BibliotecaMaterialesArquitectura: falta el albedo de %s." % id)
		return null

	var nivel := clampi(calidad, CALIDAD_BAJA, CALIDAD_ALTA)
	var material: BaseMaterial3D
	if nivel >= CALIDAD_ALTA:
		material = ORMMaterial3D.new()
	else:
		material = StandardMaterial3D.new()
	material.albedo_texture = albedo
	material.albedo_color = d["tinte"] * tinte_extra
	material.uv1_scale = Vector3.ONE * float(d["escala"])
	material.roughness = 0.92
	material.metallic = 0.0

	if nivel >= CALIDAD_MEDIA:
		var normal := ResourceLoader.load(base + "_nor_gl_1k.webp", "", ResourceLoader.CACHE_MODE_IGNORE) as Texture2D
		if normal:
			material.normal_enabled = true
			material.normal_texture = normal
			material.normal_scale = float(d["fuerza_normal"])
		else:
			push_warning("BibliotecaMaterialesArquitectura: mapa normal ausente para %s." % id)

	if nivel >= CALIDAD_ALTA:
		var orm := ResourceLoader.load(base + "_arm_1k.webp", "", ResourceLoader.CACHE_MODE_IGNORE) as Texture2D
		var material_orm := material as ORMMaterial3D
		if orm and material_orm:
			material_orm.orm_texture = orm
		else:
			push_warning("BibliotecaMaterialesArquitectura: mapa ARM/ORM ausente para %s." % id)
	return material
