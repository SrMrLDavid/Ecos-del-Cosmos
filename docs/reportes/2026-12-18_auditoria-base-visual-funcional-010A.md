# Auditoría de base visual y funcional para ORIGIN 001 — preparación de 010A

**Fecha:** 2026-12-18  
**Estado:** auditoría documental de ramas y scripts; sin ejecución en Godot.  
**Referencia de código:** rama `claude/origin001-e010p-microbio-sensorial`, commit `568b9a265df0f1b3872f95f217d1db024fa69956`.  
**Referencia alternativa:** `main`, commit `1f4bba70aa49ca4734e99071df4ee1b4797fa24b`.

## 1. Decisión principal

**Conservar la funcionalidad y reconstruir la experiencia visual sobre ella.** No iniciar el menú, guardado, navegación ni carga desde cero.

La rama de implementación de Claude contiene mejoras de navegación y persistencia que no aparecen en el estado de `main`, entre ellas:
- navegación con pila de pantallas y retorno contextual;
- compatibilidad con botón atrás de Android y política de doble pulsación para salir;
- tres ranuras de partida;
- avisos de partidas dañadas o de versiones futuras;
- importación/exportación de partidas mediante código;
- selección de laboratorio como herramienta separada de la partida;
- ajuste de tamaño de controles táctiles y paneles al área disponible.

El comparador de GitHub indica que `main` y la rama de Claude tienen dos commits de diferencia por delante de `main` y 17 commits por delante de la rama de Claude, pero el comparador inverso no devuelve cambios de archivos. Aun así, la base no debe mezclarse a ciegas: se conserva el SHA exacto de cada referencia y se integra mediante PR apilado/reconciliado.

## 2. Funciones que deben conservarse

| Sistema | Estado observado | Decisión 010A |
|---|---|---|
| Pila de pantallas `Pantallas` | Existe en rama Claude. | Conservar y revisar sus transiciones, foco y accesibilidad. |
| Tres ranuras de guardado | Existe listado, selección, sobrescritura confirmada, borrado y estado de ranura. | Conservar; no simplificar a un único guardado. |
| Importar/exportar partida | Código de texto con copiar/pegar. | Conservar y mejorar la explicación visual, advertencias y confirmación. |
| Botón atrás Android | Gestionado por `Entrada.al_atras`; evita perder pantallas internas. | Conservar; probar físicamente en Android. |
| Ajuste de paneles y botones táctiles | `TemaHud.ajustar_toque` y `encajar_siempre`. | Conservar, pero revisar escalado, legibilidad y tamaños extremos. |
| Pantalla de carga | Progreso real del recurso, consejo, láminas y transición. | Conservar carga real; rehacer la presentación visual y validar que no finja progreso. |
| Pausa | Reanudación, ajustes, guardar y volver, contador de rendimiento. | Conservar las acciones funcionales; rediseñar la composición y controles. |
| Cinemática | Cámara, secuenciación, subtítulos, saltar y flujo. | Conservar el armazón técnico; historia y guion permanecen provisionales. |

## 3. Problemas visuales/de producto detectados

### Menú principal
- El fondo tiene partículas, moléculas, luces y criatura, pero el conjunto se lee como una escena técnica de demostración, no como una portada cinematográfica de un juego terminado.
- La tarjeta de “NOVEDADES” y el indicador de versión ocupan espacio de la experiencia de usuario. El texto de build debe vivir en créditos o un panel secundario.
- “Laboratorios” es una herramienta de desarrollo y no debe competir con “Nueva partida” y “Continuar” en el menú de la versión pública. Se conserva, pero se mueve a un espacio de desarrollo/debug accesible solo en compilaciones de desarrollo o una sección discreta.
- Las animaciones de botones y el paralaje de cámara son funcionales, pero su movimiento flotante debe evolucionar a materialidad, peso, contacto y asentamiento, sin hacer lenta la respuesta.

### Tema de interfaz
- El `TemaHud` actual usa una paleta fría/cian y paneles tipo vidrio. La dirección del PO pide un universo artesanal con papel, cartón, arcilla, madera, tela y materiales orgánicos.
- Los PR #35/#36 proponen papel/cartón y una textura de plastilina, pero no conforman un sistema artístico completo: no definen estados/foco/contraste, jerarquía, composición global, carga, pausa, cinemática, ni materiales contextuales.
- En los borradores se conserva un patrón de botón que aumenta a 1.04 al pasar el ratón; la nueva dirección debe usar escalas de respuesta mucho más sutiles y con un asentamiento físico breve.
- El argumento `redondo` del botón genérico existente no se refleja claramente en los StyleBox finales; revisar las firmas y todos los estados al reconstruir el sistema.
- La textura procedural de 96×96 es un primer bloque válido para experimentar, pero su repetición/estiramiento en paneles grandes y las costuras del mapeado deben validarse con capturas reales.

