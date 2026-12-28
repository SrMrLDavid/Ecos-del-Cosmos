<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/ESTILO_Y_PORTABILIDAD.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: e0e36c48e40bf9e32e5eed7d9583983f61eadf6e. Copia preservada sin cambiar su estado de autoridad. -->

# Estilo visual y portabilidad

## Estilo: realismo + caricatura
- Cuerpos y mundo con volumen, niebla, partículas y luz reales; toques de caricatura encima: brillo especular duro en la membrana, ojo con pupila y destello, mascota amable en la carga, contornos gruesos en el logo.
- Inspiración (solo referencia, sin copiar recursos, logos ni nombres): menús de Slime Rancher, Subnautica y Below Zero.

## Cualquier dispositivo
- Tres niveles de calidad (baja/media/alta) con detección automática (adaptador gráfico, móvil, núcleos) y selección manual en Opciones.
- La calidad cambia cantidad de partículas, paso del modelado de la criatura y MSAA.
- Sin medir todavía en celular ni en el PC viejo.

## Roblox (estrategia honesta)
- Un solo código no corre en Godot, Unity y Unreal a la vez. Plan: núcleo de lógica independiente del motor + capa de presentación por motor.
- Roblox sería un port aparte en Luau, replicando la lógica con vectores de prueba compartidos.
- Publicarlo tú mismo da presencia oficial, pero no impide que lo copien.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
