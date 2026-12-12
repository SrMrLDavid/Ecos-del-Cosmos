class_name Version
extends RefCounted
## Identidad de la compilación. Generaciones: GENESIS (1.ª) → EON (2.ª) → ORIGIN (3.ª, actual).
## Fase de desarrollo real: PROTOTYPE → PRE-ALPHA → ALPHA → BETA → RC → RELEASE.
## Se cambia SOLO al cerrar una versión oficial o al cortar una compilación interna (docs/REGISTRO_DE_VERSIONES.md).

const GENERACION := "ORIGIN"
const NUMERO := "001"
const FASE := "PROTOTYPE"
const TIPO := "Development Build"     # o "Versión oficial" cuando ORIGIN 001 esté completa
const COMPILACION := 1                # contador de compilaciones internas dentro de la versión

static func texto() -> String:
	return "%s %s · %s · %s #%d" % [GENERACION, NUMERO, FASE, TIPO, COMPILACION]

static func corto() -> String:
	return "%s %s · %s" % [GENERACION, NUMERO, FASE]