### Pantalla de carga
- El progreso se basa en `ResourceLoader.load_threaded_get_status`, y la espera mínima evita un cambio instantáneo. Se conserva.
- Las láminas actuales dibujadas por código son placeholders geométricos; deben convertirse en composiciones de diorama/maqueta con materialidad artesanal.
- El texto “TOCA LA PANTALLA PARA EMPEZAR” debe adaptarse a “Toca / Pulsa para continuar” según dispositivo.
- Las láminas deben ser deterministas por semilla cuando formen parte de la identidad de una partida, y no recargar texturas grandes sin necesidad.

### Pausa y opciones
- Los controles son funcionales, pero la información está organizada como menú de ajustes técnico.
- La pausa debe sentirse parte del juego (por ejemplo, cuaderno/estuche de exploración) sin dejar de ser rápida y legible.
- Ajustes deben incluir maestro, música, ambiente y efectos, además de calidad; revisar que cada control muestre el valor real y se aplique.
- La calidad actual debe mantener un modo automático que priorice la compatibilidad; la explicación de calidad no debe sugerir bajar efectos indiscriminadamente.

### Narrativa y cinemática
- El guion de la señal antigua/Eco no se declara canon. El PO expresó que la historia actual no le convence.
- La presentación de cámara, planos, subtítulos, audio y salto se conserva como infraestructura técnica mientras se diseña una historia nueva.
- No modificar el contenido narrativo en 010A sin un documento de historia aceptado por el PO.

## 4. Recomendación visual 010A.1

Establecer una gramática de materiales en vez de aplicar una misma textura a todo:

| Función | Material visual principal | Apoyo |
|---|---|---|
| Menú, opciones, diario y paneles | Papel grueso, cartón prensado, tinta | Bordes/capas y sombra suave |
| Botones principales | Papel/etiqueta sobre base de cartón o madera | Insignia/relieve pequeño; estados claro/hover/pulsado |
| Marcos y navegación | Cartón, madera barnizada o metal envejecido solo donde tenga sentido | Tornillos, costuras o uniones muy discretas |
| Pantalla de carga | Diorama físico/maqueta: papel, arcilla, minerales, tela | Montaje por capas relacionado con el destino |
| Menú/espacio cósmico | Maqueta del cosmos con nieblas, fibras, polvo y cuerpos volumétricos | No convertir todo en una mesa de manualidades literal |
| Subtítulos/cinemática | Tipografía de lectura alta sobre placa de papel/contraste | Animación de entrada y salida controlada |
| HUD biológico | Material orgánico translúcido, cerámica/vidrio natural solo para el instrumental | No aplicar papel/cartón a la vida ni a la geología sin motivo |

### Paleta inicial de trabajo (no definitiva)
- tinta profunda: marrón muy oscuro/casi negro;
- papel base: marfil cálido;
- papel secundario: crema/arena;
- cartón: marrón profundo;
- madera: nogal cálido;
- acento de descubrimiento: verde mineral/agua;
- acento de vida: coral suave;
- metal/acento de herramienta: latón apagado.

El cian puede mantenerse como señal científica/energética dentro del mundo, no como color dominante de cada botón y panel.

## 5. Orden de trabajo recomendado

1. Crear y validar tokens, texturas y componentes UI reutilizables.
2. Rediseñar menú principal manteniendo la navegación existente y eliminando ruido de interfaz de desarrollo.
3. Aplicar el mismo sistema a opciones, partidas, créditos y confirmaciones.
4. Rediseñar pausa conservando las funciones.
5. Rediseñar pantalla de carga conservando el progreso real.
6. Aplicar identidad a transición/cinemática sin fijar todavía la historia.
7. Integrar y medir la experiencia completa.

No se empieza 010B hasta que 010A sea revisada y aceptada por el PO.

## 6. Criterios de aceptación para 010A.1 (base visual)

- La misma familia de materiales y estados se reconoce en menú, opciones, partidas y pausa.
- Cada botón conserva estados normal, hover, pulsado, deshabilitado y foco de teclado/control; no se depende solo del color.
- El menú principal prioriza Nueva partida/Continuar; herramientas de desarrollo no parecen una función del producto final.
- Texto, contraste, tamaños táctiles y escalado pasan una revisión de escritorio y móvil.
- Los materiales procedurales son cacheados y no generan coste continuo en `_process`.
- Se documenta el coste de generación, textura y memoria.
- No se toca la historia hasta que el PO acepte una propuesta narrativa.

## 7. Estado de validación

Esta auditoría es de lectura de código y documentación de GitHub. No se ejecutó Godot 4.7.2 en esta sesión; tampoco se midió el PC antiguo ni el Moto G54. El siguiente PR de implementación debe incluir pruebas automáticas, capturas y registro explícito de qué plataforma se probó.
