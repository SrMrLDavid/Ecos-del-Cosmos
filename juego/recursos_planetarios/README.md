# Recursos planetarios propios y con procedencia verificada

Esta carpeta contiene mapas activos que el runtime puede cargar de forma explícita. Los recursos licenciados se mantienen aquí una sola vez; las rutas antiguas bajo `juego/public/` se conservan solo en commits previos, no como duplicados físicos. No contiene bibliotecas completas de demos externas.

- `blue_marble_nasa.webp`: mapa equirectangular de referencia terrestre, cargado solo cuando los datos del planeta incluyen `textura_superficie`. El sistema procedural sigue siendo el valor por defecto y el fallback.

El recurso es una referencia visual científica/planetaria y no fija el estilo artístico definitivo de Ecos del Cosmos.
