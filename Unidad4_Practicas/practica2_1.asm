;Materia: Lenguajes de Interfaz
;Alumno: Marcelo Vidrio Ochoa
;Horario: 8:00 AM - 9:00 AM
;Docente: Dr. José Luis Medina Jiménez
;Práctica: PRACTICA 2.1
;Descripción: Procedimiento Sumar en ensamblador para llamarse desde C.
;             Recibe dos enteros con signo (SDWORD), los suma y regresa
;             el resultado en EAX. Irvine32.inc usa .model flat, stdcall,
;             asi que el procedimiento sigue la convencion stdcall: los
;             parametros llegan por la pila y el procedimiento limpia la pila.
;             Se usa junto con practica2_2.c en el mismo proyecto.

INCLUDE Irvine32.inc

OPTION CASEMAP:NONE                    ; respeta mayusculas/minusculas (Sumar)

.code
Sumar PROC PUBLIC valor1:SDWORD, valor2:SDWORD
    mov  eax, valor1                   ; EAX = primer numero
    add  eax, valor2                   ; EAX = valor1 + valor2
    ret                                ; el resultado regresa en EAX
Sumar ENDP

END                                    ; sin punto de entrada: main esta en C
