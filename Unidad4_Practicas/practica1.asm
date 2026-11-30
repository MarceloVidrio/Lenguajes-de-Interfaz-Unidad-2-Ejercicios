;Materia: Lenguajes de Interfaz
;Alumno: Marcelo Vidrio Ochoa
;Horario: 8:00 AM - 9:00 AM
;Docente: Dr. José Luis Medina Jiménez
;Práctica: PRACTICA 1.
;Descripción: Colores de la consola y posicion del cursor.
;             Se pinta la pantalla de verde sobre amarillo, se escribe "ABCD"
;             en la columna 60, fila 20 y despues se escribe "XY" encima,
;             empezando en la columna 61, con magenta sobre blanco.
;             Resultado final en pantalla: AXYD

INCLUDE Irvine32.inc

.data
    msgAviso    BYTE "Presione una tecla para continuar.",0
    textoBase   BYTE "ABCD",0          ; texto original
    textoNuevo  BYTE "XY",0            ; texto que se escribe encima

    COLUMNA     = 60                   ; columna donde inicia ABCD
    FILA        = 20                   ; fila donde se escribe

.code
main PROC
    ; Texto verde con fondo amarillo (color = texto + fondo*16)
    mov  eax, green + (yellow * 16)
    call SetTextColor
    call Clrscr                        ; limpia para que todo el fondo tome el color

    mov  edx, OFFSET msgAviso
    call WriteString
    call ReadChar                      ; espera una tecla

    ; Cursor en (60,20) y se escribe ABCD
    mov  dl, COLUMNA                   ; DL = columna
    mov  dh, FILA                      ; DH = fila
    call Gotoxy
    mov  edx, OFFSET textoBase
    call WriteString
    call ReadChar

    ; Cursor en (61,20): justo sobre la letra B
    mov  dl, COLUMNA + 1
    mov  dh, FILA
    call Gotoxy
    call ReadChar

    ; Magenta (5) con fondo blanco y se escribe XY sobre "BC"
    mov  eax, magenta + (white * 16)
    call SetTextColor
    mov  edx, OFFSET textoNuevo
    call WriteString                   ; en pantalla queda AXYD

    ; Cursor una fila abajo para que no tape el resultado
    mov  dl, COLUMNA + 1
    mov  dh, FILA + 1
    call Gotoxy
    call ReadChar

    ; Regresa el color normal antes de salir
    mov  eax, lightGray + (black * 16)
    call SetTextColor
    exit
main ENDP
END main
