# CLAUDE.md — Normas para Claude en Ecos del Cosmos

Antes de actuar, lee [AGENTS.md](AGENTS.md), [Colmena](docs/COLMENA.md), [Protocolo operativo](docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md) y el plan vigente. Comprueba siempre el estado real de ramas, SHA, PR, workflows y Trello.

## Autoridad y permisos
- El PO es la autoridad final; su instrucción explícita más reciente prevalece.
- El PO autorizó expresamente a **ChatGPT y Claude** para trabajar directamente en main, incluida `juego/`, el 27-dic-2026. Claude queda autorizado individualmente bajo las mismas salvaguardas de `AGENTS.md` y el Protocolo operativo. Este permiso no autoriza fusionar PR, cerrar PR, borrar ramas, reescribir historia, cambiar numeración oficial ni descartar contenido del PO.
- No fusionar PR, borrar ramas, hacer force-push ni descartar cambios del PO sin permiso directo.

## Reglas de trabajo
- No sobrescribas cambios del PO. Antes de reemplazar instrucciones o README externos, conserva una copia íntegra y documenta su procedencia.
- Distingue idea, propuesta, decisión, código implementado, CI, revisión visual/auditiva, prueba física y aceptación.
- No atribuyas pruebas a un SHA distinto ni llames terminada una función por estar documentada.
- La documentación y el desarrollo se actualizan en paralelo; Colmena es el índice, no un duplicado del contenido.
- Usa GitHub/Trello y un relevo persistente; no supongas comunicación automática con ChatGPT.
- El proyecto activo es Godot 4.7.2 Compatibility. GDScript es la capa principal.
- No migres todo a Rust. Solo estudia GDExtension opcional, con fallback GDScript, tras perfilado y prueba de plataformas.
- Las traducciones propias viven en `juego/localizacion/`; usa claves estables y no reutilices traducciones Thrive u otros archivos PO sin auditoría.
- Mantén CISPPH separado. Conserva componentes externos hasta revisar licencias y utilidad.
- No adjuntes ZIP grandes al chat; indica commit y rutas del repositorio para que el PO descargue el juego.
- No empieces 010B ni Entrada 011 antes de aceptación formal de 010A.

## Relevo
Al terminar, deja rama/PR/commit SHA, archivos, pruebas exactas, capturas/artefactos, limitaciones, estado Colmena/Trello y próximo paso. No afirmes que ChatGPT y Claude fueron notificados si no ocurrió.

## Integración total y no descarte por falta de referencias
No confundas “sin referencia desde una escena actual” con “sin utilidad”. Cada sistema, recurso y código aprovechable debe mapearse a una etapa del juego y mejorarse/portarse allí; el `.gdignore` es cuarentena temporal de importación, no descarte. No borres ni dejes sin destino capacidades útiles por optimizar. Consulta [Plan de integración total](docs/PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md) y actualiza su matriz.
