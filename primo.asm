; ============================================================================
; primo.asm - Detector de numeros primos (x86 Linux, NASM)
; Entrada: numero de 1 byte (0-255) definido en la seccion .data
; Salida:  mensaje indicando si es primo o no
; Proposito academico
; ============================================================================

section .data
    numero      db  17                      ; Numero a evaluar (0-255)

    msg_primo   db  "El numero es primo", 10
    len_primo   equ $ - msg_primo

    msg_no      db  "El numero NO es primo", 10
    len_no      equ $ - msg_no

section .bss
    ; Sin variables no inicializadas necesarias

section .text
    global _start

; ============================================================================
; Punto de entrada
; ============================================================================
_start:
    movzx   eax, byte [numero]             ; Cargar numero en EAX (zero-extend)

    ; --- Casos base ---
    cmp     eax, 2
    jb      .no_primo                       ; 0 y 1 no son primos
    je      .es_primo                       ; 2 es primo

    ; --- Verificar si es par ---
    test    eax, 1                          ; Bit menos significativo
    jz      .no_primo                       ; Si es par (y > 2), no es primo

    ; --- Dividir por impares desde 3 hasta sqrt(n) ---
    mov     ecx, 3                          ; Divisor inicial = 3

.loop_divisor:
    ; Verificar si divisor^2 > numero (equivale a divisor > sqrt(n))
    mov     ebx, ecx
    imul    ebx, ecx                        ; EBX = divisor * divisor
    movzx   edx, byte [numero]
    cmp     ebx, edx
    ja      .es_primo                       ; Si divisor^2 > n, es primo

    ; Dividir n / divisor
    movzx   eax, byte [numero]             ; Cargar n en EAX
    xor     edx, edx                        ; Limpiar EDX para la division
    div     ecx                             ; EAX = cociente, EDX = residuo

    test    edx, edx                        ; Verificar si residuo == 0
    jz      .no_primo                       ; Si divide exacto, no es primo

    add     ecx, 2                          ; Siguiente divisor impar
    jmp     .loop_divisor

; ============================================================================
; Resultado: ES primo
; ============================================================================
.es_primo:
    mov     eax, 4                          ; sys_write
    mov     ebx, 1                          ; stdout
    mov     ecx, msg_primo
    mov     edx, len_primo
    int     0x80
    jmp     .salir

; ============================================================================
; Resultado: NO es primo
; ============================================================================
.no_primo:
    mov     eax, 4                          ; sys_write
    mov     ebx, 1                          ; stdout
    mov     ecx, msg_no
    mov     edx, len_no
    int     0x80

; ============================================================================
; Salir limpiamente
; ============================================================================
.salir:
    mov     eax, 1                          ; sys_exit
    xor     ebx, ebx                        ; codigo de salida 0
    int     0x80
