# u4_practicas_VIDRIO
# Lenguajes de Interfaz

**Alumno:** Marcelo Vidrio Ochoa
**Horario:** 8:00 AM - 9:00 AM
**Docente:** Dr. José Luis Medina Jiménez

Prácticas de la Unidad 4 de Lenguajes de Interfaz, en ensamblador x86 de 32 bits (MASM) con la librería Irvine32. La práctica 2 combina ensamblador con C.

## Índice de prácticas

| # | Práctica | Descripción | Código |
|---|----------|-------------|--------|
| 1 | Colores y posición del cursor | Pinta la pantalla verde sobre amarillo, escribe ABCD y luego XY encima en magenta sobre blanco | [practica1.asm](./practica1.asm) |
| 2.1 | Procedimiento en ensamblador | `Sumar` recibe dos `SDWORD`, los suma y regresa el resultado en EAX | [practica2_1.asm](./practica2_1.asm) |
| 2.2 | Programa en C | Declara `Sumar` con `__stdcall`, la llama con 40 y 20 y muestra el resultado | [practica2_2.c](./practica2_2.c) |
| 3 | Unidades del sistema | Muestra las unidades con `GetLogicalDrives` y se actualiza al presionar una tecla | [practica3.asm](./practica3.asm) |

## Descripción

### Práctica 1 — Colores y posición del cursor
- `SetTextColor` con `green + (yellow * 16)` y `Clrscr` para pintar todo el fondo.
- `Gotoxy` coloca el cursor en la columna 60, fila 20 (DL = columna, DH = fila) y se escribe **ABCD**.
- El cursor pasa a la columna 61 y se escribe **XY** en magenta sobre blanco.
- Resultado en pantalla: **AXYD**.

### Práctica 2 — Ensamblador y C juntos
- **2.1:** `Sumar PROC valor1:SDWORD, valor2:SDWORD` suma y deja el resultado en EAX. Irvine32 usa `.model flat, stdcall`, así que el procedimiento limpia la pila.
- **2.2:** el programa en C declara `int __stdcall Sumar(int, int);` para usar la misma convención, y llama `Sumar(40, 20)`.

Salida esperada:
```
Resultado: 60
```

### Práctica 3 — Unidades del sistema
- `GetLogicalDrives` regresa una máscara de bits donde cada bit en 1 es una unidad (bit 0 = A:, bit 1 = B:, ...).
- Se revisa el bit menos significativo con `TEST`, se recorre con `SHR` y la letra avanza con `INC` hasta la Z.
- Al conectar o retirar una USB y presionar una tecla la lista se actualiza; **ESC** termina.

## Cómo ejecutar

1. Abrir un proyecto de Visual Studio configurado para MASM + Irvine32 (plataforma x86).
2. Prácticas 1 y 3: agregar el `.asm` al proyecto, compilar y ejecutar (Ctrl + F5).
3. Práctica 2: agregar **los dos** archivos (`practica2_1.asm` y `practica2_2.c`) al mismo proyecto para que se enlacen, compilar y ejecutar.
