.text
main:
    li t0, 40
    li t1, 23
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, -4
    sw t1, 0(sp)
    jal eval
    li a7, 93
    ecall
eval:
    lw s0, 0(sp)
    addi sp, sp, 4
    lw s1, 0(sp)
    addi sp, sp, 4
    blt s0, s1, s0max
    mv s1, a0
    ret
s0max:
    mv s0, a0
    ret
