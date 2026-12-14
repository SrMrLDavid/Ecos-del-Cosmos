class_name Partidas
extends RefCounted
## Persistencia en 3 ranuras (ORIGIN001-E005). Cada ranura: ranura_N.json (+ .bak la anterior, + .tmp mientras se escribe).
## Formato: {"formato", "suma" (SHA-256 de los datos), "guardado" (hora unix), "datos"}. La suma detecta cortes y corrupción
## que aún sean JSON válido. Escritura segura: se escribe .tmp, se RELEE y valida, luego se rota a .bak y se renombra.
## No conoce la partida en memoria: recibe y devuelve diccionarios (eso lo hace `Partida`).

const RANURAS := 3
const FORMATO := 1
const PREFIJO_CODIGO := "ECOS1:"
const LEGADA := "user://partida.json"
const LEGADA_COPIA := "user://partida.bak"

static var carpeta := "user://partidas/"     # las pruebas la cambian para no tocar partidas reales
static var activa := 1                       # ranura en uso
static var preparado := false

static func ruta(n: int) -> String: return "%sranura_%d.json" % [carpeta, n]
static func ruta_copia(n: int) -> String: return "%sranura_%d.bak" % [carpeta, n]
static func ruta_tmp(n: int) -> String: return "%sranura_%d.tmp" % [carpeta, n]
static func _ruta_indice() -> String: return carpeta + "indice.json"
static func valida(n: int) -> bool: return n >= 1 and n <= RANURAS

# ------------------------------------------------------------------ sobre (formato y suma)
## La suma se calcula sobre la forma que tiene el dato DESPUÉS de pasar por JSON (los enteros se leen como decimales),
## así es la misma al escribir y al leer.
## Analiza JSON sin que el motor imprima errores si el texto es basura (lo normal con archivos dañados o códigos pegados).
static func _json(texto: String) -> Variant:
	var j := JSON.new()
	return j.data if j.parse(texto) == OK else null

static func _suma(datos: Dictionary) -> String:
	var canon: Variant = _json(JSON.stringify(datos, "", true, true))
	return JSON.stringify(canon, "", true, true).sha256_text()

static func envolver(datos: Dictionary) -> String:
	return JSON.stringify({"formato": FORMATO, "suma": _suma(datos), "guardado": int(Time.get_unix_time_from_system()), "datos": datos}, "", true, true)

## La suma detecta corrupción o cortes ACCIDENTALES; no es una firma ni protege contra quien edite los datos a propósito.
## Valida un texto. Devuelve {ok, datos, guardado, error}. error: "" | "ilegible" | "sin_suma" | "suma" | "futuro" | "vacio".
static func interpretar(texto: String) -> Dictionary:
	var r := {"ok": false, "datos": {}, "guardado": 0, "error": ""}
	if texto.strip_edges() == "": r["error"] = "vacio"; return r
	var d: Variant = _json(texto)
	if typeof(d) != TYPE_DICTIONARY or not d.has("datos") or typeof(d["datos"]) != TYPE_DICTIONARY: r["error"] = "ilegible"; return r
	if not d.has("suma") or not d.has("formato"): r["error"] = "sin_suma"; return r
	if int(d["formato"]) > FORMATO: r["error"] = "futuro"; return r
	if str(d["suma"]) != _suma(d["datos"]): r["error"] = "suma"; return r
	r["ok"] = true; r["datos"] = d["datos"]; r["guardado"] = int(d.get("guardado", 0)); return r

# ------------------------------------------------------------------ disco
static func preparar() -> void:
	if preparado: return
	preparado = true
	DirAccess.make_dir_recursive_absolute(carpeta)
	var f := FileAccess.open(_ruta_indice(), FileAccess.READ)
	if f != null:
		var d: Variant = _json(f.get_as_text())
		if typeof(d) == TYPE_DICTIONARY and valida(int(d.get("activa", 1))): activa = int(d["activa"])
	_migrar_legada()

