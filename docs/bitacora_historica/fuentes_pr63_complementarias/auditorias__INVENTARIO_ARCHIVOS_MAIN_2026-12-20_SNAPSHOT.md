<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/INVENTARIO_ARCHIVOS_MAIN_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 269c94dcabc564a4d6d4c3a1db280fe8e6686c3e. Copia preservada sin cambiar su estado de autoridad. -->

# Inventario estructural de archivos — Ecos del Cosmos (main)

**Corte:** 2026-12-20. **SHA de árbol:** consulta recursiva de `main`. **Resultado:** 273 entradas = 240 archivos + 33 carpetas; árbol no truncado.

Este documento enumera rutas y formatos para navegación y auditoría. No afirma que cada archivo haya sido leído, ejecutado o validado. El contenido binario de ZIP/capturas/audio no se interpreta solo por su presencia en el árbol.

## Resumen por área

| Área | Archivos | Alcance |
|---|---:|---|
| `juego/` | 119 | Proyecto activo en main: scripts, escenas, datos, pruebas, audio, fuentes |
| `archivo/` | 74 | GENESIS/EON y referencias históricas; no reactivar automáticamente |
| `docs/` | 42 | Documentación, capturas y diseños |
| `herramientas/` | 2 | Scripts Python para componer audio/música |
| raíz | 3 | README, progreso, gitignore |

## Extensiones

| Extensión | Archivos |
|---|---:|
| `.gd` | 72 |
| `.uid` | 51 |
| `.md` | 23 |
| `.png` | 22 |
| `.tscn` | 18 |
| `.json` | 15 |
| `.import` | 10 |
| `.txt` | 7 |
| `.ogg` | 7 |
| `.zip` | 4 |
| `.gitignore` | 2 |
| `.svg` | 2 |
| `.godot` | 2 |
| `.py` | 2 |
| `.editorconfig` | 1 |
| `.gitattributes` | 1 |
| `.ttf` | 1 |

## Rutas por área

### .gitignore (1 archivos)

- `.gitignore`

### PROGRESO.md (1 archivos)

- `PROGRESO.md`

### README.md (1 archivos)

- `README.md`

### archivo (74 archivos)

