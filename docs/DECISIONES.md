# Decisiones técnicas y de diseño (E)

Formato: decisión · motivo · alternativas · consecuencias · fuente. Las anteriores se sembraron desde `AUDITORIA.md` y `ARQUITECTURA.md` (autor: Claude; aprobadas implícita o explícitamente por el PO al aceptar el plan; **la aprobación explícita de cada una está pendiente de comprobar**, salvo D-09/D-10 que el PO dijo).

| Id | Decisión | Motivo | Alternativas | Consecuencias |
|---|---|---|---|---|
| D-01 | GDScript, no C# | Exportación de C# a Android más frágil; núcleo portable a Luau | C# | Sin tipos fuertes de .NET |
| D-02 | Renderizador Compatibility | Moto g54 y PC viejo | Mobile/Forward+ | Lista de efectos no disponibles (`CONTEXTO_MAESTRO.md`) |
| D-03 | Cuerpo blando de la célula en CPU | Validado en teléfono | Shader/SDF (causó cierres) | Límite de partículas |
| D-04 | Clases estáticas + un solo autoload (`Cargador`) | Pruebas headless sin autoloads | Muchos autoloads | Simulación testeable |
| D-05 | Guardado JSON atómico (tmp → .bak → .json) | Cortes a medio escribir | Escritura directa | Migración v1→v2 |
| D-06 | Parche periódico de 160 µm + mapa macro en mm, sin paredes | Escala creíble sin cajas | Caja con paredes | Compresión ×10 declarada |
| D-07 | Números de diseño en `juego/datos/*.json` con esquema y prueba | Una sola fuente, editable por cualquiera | Constantes en código | `Datos.validar_todo()` obligatorio |
| D-08 | La simulación no dibuja ni toca archivos; lo hace la vista / `Partida` / `Ajustes` / `Datos` | Pruebas y portabilidad | Mezclar | `prueba_arquitectura` lo vigila |
| D-09 | Entradas ≠ versiones; una versión cierra solo con todas las entradas integradas y probadas | PO, 12-dic 10:19 | Mini-versiones por entrada | `REGISTRO_DE_VERSIONES.md` |
| D-10 | GENESIS y EON se conservan como respaldos independientes; EON como rama `eon-respaldo` | PO, 12-dic 01:50; el proxy no deja subir etiquetas | Etiqueta Git | Etiqueta local `EON-012` no publicada |
| D-11 | GitHub es el medio compartido de coordinación; la memoria vive en `docs/`. Sin GitHub Projects ni mensajería adicional por ahora; el PO lleva los informes entre IA hasta que haya automatización comprobada | PO, 12-dic 15:21 y 22:38 (**aprobada**) | Servicio externo | Ver `COORDINACION.md` |
| D-12 | Trabajo de cada IA en su rama (`claude/…`, `chatgpt/…`) y PR a `main`; integra el PO (**aprobada** por el PO el 12-dic 22:38, junto con las etiquetas) | Evitar sobrescrituras | Push directo a `main` | Más pasos, más trazabilidad |
| D-13 | C.I.S.P.P.H. no se mezcla con el videojuego; GENESIS-E020 a E023 se conservan como historia | PO, 12-dic 22:38 | Mezclarlo / borrar esas entradas | `archivo/` intacto; documentadas en `HISTORIA.md` |
| D-14 | La visibilidad del repositorio **no cambia** hasta decisión expresa del PO; se documentan pros y contras | PO, 12-dic 22:38 | Pasarlo a privado ya | Hoy es público (`COORDINACION.md`) |
| D-15 | Ninguna IA integra en `main`; nadie cambia la configuración del repo ni hace pruebas de escritura sin autorización | PO, 12-dic 22:38 | Integración directa | Más pasos, más control |
| D-16 | Las pruebas del Moto g54 anteriores se registran como «comunicadas por el PO, evidencia pendiente», sin borrarlas ni degradarlas | PO, 12-dic 22:38 | Marcarlas «no probadas» | `HISTORIA.md` C-08 |
