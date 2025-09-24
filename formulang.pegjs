Lenguaje = _* ast:Parte_de_formulario* _* { return ast }

Parte_de_formulario = Pregunta

Pregunta = _*
  id:Identificador?
  tipo:Tipo? condicion:Condicion?
  pregunta:Pregunta_en_si
  opciones:Lista_de_opciones?
  { return { id, tipo, condicion, pregunta, opciones } }
Identificador = _* "#" id:Texto_normal { return id }
Condicion = Condicion_en_si
Condicion_en_si = _* "¿" condicion:Texto_de_condicion "?" { return condicion }
Pregunta_en_si = _* ">>" pregunta:Hasta_fin_de_pregunta { return pregunta }
Hasta_fin_de_pregunta = (!(EOL/EOF) .)+ { return text().trim() }
Tipo = t:Tipo_de_dato { return t }
Lista_de_opciones = _* "[" opciones:Opciones_juntas "]" { return opciones }
Opciones_juntas = opc1:Opcion_1 opcN:Opcion_n* { return [opc1].concat(opcN || []) }
Opcion_1 = opc:Texto_de_opcion { return opc }
Opcion_n = "|" opc:Texto_de_opcion { return opc }
Tipo_de_dato = _* tipo:("@parrafo" / "@texto" / "@numero" / "@booleano" / "@opciones" / "@opcion") { return tipo }
Texto_de_condicion = (!(EOL / "?" ) .)+ { return text().trim() }
Texto_normal = (!(EOL / "#" / "¿" / Tipo_de_dato / ">>" ) .)+ { return text().trim() }
Texto_de_opcion = (!( "|" / "]" ) .)+ { return text().trim() }

EOL = ___
EOF = !.
_ = __ / ___
__ = " " / "\t"
___ = "\r\n" / "\r" / "\n"