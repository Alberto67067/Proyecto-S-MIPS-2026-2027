.text
.globl main
# Cubre: lui, andi y ori.
# Casos: bit 15 del inmediato a 1; andi/ori deben extender con ceros.

main:
    # lui con bit 15 del inmediato activo: 0x8001 -> 0x80010000
    lui   $t0, 0x8001
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # andi con inmediato 0x8001: extension con ceros
    lui   $t1, 0xFFFF
    ori   $t1, $t1, 0x8001
    andi  $t0, $t1, 0x8001
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # ori con inmediato 0x8001: extension con ceros
    lui   $t1, 0x0001
    ori   $t0, $t1, 0x8001
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    addi  $v0, $zero, 10
    syscall

print_hex:
    addu  $t4, $a0, $zero
    addi  $t5, $zero, 8
loop_hex:
    srl   $t6, $t4, 28
    andi  $t6, $t6, 15
    slti  $t7, $t6, 10
    beq   $t7, $zero, letter_hex
    addi  $a0, $t6, 48
    j     emit_hex
    sll   $zero, $zero, 0
letter_hex:
    addi  $a0, $t6, 55
emit_hex:
    addi  $v0, $zero, 11
    syscall
    sll   $t4, $t4, 4
    addi  $t5, $t5, -1
    bne   $t5, $zero, loop_hex
    sll   $zero, $zero, 0
    addi  $a0, $zero, 10
    addi  $v0, $zero, 11
    syscall
    jr    $ra
    sll   $zero, $zero, 0

# Salida esperada:
# 80010000
# 00008001
# 00018001
