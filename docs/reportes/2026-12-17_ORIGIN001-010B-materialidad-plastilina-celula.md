# ORIGIN 001 — Entrada 010B: materialidad artesanal de la célula

**Estado:** implementación propuesta en rama de ChatGPT; pendiente de importación y validación con Godot 4.7.2.
**Alcance:** primera aplicación del lenguaje de plastilina al organismo protagonista de la etapa celular.

## Problema observado

La criatura de la rama de referencia tiene una membrana muy brillante y translúcida (roughness 0.12, especular 0.9, emisión relativamente alta). Esa presentación se acerca más a una burbuja de vidrio/gel brillante que al acabado de plastilina y animación artesanal solicitado por el PO.

## Cambios

1. `TemaArtesanal` genera y cachea una textura RGBA8 de plastilina de 96×96, con pequeñas variaciones de tono y huellas suaves de presión.
2. `Criatura` aplica esa textura al material de la membrana.
3. La superficie pasa a una respuesta más mate (roughness 0.88), especular reducido y emisión muy tenue.
4. La transparencia se mantiene parcialmente (albedo alpha 0.82) para no perder por completo la lectura de membrana y los orgánulos internos.
5. Se copian las UV de la esfera base y se adjuntan a la malla deformada, para que la textura siga al cuerpo mientras se estira y contrae.
6. El material de apéndices también se suaviza para que no parezca metal/vidrio brillante.

## Criterio artístico

No se busca una esfera uniforme de plastilina. La textura debe apoyar el volumen biológico, las deformaciones y las futuras diferencias anatómicas entre linajes. Los orgánulos, membrana, apéndices y señales luminosas deben tener materiales distintos cuando la lectura visual lo necesite.

La referencia de stop-motion se aplica a la sensación de material, peso, deformación, anticipación y ritmo; no se debe reducir indiscriminadamente la tasa de cuadros ni copiar modelos, diseños o animaciones de obras existentes.

## Rendimiento y riesgos

- Textura de 96×96 generada una sola vez y reutilizada.
- La criatura ya reconstruye su malla deformada a intervalos regulados por el perfil de calidad. Añadir UV no crea un bucle adicional.
- Se conserva el renderizador Compatibility y no se añade un shader personalizado.
- Riesgos pendientes: costura UV visible, manchas demasiado repetitivas, alpha sorting/depth pre-pass, lectura de los orgánulos y contraste en los cinco hábitats.
- No se han medido memoria, FPS ni rendimiento móvil.

## Pruebas

Se amplía `juego/pruebas/prueba_tema_artesanal.gd` para comprobar la textura de plastilina y su caché. La prueba todavía no se ha ejecutado en esta sesión: no hay ejecutable Godot disponible. Claude debe ejecutar la prueba, la batería completa y revisar capturas de la célula en PC y Moto G54.

## Aceptación pendiente

- El cuerpo se reconoce como materia orgánica artesanal, no como vidrio.
- Se mantienen legibles el núcleo y los orgánulos internos.
- No aparecen artefactos graves en la costura UV ni al deformar la membrana.
- No hay regresiones en fagocitosis, crecimiento de partes ni animación del cuerpo blando.
- El coste de textura y render se mantiene dentro del presupuesto de dispositivos modestos.
- El PO aprueba la dirección visual antes de integrar.