- `archivo/EON/entrada_004_origen_2d/origen_vida.gd`
- `archivo/EON/entrada_004_origen_2d/sim_origen.gd`
- `archivo/EON/entrada_008_criatura_sdf/criatura_sdf.gd`
- `archivo/GENESIS/SHA256.txt`
- `archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md`
- `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt`
- `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`
- `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip`
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_010.zip`
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_023_Parqueadero_Integrado_Protocolo_Umbral.zip`
- `archivo/GENESIS/entregas/Ecos_prototipo_temprano_octubre.zip`
- `archivo/GENESIS/proyecto_entrada_023/.editorconfig`
- `archivo/GENESIS/proyecto_entrada_023/.gitattributes`
- `archivo/GENESIS/proyecto_entrada_023/.gitignore`
- `archivo/GENESIS/proyecto_entrada_023/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_14-10-2026.txt`
- `archivo/GENESIS/proyecto_entrada_023/data/audio_notas.json`
- `archivo/GENESIS/proyecto_entrada_023/data/catalogo_materiales.json`
- `archivo/GENESIS/proyecto_entrada_023/data/ecos.json`
- `archivo/GENESIS/proyecto_entrada_023/data/elementos_base.json`
- `archivo/GENESIS/proyecto_entrada_023/data/misiones/puerta_umbral.json`
- `archivo/GENESIS/proyecto_entrada_023/data/perfiles_planetarios.json`
- `archivo/GENESIS/proyecto_entrada_023/data/recetas.json`
- `archivo/GENESIS/proyecto_entrada_023/data/refugios.json`
- `archivo/GENESIS/proyecto_entrada_023/data/suelos.json`
- `archivo/GENESIS/proyecto_entrada_023/data/tecnologia.json`
- `archivo/GENESIS/proyecto_entrada_023/data/vegetacion.json`
- `archivo/GENESIS/proyecto_entrada_023/icon.svg`
- `archivo/GENESIS/proyecto_entrada_023/icon.svg.import`
- `archivo/GENESIS/proyecto_entrada_023/project.godot`
- `archivo/GENESIS/proyecto_entrada_023/scenes/demostraciones/cispph_control_parqueaderos.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/demostraciones/cispph_control_parqueaderos.tscn`
- `archivo/GENESIS/proyecto_entrada_023/scenes/eco_naciente.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/eco_naciente.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/fondo_espacial.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/fondo_espacial.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/fondo_espacial.tscn`
- `archivo/GENESIS/proyecto_entrada_023/scenes/misiones/terminal_expediciones.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/misiones/terminal_expediciones.tscn`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/audio_notas.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/ciclo_supervivencia.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/cuaderno.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/derrumbes.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/ecos_3d.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/fantasma_construccion.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/industria.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/interfaz_hud.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/recoleccion.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/refugios.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/nave_jugador.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/nave_jugador.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/panel_planeta.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/panel_planeta.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/panel_planeta.tscn`
- `archivo/GENESIS/proyecto_entrada_023/scenes/planeta_procedural.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/planeta_procedural.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/principal.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/principal.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/principal.tscn`
- `archivo/GENESIS/proyecto_entrada_023/scenes/prueba_mineria_3d.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/prueba_mineria_3d.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/prueba_mineria_3d.tscn`
- `archivo/GENESIS/proyecto_entrada_023/scenes/prueba_mundo_3d.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/prueba_mundo_3d.gd.uid`
- `archivo/GENESIS/proyecto_entrada_023/scenes/prueba_mundo_3d.tscn`
- `archivo/GENESIS/proyecto_entrada_023/scenes/superficie_planeta.gd`
- `archivo/GENESIS/proyecto_entrada_023/scenes/superficie_planeta.gd.uid`
- `archivo/README.md`
- `archivo/cispph_referencias/ajustes.gd`
- `archivo/cispph_referencias/audio_sim.gd`
- `archivo/cispph_referencias/filtro_vhs.gd`
- `archivo/cispph_referencias/monitor_camaras.gd`
- `archivo/cispph_referencias/persona3d.gd`
- `archivo/cispph_referencias/vehiculo3d.gd`

### docs (42 archivos)

- `docs/ARQUITECTURA.md`
- `docs/AUDITORIA.md`
- `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md`
- `docs/CREDITOS.md`
- `docs/DISENO_CONTINUIDAD_ESCALAS.md`
- `docs/DISENO_Movimiento_Origen_y_Escala.md`
- `docs/DISENO_Origen_Eco.md`
- `docs/DISENO_Origen_Vida.md`
- `docs/DISENO_PROTOCELULA.md`
- `docs/ESTILO_Y_PORTABILIDAD.md`
- `docs/ESTUDIO_REPOSITORIOS.md`
- `docs/Ecos_del_Cosmos_concepto_completo.txt`
- `docs/HOJA_DE_RUTA.md`
- `docs/INVENTARIO_RECURSOS.md`
- `docs/NECESIDADES_CELULARES.md`
- `docs/ORIGIN_001.md`
- `docs/PLAN_MAESTRO.md`
- `docs/PROGRESO.md`
- `docs/REGISTRO_DE_VERSIONES.md`
- `docs/Registro_de_Desarrollo_001.md`
- `docs/capturas/006_carga.png`
- `docs/capturas/006_menu.png`
- `docs/capturas/006_opciones.png`
- `docs/capturas/008_helado.png`
- `docs/capturas/008_oceanico.png`
- `docs/capturas/009_celula_en_juego.png`
- `docs/capturas/009_menu.png`
- `docs/capturas/010_comer.png`
- `docs/capturas/012_celula_fumarola.png`
- `docs/capturas/012_celula_poza.png`
- `docs/capturas/012_pausa.png`
- `docs/capturas/entrada_001_cinematica.png`
- `docs/capturas/entrada_002_colision.png`
- `docs/capturas/entrada_002_mundo.png`
- `docs/capturas/entrada_002_ondas.png`
- `docs/capturas/entrada_003_baliza.png`
- `docs/capturas/entrada_003_mundo.png`
- `docs/capturas/entrada_004_cinematica_final.png`
- `docs/capturas/entrada_004_origen.png`
- `docs/capturas/entrada_005_celula_3d.png`
- `docs/capturas/entrada_005_evolucion.png`
- `docs/capturas/entrada_005_modelado.png`

### herramientas (2 archivos)

- `herramientas/componer_sonidos_mundo.py`
- `herramientas/componer_tema.py`

### juego (119 archivos)

- `juego/audio/ambiente_origen.ogg`
- `juego/audio/ambiente_origen.ogg.import`
- `juego/audio/baliza_eco.ogg`
- `juego/audio/baliza_eco.ogg.import`
- `juego/audio/burbuja.ogg`
- `juego/audio/burbuja.ogg.import`
- `juego/audio/eco_recogido.ogg`
- `juego/audio/eco_recogido.ogg.import`
- `juego/audio/pulso_eco.ogg`
- `juego/audio/pulso_eco.ogg.import`
- `juego/audio/sting_salto.ogg`
- `juego/audio/sting_salto.ogg.import`
- `juego/audio/tema_cinematica.ogg`
- `juego/audio/tema_cinematica.ogg.import`
- `juego/datos/escalas.json`
- `juego/datos/habitats.json`
- `juego/datos/locomocion.json`
- `juego/datos/partes.json`
- `juego/escenas/aviso.tscn`
- `juego/escenas/carga.tscn`
- `juego/escenas/inicio.tscn`
- `juego/escenas/juego.tscn`
- `juego/escenas/menu.tscn`
- `juego/escenas/origen.tscn`
- `juego/escenas/planeta_lab.tscn`
- `juego/escenas/vitrina.tscn`
- `juego/escenas/vitrina_comer.tscn`
- `juego/fuentes/DejaVuSans-Bold.ttf`
- `juego/fuentes/DejaVuSans-Bold.ttf.import`
- `juego/fuentes/LICENCIA.txt`
- `juego/icon.svg`
- `juego/icon.svg.import`
- `juego/project.godot`
- `juego/pruebas/captura_pausa.gd`
- `juego/pruebas/captura_pausa.gd.uid`
- `juego/pruebas/escenas_captura_pausa.tscn`
- `juego/pruebas/escenas_prueba_pausa.tscn`
- `juego/pruebas/prueba_arquitectura.gd`
- `juego/pruebas/prueba_arquitectura.gd.uid`
- `juego/pruebas/prueba_celula.gd`
- `juego/pruebas/prueba_celula.gd.uid`
- `juego/pruebas/prueba_criatura.gd`
- `juego/pruebas/prueba_criatura.gd.uid`
- `juego/pruebas/prueba_fisica.gd`
- `juego/pruebas/prueba_fisica.gd.uid`
- `juego/pruebas/prueba_jugable.gd`
- `juego/pruebas/prueba_jugable.gd.uid`
- `juego/pruebas/prueba_pausa.gd`
- `juego/pruebas/prueba_pausa.gd.uid`
- `juego/pruebas/prueba_planeta.gd`
- `juego/pruebas/prueba_planeta.gd.uid`
- `juego/pruebas/prueba_universo.gd`
- `juego/pruebas/prueba_universo.gd.uid`
- `juego/pruebas/vitrina_comer.gd`
- `juego/pruebas/vitrina_comer.gd.uid`
- `juego/pruebas/vitrina_criatura.gd`
- `juego/pruebas/vitrina_criatura.gd.uid`
- `juego/scripts/ciencia/ciencia.gd`
- `juego/scripts/ciencia/ciencia.gd.uid`
- `juego/scripts/ciencia/universo.gd`
- `juego/scripts/ciencia/universo.gd.uid`
- `juego/scripts/etapas/celula/criatura.gd`
- `juego/scripts/etapas/celula/criatura.gd.uid`
- `juego/scripts/etapas/celula/decorado_micro.gd`
- `juego/scripts/etapas/celula/decorado_micro.gd.uid`
- `juego/scripts/etapas/celula/escena_celula.gd`
- `juego/scripts/etapas/celula/escena_celula.gd.uid`
- `juego/scripts/etapas/celula/genoma.gd`
- `juego/scripts/etapas/celula/genoma.gd.uid`
- `juego/scripts/etapas/celula/mundo_micro.gd`
- `juego/scripts/etapas/celula/mundo_micro.gd.uid`
- `juego/scripts/etapas/celula/sdf_malla.gd`
- `juego/scripts/etapas/celula/sdf_malla.gd.uid`
- `juego/scripts/etapas/celula/sim_celula.gd`
- `juego/scripts/etapas/celula/sim_celula.gd.uid`
- `juego/scripts/etapas/superficie/jugador.gd`
- `juego/scripts/etapas/superficie/jugador.gd.uid`
- `juego/scripts/etapas/superficie/mundo_jugable.gd`
- `juego/scripts/etapas/superficie/mundo_jugable.gd.uid`
- `juego/scripts/etapas/superficie/terreno.gd`
- `juego/scripts/etapas/superficie/terreno.gd.uid`
- `juego/scripts/nucleo/ajustes.gd`
- `juego/scripts/nucleo/ajustes.gd.uid`
- `juego/scripts/nucleo/cargador.gd`
- `juego/scripts/nucleo/cargador.gd.uid`
- `juego/scripts/nucleo/consejos.gd`
- `juego/scripts/nucleo/consejos.gd.uid`
- `juego/scripts/nucleo/datos.gd`
- `juego/scripts/nucleo/datos.gd.uid`
- `juego/scripts/nucleo/escala.gd`
- `juego/scripts/nucleo/escala.gd.uid`
- `juego/scripts/nucleo/etapas.gd`
- `juego/scripts/nucleo/etapas.gd.uid`
- `juego/scripts/nucleo/partida.gd`
- `juego/scripts/nucleo/partida.gd.uid`
- `juego/scripts/nucleo/version.gd`
- `juego/scripts/nucleo/version.gd.uid`
- `juego/scripts/planeta/formas_planeta.gd`
- `juego/scripts/planeta/formas_planeta.gd.uid`
- `juego/scripts/planeta/planeta_proc.gd`
- `juego/scripts/planeta/planeta_proc.gd.uid`
- `juego/scripts/ui/pausa.gd`
- `juego/scripts/ui/pausa.gd.uid`
- `juego/scripts/ui/tema_hud.gd`
- `juego/scripts/ui/tema_hud.gd.uid`
- `juego/scripts/vista/aviso.gd`
- `juego/scripts/vista/aviso.gd.uid`
- `juego/scripts/vista/carga.gd`
- `juego/scripts/vista/carga.gd.uid`
- `juego/scripts/vista/carga_lamina.gd`
- `juego/scripts/vista/carga_lamina.gd.uid`
- `juego/scripts/vista/cinematica_inicio.gd`
- `juego/scripts/vista/cinematica_inicio.gd.uid`
- `juego/scripts/vista/menu.gd`
- `juego/scripts/vista/menu.gd.uid`
- `juego/scripts/vista/planeta_lab.gd`
- `juego/scripts/vista/planeta_lab.gd.uid`
- `juego/scripts/vista/transicion.gd`
- `juego/scripts/vista/transicion.gd.uid`

## Observaciones para la auditoría

- `juego/` contiene 119 archivos: 72 GDScript y 51 archivos `.uid`, además de escenas, datos, pruebas, audio y recursos de interfaz. Las `.uid` acompañan recursos/script; no son sistemas independientes.
- `archivo/GENESIS` contiene la snapshot del proyecto Entrada 023, 11 catálogos JSON, scripts y 4 ZIP de entregas. No confundir prototipos GENESIS con el estado ORIGIN actual.
- `archivo/EON` contiene prototipos archivados de origen 2D y criatura SDF. La arquitectura EON viva se conserva en la rama `eon-respaldo`; el directorio aquí visible no es la generación completa.
- `archivo/cispph_referencias` contiene seis scripts de referencia histórica de C.I.S.P.P.H.; se conservan, pero no deben mezclarse con el juego.
- `docs/capturas` conserva 22 capturas históricas; son evidencia visual fechada, no validación del hardware actual.
- Hay 7 archivos `.ogg` en `juego/audio`; `AUDITORIA.md` dice que no fueron escuchados en la revisión de 12-dic. Las pruebas posteriores de CI no sustituyen escucha del PO.
- `docs/PLAN_MAESTRO.md` se conserva pero está rotulado como sustituido; `docs/HOJA_DE_RUTA.md` y `docs/ORIGIN_001.md` son las referencias actuales de alcance.
- `README.md` debe mantenerse alineado con la visión 3D continua; la historia del proyecto ya registró una corrección de la antigua frase 2D/2.5D/3D.

## Límites y siguiente paso

La lista de rutas es exhaustiva para el árbol `main` consultado, pero no es una auditoría semántica de los 240 archivos. El siguiente trabajo es revisar por módulos `juego/scripts`, `juego/datos`, `juego/escenas`, `juego/pruebas` y `archivo/GENESIS`, relacionando cada archivo con entradas, PR, pruebas y veredictos. No se modifica código ni se elimina archivo alguno.

## Addendum — cobertura semántica de la auditoría (20-dic-2026)

La lectura semántica de `juego/` ya cubre:
- 42/42 scripts GDScript;
- 11/11 escenas TSCN (9 escenas principales/vitrinas + 2 escenas de prueba);
- 4/4 catálogos JSON;
- `project.godot`, icono SVG y licencia de la fuente DejaVu Sans;
- metadatos de importación asociados.

Distribución exacta de los 119 archivos bajo `juego/`: 42 GDScript, 11 TSCN, 4 JSON, 41 UID y 21 recursos/configuración/importación (incluye 7 OGG y sus 7 `.import`, fuente TTF, licencia, icono SVG y configuración). Los 7 OGG están inventariados por hash/tamaño, pero no se han escuchado; por tanto, no se certifica su calidad ni mezcla.

En `docs/` se revisaron los 19 Markdown mediante lectura de documentos clave y contraste de estructura/secciones de los demás. El documento `Ecos_del_Cosmos_concepto_completo.txt` (683 líneas, 108.699 caracteres) se revisó por índice, secciones y búsquedas temáticas; no se leyó linealmente línea por línea. Las 22 capturas PNG se inspeccionaron visualmente; ver AUDITORIA_VISUAL_CAPTURAS_HISTORICAS_2026-12-20.md. Son evidencia histórica, no validación de la build actual. Los 4 ZIP bajo `archivo/` y los binarios históricos no se han extraído ni validado byte a byte en esta auditoría.

La auditoría semántica de `archivo/` sigue parcial; ver `AUDITORIA_ARCHIVOS_HISTORICOS_Y_REPOS_2026-12-20.md`. Este addendum actualiza el alcance: los scripts, escenas y datos activos de main sí han sido leídos, pero los recursos binarios y el archivo histórico no se consideran totalmente auditados.

## Addendum — alcance actualizado de ZIP históricos (21-dic-2026)

El addendum previo indicaba que los cuatro ZIP históricos no se habían extraído. Debe leerse como descripción del estado anterior a la revisión documental posterior. Desde entonces se recuperaron y leyeron, en memoria y sin modificar los originales, los Markdown internos de:
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip` (17 Markdown).
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_010.zip` (18 Markdown).

Los 35 Markdown extraídos pasaron comprobaciones de tamaño/CRC32. Quince fuentes son compartidas e idénticas; cuatro textos están conservados íntegramente como anexos en el registro maestro 001–023, y los otros 16 son documentos operativos/históricos resumidos parcialmente en ese registro. Ver [AUDITORIA_RECONCILIACION_MARKDOWN_ZIP_009_010_2026-12-20.md](AUDITORIA_RECONCILIACION_MARKDOWN_ZIP_009_010_2026-12-20.md).

**No equivale a extraer y validar íntegramente todos los ZIP:** no se ejecutó el proyecto 009/010, no se hizo una revisión semántica completa de todos sus archivos de código ni se extrajo el prototipo de octubre. Los cuatro contenedores siguen preservados sin cambios. El ZIP 023 continúa verificado como copia de sus 55 archivos archivados por CRC32.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.21. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
