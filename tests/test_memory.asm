.data
.align 2
word_a: .word 0x11223344
word_b: .word 0x00000000
bytes:  .word 0x80FF7F01

.text
.globl main
# Cubre: lw, sw, lb, lbu, sb.
# lw/sw: desplazamientos positivos y negativos.
# lb/lbu: byte con bit 7=1 en offsets distintos.
# sb: offsets 0,1,2,3 y verificacion de que no altera bytes vecinos.

main:
    la    $s0, word_a

    # lw con desplazamiento positivo y negativo
    lw    $t0, 0($s0)
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    addi  $t1, $zero, 0x5566
    sw    $t1, 4($s0)
    lw    $t0, 4($s0)
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    addi  $s1, $s0, 4
    addi  $t1, $zero, 0x7788
    sw    $t1, -4($s1)
    lw    $t0, -4($s1)
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # lb/lbu de bytes distintos dentro de la palabra bytes
    la    $s2, bytes
    lb    $t0, 2($s2)       # byte FF -> FFFFFFFF
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    lbu   $t0, 2($s2)       # byte FF -> 000000FF
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    lb    $t0, 3($s2)       # byte 80 -> FFFFFF80
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    lbu   $t0, 3($s2)       # byte 80 -> 00000080
    addu  $a0, $t0, $zero
    jal   print_hex
    sll   $zero, $zero, 0

    # sb en las cuatro posiciones; resultado little-endian 0x44332211
    la    $s3, word_b
    addi  $t1, $zero, 0x11
    sb    $t1, 0($s3)
    addi  $t1, $zero, 0x22
    sb    $t1, 1($s3)
    addi  $t1, $zero, 0x33
    sb    $t1, 2($s3)
    addi  $t1, $zero, 0x44
    sb    $t1, 3($s3)
    lw    $t0, 0($s3)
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
# 11223344
# 00005566
# 00007788
# FFFFFFFF
# 000000FF
# FFFFFF80
# 00000080
# 44332211
