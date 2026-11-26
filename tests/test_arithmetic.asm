.text
.globl main

# test_arithmetic.asm
# Instrucciones probadas: add, addu, sub, addi, addiu,
# and, or, slt, slti, sll, srl, syscall.
# Casos: resultados positivos y negativos; comparaciones
# verdaderas y falsas; desplazamientos cero y no cero;
# operandos con bit 31 activo; comprobacion de $zero.
#
# Salida: cada resultado como 8 digitos hexadecimales.

main:
    # 1) add: 7 + 5 = 12
    addi  $t1, $zero, 7
    addi  $t2, $zero, 5
    add   $t0, $t1, $t2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 2) addu: -7 + 5 = -2
    addi  $t1, $zero, -7
    addi  $t2, $zero, 5
    addu  $t0, $t1, $t2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 3) sub: 7 - 5 = 2
    addi  $t1, $zero, 7
    addi  $t2, $zero, 5
    sub   $t0, $t1, $t2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 4) addi con inmediato negativo: -20 + 6 = -14
    addi  $t0, $zero, -20
    addi  $t0, $t0, 6
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 5) li se ensambla como addiu; move se ensambla como addu.
    # -9 + 4 = -5; el resultado se copia con move.
    li    $t1, -9
    li    $t2, 4
    addu  $t0, $t1, $t2
    move  $a0, $t0
    jal   print_hex
    sll   $zero, $zero, 0

    # 6) and con unos en la mitad alta
    lui   $t1, 0x00FF
    ori   $t1, $t1, 0x00FF
    lui   $t2, 0x0F0F
    ori   $t2, $t2, 0x0F0F
    and   $t0, $t1, $t2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 7) or con bit 31 activo
    lui   $t1, 0x8000
    ori   $t1, $t1, 0x0001
    ori   $t2, $zero, 0x0010
    ori   $t2, $t2, 0x0100
    or    $t0, $t1, $t2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 8) slt: -3 < 2 => 1 (signed difiere de unsigned)
    addi  $t1, $zero, -3
    addi  $t2, $zero, 2
    slt   $t0, $t1, $t2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 9) slt: 5 < -1 => 0
    addi  $t1, $zero, 5
    addi  $t2, $zero, -1
    slt   $t0, $t1, $t2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 10) slti: -4 < 3 => 1
    addi  $t1, $zero, -4
    slti  $t0, $t1, 3
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 11) slti: 4 < -2 => 0
    addi  $t1, $zero, 4
    slti  $t0, $t1, -2
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 12) sll: 3 << 4 = 0x30
    addi  $t1, $zero, 3
    sll   $t0, $t1, 4
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 13) sll con shamt=0
    addi  $t1, $zero, 3
    sll   $t0, $t1, 0
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 14) srl sobre valor negativo: 0x80000000 >> 4
    lui   $t1, 0x8000
    srl   $t0, $t1, 4
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 15) srl con shamt=0
    lui   $t1, 0x8000
    srl   $t0, $t1, 0
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # 16) Escritura en $zero: debe permanecer 0
    addi  $zero, $zero, 123
    addu  $a0, $zero, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    addi  $v0, $zero, 10
    syscall

print_hex:
    addu  $t0, $a0, $zero
    addi  $t1, $zero, 8
print_hex_loop:
    srl   $t2, $t0, 28
    andi  $t2, $t2, 15
    slti  $t3, $t2, 10
    beq   $t3, $zero, print_hex_letter
    addi  $a0, $t2, 48
    j     print_hex_emit
    sll   $zero, $zero, 0
print_hex_letter:
    addi  $a0, $t2, 55
print_hex_emit:
    addi  $v0, $zero, 11
    syscall
    sll   $t0, $t0, 4
    addi  $t1, $t1, -1
    bne   $t1, $zero, print_hex_loop
    sll   $zero, $zero, 0
    addi  $a0, $zero, 10
    addi  $v0, $zero, 11
    syscall
    jr    $ra
    sll   $zero, $zero, 0

# Salida esperada:
# 0000000C FFFFFFFE 00000002 FFFFFFF2 FFFFFFFB
# 000F000F 80000111 00000001 00000000 00000001
# 00000000 00000030 00000003 08000000 80000000 00000000