## La partida única de versiones anteriores se COPIA a la primera ranura libre (normalmente la 1; una ranura con archivos,
## aunque estén dañados, cuenta como ocupada y no se toca). Los archivos viejos se renombran a `.migrada` SOLO si la copia
## quedó escrita y verificada; si algo falla, se dejan donde estaban y se reintenta en el próximo arranque.
static func _migrar_legada() -> void:
	if not FileAccess.file_exists(LEGADA) and not FileAccess.file_exists(LEGADA_COPIA): return
	var destino := primera_libre()
	if destino == -1:
		Registro.anotar("aviso", "partida anterior sin migrar: las 3 ranuras están ocupadas; sus archivos no se tocan"); return
	var migrada := false
	for origen in [LEGADA, LEGADA_COPIA]:
		if not FileAccess.file_exists(origen): continue
		var d: Variant = _json(FileAccess.get_file_as_string(origen))
		if typeof(d) == TYPE_DICTIONARY and d.has("semilla") and escribir(destino, d) and leer(destino)["estado"] == "ok":
			Registro.anotar("partida", "migrada la partida anterior (%s) a la ranura %d" % [origen.get_file(), destino]); migrada = true; break
	if not migrada:
		Registro.anotar("aviso", "partida anterior no migrada (ilegible o no se pudo escribir); sus archivos se conservan sin tocar"); return
	var da := DirAccess.open("user://")
	if da != null:
		if FileAccess.file_exists(LEGADA): da.rename("partida.json", "partida.json.migrada")
		if FileAccess.file_exists(LEGADA_COPIA): da.rename("partida.bak", "partida.bak.migrada")

static func _hay_ficheros(n: int) -> bool: return FileAccess.file_exists(ruta(n)) or FileAccess.file_exists(ruta_copia(n))

static func elegir(n: int) -> void:
	if not valida(n): return
	activa = n
	DirAccess.make_dir_recursive_absolute(carpeta)
	var f := FileAccess.open(_ruta_indice(), FileAccess.WRITE)
	if f != null: f.store_string(JSON.stringify({"activa": n})); f.close()

## Escribe `datos` en la ranura de forma segura. Devuelve si quedó guardado y verificado.
static func escribir(n: int, datos: Dictionary) -> bool:
	if not valida(n): Registro.anotar("error", "escribir: ranura %d inválida" % n); return false
	DirAccess.make_dir_recursive_absolute(carpeta)
	var tmp := ruta_tmp(n)
	var f := FileAccess.open(tmp, FileAccess.WRITE)
	if f == null: Registro.anotar("error", "ranura %d: no se pudo crear el archivo temporal" % n); return false
	f.store_string(envolver(datos)); f.close()
	if not interpretar(FileAccess.get_file_as_string(tmp))["ok"]:
		Registro.anotar("error", "ranura %d: lo escrito no se pudo verificar; se conserva lo anterior" % n)
		DirAccess.remove_absolute(tmp); return false
	if FileAccess.file_exists(ruta(n)):
		if interpretar(FileAccess.get_file_as_string(ruta(n)))["ok"]:   # solo se rota si lo actual es bueno: no se pisa una copia sana con basura
			if FileAccess.file_exists(ruta_copia(n)): DirAccess.remove_absolute(ruta_copia(n))
			DirAccess.rename_absolute(ruta(n), ruta_copia(n))
		else:   # principal ilegible o de un formato futuro: se conserva aparte (.danada), nunca se destruye
			if FileAccess.file_exists(ruta(n) + ".danada"): DirAccess.remove_absolute(ruta(n) + ".danada")
			DirAccess.rename_absolute(ruta(n), ruta(n) + ".danada")
	var err := DirAccess.rename_absolute(tmp, ruta(n))
	if err != OK: Registro.anotar("error", "ranura %d: renombrar falló (código %d)" % [n, err]); return false
	return true

## Lee una ranura. estado: "vacia" | "ok" | "copia" (el principal estaba mal y se usó la copia) | "danada" | "futura".
static func leer(n: int) -> Dictionary:
	var r := {"ranura": n, "estado": "vacia", "datos": {}, "guardado": 0}
	if not valida(n) or not _hay_ficheros(n): return r
	var errores: Array = []
	for fuente in [ruta(n), ruta_copia(n)]:
		if not FileAccess.file_exists(fuente): continue
		var i := interpretar(FileAccess.get_file_as_string(fuente))
		if i["ok"]:
			r["estado"] = "ok" if fuente == ruta(n) else "copia"; r["datos"] = i["datos"]; r["guardado"] = i["guardado"]
			if r["estado"] == "copia":
				Registro.anotar("aviso", "ranura %d: el archivo principal estaba dañado; se usó la copia" % n)
				Eventos.emitir(Eventos.RANURA_RECUPERADA, {"ranura": n})
			return r
		errores.append(i["error"])
	r["estado"] = "futura" if "futuro" in errores else "danada"
	Registro.anotar("aviso", "ranura %d: no legible (%s)" % [n, ",".join(errores)])
	return r

static func borrar(n: int) -> void:
	if not valida(n): return
	for r in [ruta(n), ruta_copia(n), ruta_tmp(n), ruta(n) + ".danada"]:
		if FileAccess.file_exists(r): DirAccess.remove_absolute(r)
	Registro.anotar("partida", "ranura %d borrada" % n)

static func usable(n: int) -> bool:
	var e: String = leer(n)["estado"]; return e == "ok" or e == "copia"

