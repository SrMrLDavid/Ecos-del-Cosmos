# Inventario completo del árbol remoto

Este inventario enumera los **49.994 archivos** bajo `Spore (Game & Graphics)/` en el commit consultado. Se divide en 10 partes para que GitHub pueda almacenarlas de forma manejable.

Columnas:
- `ruta`: ruta exacta dentro del repositorio.
- `extension`: última extensión del nombre, en minúscula.
- `tamano_blob_git_bytes`: tamaño del blob Git visible en el árbol remoto. Para archivos LFS es el tamaño del puntero Git y **no** el tamaño del recurso binario original.
- `git_blob_sha`: SHA del objeto blob Git, no SHA-256 del contenido LFS.
- `regla_lfs_por_extension`: indica si la extensión coincide con una regla LFS configurada en `.gitattributes`. No sustituye la comprobación individual del objeto LFS.

Las diez partes, concatenadas en orden numérico, forman el inventario completo de rutas presentes en GitHub.
