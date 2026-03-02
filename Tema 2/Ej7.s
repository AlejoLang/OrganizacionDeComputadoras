.data
num: .word -8
res: .word 0

.text
main:
    la t0, num
    lw t1, 0(t0)
    la t0, res
    beq t1, x0, zer
    blt t1, x0, nega
    j pos

pos:
    li t2, 1
    sw t2, 0(t0)
    j end

zer:
    li t2, 0
    sw t2, 0(t0)
    j end

nega:
    li t2, -1
    sw t2, 0(t0)
    j end

end:
    li a0, 0
    li a7, 93
    ecall
