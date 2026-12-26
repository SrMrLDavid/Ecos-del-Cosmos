extends SceneTree
## Herramienta (no es prueba): escribe WAV de todos los efectos y ambientes para que el PO los escuche en su equipo.
## Uso: godot --headless --path juego --script res://pruebas/exportar_audio.gd -- <carpeta de salida>
func _init() -> void:
	var args := OS.get_cmdline_user_args(); var dir := args[0] if args.size() > 0 else "/tmp/audio_muestras"
	DirAccess.make_dir_recursive_absolute(dir)
	var f := FileAccess.open("res://datos/sonidos.json", FileAccess.READ); var d: Dictionary = JSON.parse_string(f.get_as_text()); f.close()
	for id in d["efectos"]:
		var r: Dictionary = d["efectos"][id]
		if r.has("archivo"): continue
		_wav(dir + "/efecto_%s.wav" % id, Sintesis.efecto(r, Sintesis.TASA_EFECTOS, absi(id.hash()) % 100000 + 1), Sintesis.TASA_EFECTOS)
	for h in d["ambientes"]:
		var m := Sintesis.ambiente(d["ambientes"][h], Sintesis.TASA_AMBIENTE, absi(h.hash()) % 100000 + 1)
		var tres := PackedFloat32Array()      # tres vueltas seguidas: así se oye si el empalme del bucle es limpio
		for k in 3: tres.append_array(m)
		_wav(dir + "/ambiente_%s_x3.wav" % h, tres, Sintesis.TASA_AMBIENTE)
	quit()

func _wav(ruta: String, m: PackedFloat32Array, tasa: int) -> void:
	var pcm := Sintesis.a_pcm16(m); var f := FileAccess.open(ruta, FileAccess.WRITE)
	f.store_buffer("RIFF".to_ascii_buffer()); f.store_32(36 + pcm.size()); f.store_buffer("WAVEfmt ".to_ascii_buffer())
	f.store_32(16); f.store_16(1); f.store_16(1); f.store_32(tasa); f.store_32(tasa * 2); f.store_16(2); f.store_16(16)
	f.store_buffer("data".to_ascii_buffer()); f.store_32(pcm.size()); f.store_buffer(pcm); f.close()
