.data
num: .word -6
res: .word 0

.text
main:
    la s0, num
    addi sp, sp, -4
    sw 0(s0), 0(sp)
    jal eval
    la s0, res
    sw a0, 0(s0)
    li a0, 0
    li a7, 93
    ecall

eval:
    lw t0, 0(sp)
    addi sp, sp, 4
    blt t0, x0, nega
    blt x0, t0, pos
    li a0, 0
    ret

nega:
    li a0, -1
    ret
pos:
    li a0, 1
    ret
    