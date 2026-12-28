class_name EcosAdaptadorMaterialOrganico
extends RefCounted
## Aplica un perfil biológico sobre un material Godot ya existente.
## No crea otra biblioteca, no carga texturas por su cuenta y no reemplaza TemaArtesanal
## ni BibliotecaMaterialesArquitectura. La variación cromática queda como parámetro
## para el generador de vértices/texturas que la consuma.

static func aplicar(
	material: BaseMaterial3D,
	perfil: EcosPerfilMaterialOrganico,
	color_base: Color = Color.WHITE,
	mapa_normal: Texture2D = null
) -> Dictionary:
	if material == null or perfil == null:
		return {"ok": false, "error": "Se necesita un material y un perfil."}

	var errores := perfil.validar()
	if not errores.is_empty():
		return {"ok": false, "errores": Array(errores)}

	var translucidez := clampf(perfil.translucidez, 0.0, 1.0)
	material.albedo_color = Color(
		color_base.r,
		color_base.g,
		color_base.b,
		1.0 - translucidez * 0.65
	)
	material.roughness = clampf(perfil.rugosidad, 0.0, 1.0)
	material.metallic = 0.0
	material.transparency = (
		BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
		if translucidez > 0.01
		else BaseMaterial3D.TRANSPARENCY_DISABLED
	)
	material.cull_mode = (
		BaseMaterial3D.CULL_DISABLED
		if perfil.usar_doble_cara
		else BaseMaterial3D.CULL_BACK
	)
	material.emission_enabled = perfil.emision > 0.0
	if perfil.emision > 0.0:
		material.emission = color_base
		material.emission_energy_multiplier = perfil.emision

	var relieve_aplicado := false
	if mapa_normal != null and perfil.relieve > 0.0:
		material.normal_enabled = true
		material.normal_texture = mapa_normal
		material.normal_scale = perfil.relieve
		relieve_aplicado = true

	return {
		"ok": true,
		"material": material,
		"variacion_color": perfil.variacion_color,
		"relieve_aplicado": relieve_aplicado,
		"relieve_pendiente": perfil.relieve > 0.0 and not relieve_aplicado
	}
