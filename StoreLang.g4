grammar StoreLang;

// ======================================================
// PARSER
// ======================================================

programa
    : construccion+ EOF
    ;

construccion
    : producto
    | proveedor
    | compra
    | venta
    | reporte
    ;

// ------------------------------------------------------
// 1. PRODUCTO
// ------------------------------------------------------

producto
    : PRODUCTO ID LBRACE nombre precio categoria stockInicial? RBRACE
    ;

nombre
    : NOMBRE ASSIGN valor SEMI
    ;

precio
    : PRECIO ASSIGN valor SEMI
    ;

categoria
    : CATEGORIA ASSIGN valor SEMI
    ;

stockInicial
    : STOCK ASSIGN valor SEMI
    ;

// ------------------------------------------------------
// 2. PROVEEDOR
// ------------------------------------------------------

proveedor
    : PROVEEDOR ID LBRACE nombre contacto RBRACE
    ;

contacto
    : CONTACTO ASSIGN valor SEMI
    ;

// ------------------------------------------------------
// 3. COMPRA: ingreso de mercadería
// ------------------------------------------------------

compra
    : COMPRA ID LBRACE proveedorRef productoRef cantidad costo RBRACE
    ;

proveedorRef
    : PROVEEDOR ASSIGN valor SEMI
    ;

productoRef
    : PRODUCTO ASSIGN valor SEMI
    ;

cantidad
    : CANTIDAD ASSIGN valor SEMI
    ;

costo
    : COSTO ASSIGN valor SEMI
    ;

// ------------------------------------------------------
// 4. VENTA: uno o más productos
// ------------------------------------------------------

venta
    : VENTA ID LBRACE itemVenta+ RBRACE
    ;

itemVenta
    : PRODUCTO ASSIGN valor SEMI
      CANTIDAD ASSIGN valor SEMI
    ;

// ------------------------------------------------------
// 5. REPORTES
// ------------------------------------------------------

reporte
    : REPORTE tipoReporte filtro? SEMI
    ;

tipoReporte
    : STOCK
    | VENTAS
    | PRODUCTOS
    ;

filtro
    : CATEGORIA ASSIGN valor
    | PRODUCTO ASSIGN valor
    ;

// ------------------------------------------------------
// Valores: la compatibilidad de tipos se valida en
// el analizador semántico, no en el parser.
// ------------------------------------------------------

valor
    : CADENA
    | numero
    | TRUE
    | FALSE
    | ID
    ;

numero
    : MINUS? (DECIMAL | ENTERO)
    ;

// ======================================================
// LEXER
// ======================================================

// Palabras reservadas
PRODUCTO    : 'producto';
PROVEEDOR   : 'proveedor';
COMPRA      : 'compra';
VENTA       : 'venta';
REPORTE     : 'reporte';

NOMBRE      : 'nombre';
PRECIO      : 'precio';
CATEGORIA   : 'categoria';
CONTACTO    : 'contacto';
CANTIDAD    : 'cantidad';
COSTO       : 'costo';
STOCK       : 'stock';

VENTAS      : 'ventas';
PRODUCTOS   : 'productos';

TRUE        : 'true';
FALSE       : 'false';

// Delimitadores y operadores
LBRACE      : '{';
RBRACE      : '}';
ASSIGN      : '=';
SEMI        : ';';
MINUS       : '-';

// Literales
DECIMAL     : DIGIT+ '.' DIGIT+;
ENTERO      : DIGIT+;
CADENA      : '"' ~["\r\n]* '"';

// Identificadores: P001, PR01, V001, nombre_variable, etc.
ID          : [a-zA-Z_] [a-zA-Z_0-9]*;

// Espacios y comentarios
WS          : [ \t\r\n]+ -> skip;
COMMENT     : '//' ~[\r\n]* -> skip;

fragment DIGIT : [0-9];
