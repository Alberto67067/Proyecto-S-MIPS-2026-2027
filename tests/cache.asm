# S-MIPS - C9. Cache unificada de instrucciones y datos.
# MARS: Compact, Text at Address 0. Sin saltos retardados.
# Salida con la imagen original: AABABACDEEE y salto de linea.
# Recargar la imagen antes de repetir. RESET no restaura los datos.

        .data
dato_a: .word 65                 # 0x2000, A
        .space 28
dato_b: .word 66                 # 0x2020, B
        .space 260
dato_e: .word 69                 # 0x2128, E

        .text
main:
        addi $v0, $zero, 11      # Imprimir el byte bajo de $a0

        # 1. Dos lecturas de la misma palabra. Salida: AA
        lw   $a0, 0x2000($zero)
        syscall
        lw   $a0, 0x2000($zero)
        syscall

        # 2. A y B comparten el indice 0 con 8 lineas, pero tienen
        # etiquetas distintas. Con 16 lineas usan 0 y 8. Salida: BABA
        lw   $a0, 0x2020($zero)
        syscall
        lw   $a0, 0x2000($zero)
        syscall
        lw   $a0, 0x2020($zero)
        syscall
        lw   $a0, 0x2000($zero)
        syscall

        # 3. Lectura, escritura de palabra y relectura. Salida: C
        addi $t0, $zero, 67
        # Mantener estas dos instrucciones para situar el bucle en 0x0068.
        sll  $zero, $zero, 0
        sll  $zero, $zero, 0
        lw   $t1, 0x2000($zero)
        sw   $t0, 0x2000($zero)
        lw   $a0, 0x2000($zero)
        syscall

        # 4. Lectura, escritura del byte bajo y relectura. Salida: D
        addi $t0, $zero, 68
        lw   $t1, 0x2000($zero)
        sb   $t0, 0x2000($zero)
        lw   $a0, 0x2000($zero)
        syscall

        # 5. La instruccion en 0x0068 y el dato en 0x2128 comparten
        # indice en ambos modos. Se reemplazan en cada vuelta. Salida: EEE
        addi $t1, $zero, 3
bucle:
        lw   $a0, 0x2128($zero)
        syscall
        addi $t1, $t1, -1
        bne  $t1, $zero, bucle

        addi $a0, $zero, 10
        syscall
        addi $v0, $zero, 10
        syscall
