.text
.globl main
# Cubre: beq/bne tomados y no tomados; salto hacia atras;
# j; jal/jr con procedimiento no hoja que guarda/restaura $ra.
# Tambien imprime resultados calculados para detectar errores.

main:
    # beq tomado: salta sobre la asignacion de 0xBAD
    addi  $t0, $zero, 5
    addi  $t1, $zero, 5
    beq   $t0, $t1, beq_ok
    sll   $zero, $zero, 0
    addi  $s0, $zero, 0xBAD
beq_ok:
    addi  $s0, $zero, 0x111

    # beq no tomado
    beq   $t0, $zero, bad_beq
    sll   $zero, $zero, 0
    j     after_bad_beq
    sll   $zero, $zero, 0
bad_beq:
    addi  $s0, $zero, 0xBAD
after_bad_beq:

    # bne tomado y no tomado
    bne   $t0, $t1, bad_bne
    sll   $zero, $zero, 0
    bne   $t0, $zero, bne_ok
    sll   $zero, $zero, 0
bad_bne:
    addi  $s0, $zero, 0xBAD
bne_ok:

    # Salto hacia atras: cuenta 3,2,1,0
    addi  $t2, $zero, 3
back_loop:
    addi  $t2, $t2, -1
    bne   $t2, $zero, back_loop
    sll   $zero, $zero, 0

    # j explicito
    j     call_test
    sll   $zero, $zero, 0
    addi  $s0, $zero, 0xBAD

call_test:
    # Llamada a procedimiento no hoja: caller guarda $ra,
    # proc_outer tambien guarda $ra antes de llamar a proc_inner.
    addi  $sp, $sp, -4
    sw    $ra, 0($sp)
    jal   proc_outer
    sll   $zero, $zero, 0
    lw    $ra, 0($sp)
    addi  $sp, $sp, 4

    # Resultado calculado por el procedimiento: 7+5 = 12
    addu  $a0, $v0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    addu  $a0, $s0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    addi  $v0, $zero, 10
    syscall

proc_outer:
    addi  $sp, $sp, -4
    sw    $ra, 0($sp)
    jal   proc_inner
    sll   $zero, $zero, 0
    lw    $ra, 0($sp)
    addi  $sp, $sp, 4
    jr    $ra
    sll   $zero, $zero, 0

proc_inner:
    addi  $t3, $zero, 7
    addi  $t4, $zero, 5
    add   $v0, $t3, $t4
    jr    $ra
    sll   $zero, $zero, 0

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
# 0000000C
# 00000111
