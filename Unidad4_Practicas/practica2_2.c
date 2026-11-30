/*
 * Materia: Lenguajes de Interfaz
 * Alumno: Marcelo Vidrio Ochoa
 * Horario: 8:00 AM - 9:00 AM
 * Docente: Dr. José Luis Medina Jiménez
 * Práctica: PRACTICA 2.2
 * Descripción: Programa en C que llama al procedimiento Sumar escrito en
 *              ensamblador (practica2_1.asm). Ambos archivos se agregan al
 *              mismo proyecto de Visual Studio para que se enlacen.
 * Salida esperada: Resultado: 60
 */
#include <stdio.h>

/* Prototipo del procedimiento en ensamblador (convencion stdcall) */
int __stdcall Sumar(int valor1, int valor2);

int main(void) {
    int valor1 = 40;
    int valor2 = 20;

    /* Llama al procedimiento de ensamblador; el resultado llega en EAX */
    int resultado = Sumar(valor1, valor2);

    printf("Resultado: %d\n", resultado);
    return 0;
}
