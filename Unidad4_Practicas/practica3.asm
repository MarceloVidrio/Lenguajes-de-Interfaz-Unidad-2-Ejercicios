;Materia: Lenguajes de Interfaz
;Alumno: Marcelo Vidrio Ochoa
;Horario: 8:00 AM - 9:00 AM
;Docente: Dr. José Luis Medina Jiménez
;Práctica: PRACTICA 3.
;Descripción: Muestra las unidades disponibles del sistema.
;             GetLogicalDrives regresa una mascara de bits: bit 0 = A:,
;             bit 1 = B:, bit 2 = C:, etc. Se recorre la mascara bit por bit
;             y se imprime cada unidad que existe. Al conectar o retirar una
;             USB y presionar una tecla la lista se actualiza; ESC termina.

INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL         ; funcion de Windows (kernel32)

.data
    msgTitulo   BYTE "UNIDADES DISPONIBLES",0
    msgAviso    BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR",0
    msgSalida   BYTE "PRESIONE ESC PARA TERMINAR",0
    msgError    BYTE "Error al leer las unidades del sistema.",0

    unidad      BYTE "A:\",0           ; la letra se cambia en cada vuelta
    mascara     DWORD ?                ; mascara que regresa Windows

    TECLA_ESC   = 27

.code
main PROC
Actualizar:
    call Clrscr
    mov  edx, OFFSET msgTitulo
    call WriteString
    call Crlf
    call Crlf

    INVOKE GetLogicalDrives            ; EAX = mascara de unidades
    cmp  eax, 0                        ; 0 = la funcion fallo
    je   ErrorLectura

    mov  mascara, eax
    mov  unidad, 'A'                   ; se empieza desde la letra A

Revisar:
    test mascara, 1                    ; ¿el bit menos significativo esta en 1?
    jz   Siguiente                     ; 0 = esa unidad no existe

    mov  edx, OFFSET unidad            ; existe: imprime "X:\"
    call WriteString
    call Crlf

Siguiente:
    shr  mascara, 1                    ; recorre la mascara al siguiente bit
    inc  unidad                        ; siguiente letra
    cmp  unidad, 'Z'
    jbe  Revisar                       ; repite hasta la Z

    call Crlf
    mov  edx, OFFSET msgAviso
    call WriteString
    call Crlf
    mov  edx, OFFSET msgSalida
    call WriteString
    call Crlf

    call ReadChar                      ; AL = tecla presionada
    cmp  al, TECLA_ESC
    je   Salir                         ; ESC termina el programa
    jmp  Actualizar                    ; cualquier otra tecla actualiza

ErrorLectura:
    mov  edx, OFFSET msgError
    call WriteString
    call Crlf
    call WaitMsg

Salir:
    exit
main ENDP
END main
