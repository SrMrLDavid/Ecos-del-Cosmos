# Política del paquete de pruebas 010A

El artefacto de prueba se genera desde la carpeta `juego/` de un SHA exacto de `main`.

- Se excluyen del ZIP las carpetas que contienen `.gdignore`: son áreas temporalmente en cuarentena para que Godot no las importe/cargue como runtime. Sus archivos permanecen intactos en GitHub y en el repositorio privado cuando corresponda; no se borran ni se consideran descartados.
- Se excluyen los MP3 históricos de `juego/audio/` porque no aparecen referenciados por el catálogo activo `juego/datos/sonidos.json` y no hay evidencia suficiente de derechos de distribución de esas grabaciones. Permanecen en el repositorio para auditoría, no se borran.
- Se excluye `.godot/` porque es caché local generada durante la importación; Godot la regenera.
- Se conservan los recursos activos con créditos, los scripts, escenas, catálogos, pruebas, sonidos OGG usados por el catálogo y documentación del proyecto.
- El paquete es código fuente, no una build ejecutable. El manifiesto dentro del ZIP enumera el SHA, las carpetas en cuarentena y los archivos de audio excluidos.
- Límite operativo: el ZIP debe quedar por debajo de 200 MiB. Si lo supera, la generación falla y no se publica.


## Addendum de paquete verificado — 28-dic-2026

- Primer ZIP fuente de CI para SHA `a3dbb0578414a61dba6d7039ceb7e353e9d71acc`: 23.778.796 bytes, 1.850 archivos, 44.506.154 bytes sin comprimir; importación y smoke tests después de extracción terminaron SUCCESS.
- Manifiesto de ese corte: 45 carpetas con `.gdignore`, cinco MP3 sin referencia activa/licencia de grabación acreditada; todos permanecen intactos en GitHub.
- El siguiente candidato amplía capturas, incluye `docs/` y README, excluye `capturas/` temporales y sube SHA-256 lateral del ZIP. El paquete fuente no equivale a un ejecutable Windows/APK.


## Registro de entrega verificada — 28-dic-2026

Run `52200553840` terminó SUCCESS sobre código SHA `be8f6650700fdf9eaab455421fe5844cdcf45681`. El paquete fuente generado en ese corte midió 26.865.124 bytes, incluyó 1.918 archivos (47.945.004 bytes sin comprimir) y pasó `sha256sum -c` con SHA-256 `9303d0a4a07aa7a988f5708d816a3d1b508caca134ef989a632534d5f3358ccc`. Se publicaron 50 PNG 1280×720 en el artefacto visual. La documentación de colisión multicuerpo se añadió después en el commit `66af633`, por lo que un nuevo paquete se genera para el HEAD actualizado; el ZIP del corte `be8f665` queda como artefacto histórico válido, pero no incluye ese último documento.
