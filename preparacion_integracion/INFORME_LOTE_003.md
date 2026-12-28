# Lote 003 — adaptación de perfiles de materiales biológicos

**Estado:** prototipo preparado, fuera del runtime.  
**Fecha:** 28-dic-2026.

## Fuentes de Ecos examinadas

- `juego/scripts/materiales/biblioteca_materiales_arquitectura.gd`: catálogo PBR de arquitectura con carga bajo demanda; niveles 0/1/2 cargan albedo, normal y ORM según calidad. Los mapas se declaran CC0 Poly Haven.
- `juego/scripts/ui/tema_artesanal.gd`: crea texturas deterministas de papel, cartón y madera, cacheadas; es un generador de materiales UI, no una biblioteca biológica.
- `juego/scripts/etapas/celula/criatura.gd`: crea materiales de cuerpo y apéndices en código, con transparencia, rugosidad, rim y emisión. Es la implementación actual específica de criatura gelatinosa.
- `preparacion_integracion/contratos/perfil_material_organico.gd` y `datos/perfiles_materiales.json`: describen propiedades semánticas de membrana, tejido y mineral poroso.

## Decisión

No fusionar `TemaArtesanal` con la biblioteca PBR: sus usos y responsabilidades son distintos. No introducir materiales biológicos en la biblioteca arquitectónica. El perfil orgánico se conserva como capa semántica y se añade un adaptador que configura un material Godot existente, para que la futura integración pueda ampliar el material de `Criatura` sin crear otro gestor.

## Artefacto creado

- `contratos/adaptador_material_organico.gd`: aplica rugosidad, translucidez, doble cara, emisión y mapa normal opcional a un `BaseMaterial3D` ya existente. Devuelve además `variacion_color` para que un generador de vértices/texturas pueda usarla, y declara si el relieve solicitado quedó pendiente por falta de mapa normal.

El adaptador no carga texturas, no inventa mapas y no altera el catálogo PBR. La variación cromática no se aplica automáticamente porque necesita datos de malla/textura; queda expuesta como parámetro en lugar de fingir que el material estándar la implementa.

## Validación pendiente

- Parseo y prueba GDScript en Godot 4.7.2.
- Probar perfiles de membrana y tejido con transparencia, doble cara y orden de renderizado.
- Medir coste en el renderer Compatibility y en GPU antigua; transparencia y doble cara pueden aumentar overdraw.
- Comprobar compatibilidad con los materiales actuales de `Criatura` antes de proponer sustitución.
- Definir cómo se generará variación cromática estable por semilla sin parpadeo ni coste por cuadro.

No se modificó `juego/`, no se cambiaron materiales existentes y no se copiaron activos de Spore.