static func listar() -> Array:
	var out: Array = []
	for n in range(1, RANURAS + 1):
		var l := leer(n); var d: Dictionary = l["datos"]
		out.append({"ranura": n, "estado": l["estado"], "etapa": str(d.get("etapa", "")), "segundos": float(d.get("segundos", 0.0)),
			"semilla": int(d.get("semilla", 0)), "guardado": int(l["guardado"])})
	return out

## Primera ranura sin partida (-1 si están todas ocupadas).
static func primera_libre() -> int:
	for n in range(1, RANURAS + 1):
		if not _hay_ficheros(n): return n
	return -1

## Ranura donde puede ir una partida nueva: libre; si no hay, una dañada (se conserva copia .danada); si no, una usable
## (la activa si lo es). Nunca una de formato futuro. Devuelve -1 si solo quedan ranuras de formato futuro.
static func ranura_para_nueva() -> int:
	var l := primera_libre()
	if l != -1: return l
	var est := {}
	for e in listar(): est[e["ranura"]] = e["estado"]
	if est.get(activa, "") == "danada": return activa
	for n in range(1, RANURAS + 1):
		if est[n] == "danada": return n
	if est.get(activa, "") == "ok" or est.get(activa, "") == "copia": return activa
	for n in range(1, RANURAS + 1):
		if est[n] == "ok" or est[n] == "copia": return n
	return -1

## Ranura usable más reciente (para continuar cuando la activa falla); -1 si no hay.
static func mas_reciente() -> int:
	var mejor := -1; var t := -1
	for e in listar():
		if (e["estado"] == "ok" or e["estado"] == "copia") and e["guardado"] > t: t = e["guardado"]; mejor = e["ranura"]
	return mejor

# ------------------------------------------------------------------ exportar / importar (texto para copiar y pegar)
static func exportar(n: int) -> String:
	var l := leer(n)
	if l["estado"] != "ok" and l["estado"] != "copia": return ""
	var bytes := envolver(l["datos"]).to_utf8_buffer()
	return PREFIJO_CODIGO + Marshalls.raw_to_base64(bytes.compress(FileAccess.COMPRESSION_DEFLATE))

## Valida un código exportado. {ok, datos, error} con error "formato" | "ilegible" | "suma" | "futuro" | "sin_suma".
static func leer_codigo(codigo: String) -> Dictionary:
	var t := codigo.strip_edges()
	if not t.begins_with(PREFIJO_CODIGO): return {"ok": false, "datos": {}, "error": "formato"}
	var cuerpo := t.trim_prefix(PREFIJO_CODIGO)
	if cuerpo.length() > 2_000_000: return {"ok": false, "datos": {}, "error": "formato"}   # tope: un código enorme no agota memoria
	var rx := RegEx.new(); rx.compile("^[A-Za-z0-9+/]+={0,2}$")
	if rx.search(cuerpo) == null: return {"ok": false, "datos": {}, "error": "ilegible"}
	if cuerpo.length() % 4 != 0: return {"ok": false, "datos": {}, "error": "ilegible"}   # base64 válido siempre es múltiplo de 4 (evita errores del motor con códigos cortados)
	var crudo := Marshalls.base64_to_raw(cuerpo)
	if crudo.is_empty(): return {"ok": false, "datos": {}, "error": "ilegible"}
	var bytes := crudo.decompress_dynamic(4_000_000, FileAccess.COMPRESSION_DEFLATE)   # tope de tamaño descomprimido
	if bytes.is_empty(): return {"ok": false, "datos": {}, "error": "ilegible"}
	var i := interpretar(bytes.get_string_from_utf8())
	return {"ok": i["ok"], "datos": i["datos"], "error": i["error"]}

## Importa un código a una ranura. Si la ranura ya tiene archivos NO la reemplaza (error "ocupada") salvo que quien llama
## pase `reemplazar = true` después de que el jugador lo confirme.
static func importar(codigo: String, n: int, reemplazar: bool = false) -> Dictionary:
	if not valida(n): return {"ok": false, "datos": {}, "error": "ranura"}
	var l := leer_codigo(codigo)
	if not l["ok"]: return l
	var datos: Dictionary = Partida.migrar(l["datos"])
	if not datos.has("semilla") or int(datos.get("version", 0)) > Partida.VERSION: return {"ok": false, "datos": {}, "error": "futuro" if int(datos.get("version", 0)) > Partida.VERSION else "ilegible"}
	if _hay_ficheros(n) and not reemplazar: return {"ok": false, "datos": {}, "error": "ocupada"}
	if not escribir(n, datos): return {"ok": false, "datos": {}, "error": "disco"}
	return {"ok": true, "datos": datos, "error": ""}
