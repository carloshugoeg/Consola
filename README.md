# Detector de Numeros Primos en Ensamblador

Programa en ensamblador x86 (NASM, Linux) que determina si un numero de 1 byte (0-255) es primo.

## Requisitos

- NASM (Netwide Assembler)
- GNU ld (linker)
- Linux x86/x86_64

## Compilar y ejecutar

```bash
make        # Ensamblar y enlazar
make run    # Ejecutar
make clean  # Limpiar archivos generados
```

## Cambiar el numero a evaluar

Editar la linea en `primo.asm`:

```asm
numero      db  17    ; Cambiar este valor (0-255)
```

## Algoritmo

1. Casos base: 0 y 1 no son primos, 2 es primo
2. Numeros pares mayores a 2 no son primos
3. Se prueba division por impares desde 3 hasta sqrt(n)
